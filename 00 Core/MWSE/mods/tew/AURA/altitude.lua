-- Altitude based volume scaling for wind, outdoor and populated sounds --

local this = {}

local cellData = require("tew.AURA.cellData")
local common = require("tew.AURA.common")
local config = require("tew.AURA.config")

local MAX_ALT = 8500           -- Height in game units where the effect is strongest
local TICK = 0.25              -- Seconds between updates
local GLIDE_TIME = 5           -- Minimum seconds to travel the whole altitude range
local TELEPORT_DIST = 8192 * 2 -- Moving further than this between samples snaps instead of gliding

local level                    -- Smoothed altitude, 0 (sea level) to 1 (MAX_ALT)
local lastPosition

-- Sample the player altitude. maxStep limits how far the level can move,
-- unless this is the first sample or the player has teleported.
-- Interiors keep the last exterior level.
local function sample(maxStep)
    local mp = tes3.mobilePlayer
    if not mp or mp.waiting or mp.sleeping or mp.traveling then return end
    local cell = tes3.getPlayerCell()
    if not cell or not cell.isOrBehavesAsExterior then return end

    local position = mp.position:copy()
    local target = math.clamp(position.z / MAX_ALT, 0, 1)

    if not level or position:distance(lastPosition) > TELEPORT_DIST then
        level = target
    else
        level = level + math.clamp(target - level, -maxStep, maxStep)
    end
    lastPosition = position
    cellData.altitude = position.z
end

-- Wind gets louder with altitude. Returns nil if there's no exterior sample yet.
function this.getWindVolume(currentConfig)
    sample(0)
    if not level then return end
    local low = currentConfig.volumes.misc.altitudeWindVolMin / 100
    local high = currentConfig.volumes.misc.altitudeWindVolMax / 100
    if low > high then low, high = high, low end
    return math.remap(level, 0, 1, low, high)
end

-- Outdoor and populated sounds get quieter with altitude.
function this.getAmbientMult(currentConfig)
    sample(0)
    if not level then return 1 end
    local floor = currentConfig.volumes.misc.altitudeAmbientVolMin / 100
    return math.remap(level, 0, 1, 1, floor)
end

-- Nudge whatever is currently playing outside towards the new volume --
local function update()
    sample(TICK / GLIDE_TIME)

    local cell = tes3.getPlayerCell()
    if not cell or not cell.isOrBehavesAsExterior then return end

    -- Required here to avoid a circular dependency with volumeController --
    local fader = require("tew.AURA.fader")
    local modules = require("tew.AURA.modules")
    local volumeController = require("tew.AURA.volumeController")

    local enabled = {
        wind = config.altitudeWind,
        outdoor = config.altitudeAmbient,
        populated = config.altitudeAmbient,
    }

    for moduleName, isEnabled in pairs(enabled) do
        -- Leave fades and blocked weathers to the modules themselves --
        if isEnabled
            and not fader.isRunning { module = moduleName }
            and modules.getEligibleWeather(moduleName)
            and modules.getCurrentlyPlaying(moduleName) then
            local volume = volumeController.getVolume { module = moduleName, config = config }
            if volume ~= modules.data[moduleName].lastVolume then
                volumeController.adjustVolume { module = moduleName, volume = volume, quiet = true }
            end
        end
    end
end

local function reset()
    level, lastPosition = nil, nil
    cellData.altitude = nil
end

local function startTimer()
    timer.start { duration = TICK, iterations = -1, type = timer.simulate, callback = update }
end

event.register("load", reset)
event.register("loaded", startTimer)

return this
