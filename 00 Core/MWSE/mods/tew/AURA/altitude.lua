local this = {}

local cellData = require("tew.AURA.cellData")
local common = require("tew.AURA.common")
local config = require("tew.AURA.config")

local MAX_ALT = 8500
local TICK = 0.25
local GLIDE_TIME = 5

-- Cell baseline tuning (world units).
local BASELINE_PERCENTILE = 0.75 -- share of objects at or below the baseline
local HEADROOM = 512 -- height above the baseline that stays at full volume
local MIN_OBJECTS = 10 -- fewer than this is too sparse to trust

local windLevel -- absolute altitude
local ambientLevel -- absolute, or relative to the cell baseline
local baselines = {} -- cell = baseline, kept until the game exits

-- Heights of all statics and activators in a cell.
local function collectHeights(cell, heights)
    for _, objectType in ipairs({ tes3.objectType.static, tes3.objectType.activator }) do
        for ref in cell:iterateReferences(objectType) do
            if not (ref.disabled or ref.deleted) then
                local z = ref.position.z
                -- Don't let seabed objects drag the baseline below sea level.
                if not cell.isInterior then z = math.max(z, 0) end
                table.insert(heights, z)
            end
        end
    end
end

-- The height at which this cell is considered to be "ground level".
local function getBaseline(cell)
    local key = cell.editorName
    if baselines[key] then return baselines[key] end

    local heights = {}
    collectHeights(cell, heights)

    -- Sparse cell: pool it with its loaded neighbours.
    if #heights < MIN_OBJECTS then
        heights = {}
        for _, activeCell in ipairs(tes3.getActiveCells()) do
            collectHeights(activeCell, heights)
        end
    end

    -- Still nothing to go on: fall back to sea level.
    local baseline = 0
    if #heights >= MIN_OBJECTS then
        table.sort(heights)
        baseline = heights[math.ceil(#heights * BASELINE_PERCENTILE)]
    end

    baselines[key] = baseline
    common.debugLog("Altitude baseline for %s: %.0f (%s objects).", key, baseline, #heights)
    return baseline
end

local function glide(level, target, maxStep)
    if level == nil then return target end
    return level + math.clamp(target - level, -maxStep, maxStep)
end

-- Returns the player and cell if altitude can be sampled right now.
local function getSampleContext()
    local mp = tes3.mobilePlayer
    if not mp or mp.waiting or mp.sleeping or mp.traveling then return end

    local cell = tes3.getPlayerCell()
    if not cell or not cell.isOrBehavesAsExterior then return end

    return mp, cell
end

local function sampleAmbient(maxStep)
    local mp, cell = getSampleContext()
    if not mp then return end

    local height = mp.position.z
    cellData.altitudeBaseline = nil

    if config.altitudeAmbient and config.altitudeAmbientRelative then
        local baseline = getBaseline(cell)
        cellData.altitudeBaseline = baseline
        height = height - baseline - HEADROOM
    end

    ambientLevel = glide(ambientLevel, math.clamp(height / MAX_ALT, 0, 1), maxStep)
end

-- Sample player altitude.
local function sample(maxStep)
    local mp = getSampleContext()
    if not mp then return end

    windLevel = glide(windLevel, math.clamp(mp.position.z / MAX_ALT, 0, 1), maxStep)
    cellData.altitude = mp.position.z

    sampleAmbient(maxStep)
end

-- Wind gets louder with altitude.
function this.getWindVolume(currentConfig)
    if windLevel == nil then return end

    local low = currentConfig.volumes.misc.altitudeWindVolMin / 100
    local high = currentConfig.volumes.misc.altitudeWindVolMax / 100

    if low > high then low, high = high, low end

    return math.remap(windLevel, 0, 1, low, high)
end

-- Outdoor and populated sounds get quieter with altitude.
function this.getAmbientMult(currentConfig)
    if ambientLevel == nil then return 1 end

    local floor = currentConfig.volumes.misc.altitudeAmbientVolMin / 100

    return math.remap(ambientLevel, 0, 1, 1, floor)
end

-- Update currently playing exterior sounds.
local function update()
    sample(TICK / GLIDE_TIME)

    local cell = tes3.getPlayerCell()
    if not cell or not cell.isOrBehavesAsExterior then return end

    local fader = require("tew.AURA.fader")
    local modules = require("tew.AURA.modules")
    local volumeController = require("tew.AURA.volumeController")

    local enabled = {
        wind = config.altitudeWind,
        outdoor = config.altitudeAmbient,
        populated = config.altitudeAmbient,
    }

    for moduleName, isEnabled in pairs(enabled) do
        if isEnabled
            and not fader.isRunning { module = moduleName }
            and modules.getEligibleWeather(moduleName)
            and modules.getCurrentlyPlaying(moduleName) then
            local volume = volumeController.getVolume {
                module = moduleName,
                config = config,
            }

            if volume ~= modules.data[moduleName].lastVolume then
                volumeController.adjustVolume {
                    module = moduleName,
                    volume = volume,
                    quiet = true,
                }
            end
        end
    end
end

local function reset()
    windLevel = nil
    ambientLevel = nil
    cellData.altitude = nil
    cellData.altitudeBaseline = nil
end

-- Walking across an exterior cell border, as opposed to teleporting.
local function isBorderCrossing(previous, cell)
    return previous ~= nil
        and not previous.isInterior and not cell.isInterior
        and math.abs(cell.gridX - previous.gridX) <= 1
        and math.abs(cell.gridY - previous.gridY) <= 1
end

local function onCellChanged(e)
    local lastAmbientLevel = ambientLevel
    reset()

    -- Glide between neighbouring baselines instead of snapping.
    if isBorderCrossing(e.previousCell, e.cell) then
        ambientLevel = lastAmbientLevel
    end

    -- Sample now so sounds started on this cell change get the right volume.
    sampleAmbient(0)
end

local function startTimer()
    timer.start {
        duration = TICK,
        iterations = -1,
        type = timer.simulate,
        callback = update,
    }
end

event.register("load", reset)
event.register("cellChanged", onCellChanged)
event.register("loaded", startTimer)

return this
