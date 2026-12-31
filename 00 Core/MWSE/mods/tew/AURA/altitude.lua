local this = {}

local cellData = require("tew.AURA.cellData")
local common = require("tew.AURA.common")
local config = require("tew.AURA.config")

local MAX_ALT = 8500
local TICK = 0.25
local GLIDE_TIME = 5

local level

-- Sample player altitude.
-- Interiors retain the last exterior altitude.
local function sample(maxStep)
    local mp = tes3.mobilePlayer
    if not mp or mp.waiting or mp.sleeping or mp.traveling then return end

    local cell = tes3.getPlayerCell()
    if not cell or not cell.isOrBehavesAsExterior then return end

    local target = math.clamp(mp.position.z / MAX_ALT, 0, 1)

    if level == nil then
        level = target
    else
        level = level + math.clamp(target - level, -maxStep, maxStep)
    end

    cellData.altitude = mp.position.z
end

-- Wind gets louder with altitude.
function this.getWindVolume(currentConfig)
    if level == nil then return end

    local low = currentConfig.volumes.misc.altitudeWindVolMin / 100
    local high = currentConfig.volumes.misc.altitudeWindVolMax / 100

    if low > high then low, high = high, low end

    return math.remap(level, 0, 1, low, high)
end

-- Outdoor and populated sounds get quieter with altitude.
function this.getAmbientMult(currentConfig)
    if level == nil then return 1 end

    local floor = currentConfig.volumes.misc.altitudeAmbientVolMin / 100

    return math.remap(level, 0, 1, 1, floor)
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
    level = nil
    cellData.altitude = nil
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
event.register("cellChanged", reset)
event.register("loaded", startTimer)

return this
