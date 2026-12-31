local healthFlag, fatigueFlag, magickaFlag, diseaseFlag, blightFlag = 0, 0, 0, 0, 0

local healthTimer, fatigueTimer, magickaTimer, diseaseTimer, blightTimer
local genderFatigue, genderDisease = "", ""
local player

local config = require("tew.AURA.config")

-- Timer cleanup --
local function cancelTimer(timerObject)
    if timerObject then
        timerObject:cancel()
    end
end

-- People don't cough underwater --
local function isPlayerUnderWater()
    local cell = tes3.getPlayerCell()

    if cell and cell.hasWater then
        local waterHeight = cell.waterLevel or 0
        local playerZ = tes3.player.position.z

        if playerZ - waterHeight < -50 then
            return true
        end
    end

    return false
end

-- Determine player gender on load --
local function onLoaded()
    cancelTimer(healthTimer)
    cancelTimer(fatigueTimer)
    cancelTimer(magickaTimer)
    cancelTimer(diseaseTimer)
    cancelTimer(blightTimer)

    healthTimer = nil
    fatigueTimer = nil
    magickaTimer = nil
    diseaseTimer = nil
    blightTimer = nil

    if tes3.player.object.female then
        genderFatigue = "fatigue_f_"
        genderDisease = "disease_f_"
    else
        genderFatigue = "fatigue_m_"
        genderDisease = "disease_m_"
    end

    player = tes3.mobilePlayer

    healthFlag = 0
    fatigueFlag = 0
    magickaFlag = 0
    diseaseFlag = 0
    blightFlag = 0
end

local function onStatReview(e)
    local element = e.element:findChild("MenuStatReview_Okbutton")

    if not element then
        return
    end

    element:registerAfter("mouseDown", function()
        onLoaded()
        event.unregister("uiActivated", onStatReview, {
            filter = "MenuStatReview",
        })
    end)
end

-- Check for disease --
local function checkDisease(ref)
    for spell in tes3.iterate(ref.object.spells.iterator) do
        if spell.castType == tes3.spellType.disease then
            return true
        end
    end

    return false
end

-- Check for Blight --
local function checkBlight(ref)
    for spell in tes3.iterate(ref.object.spells.iterator) do
        if spell.castType == tes3.spellType.blight then
            return true
        end
    end

    return false
end

-- Play disease sounds --
local function playDisease()
    if diseaseFlag == 1 then return end

    diseaseFlag = 1

    diseaseTimer = timer.start {
        type = timer.simulate,
        duration = math.random(45, 90),
        iterations = 1,
        callback = function()
            if player and not isPlayerUnderWater()
                and config.PCDisease
                and checkDisease(player) then
                tes3.playSound {
                    soundPath = "tew\\A\\PC\\" .. genderDisease .. math.random(5) .. ".wav",
                    volume = 0.7 * (config.volumes.misc.vsVol / 100),
                    reference = player,
                }
            end

            diseaseFlag = 0
            diseaseTimer = nil
        end,
    }
end

-- Shudder before Ur! --
local function playBlight()
    if blightFlag == 1 then return end

    blightFlag = 1

    blightTimer = timer.start {
        type = timer.simulate,
        duration = math.random(35, 45),
        iterations = 1,
        callback = function()
            if player and config.PCBlight and checkBlight(player) then
                tes3.playSound {
                    soundPath = "tew\\A\\PC\\blight_" .. math.random(6) .. ".wav",
                    volume = 0.9 * (config.volumes.misc.vsVol / 100),
                    reference = player,
                }
            end

            blightFlag = 0
            blightTimer = nil
        end,
    }
end

-- Thum thum, thum thum --
local function playHealth()
    if healthFlag == 1 then return end

    healthFlag = 1

    healthTimer = timer.start {
        type = timer.simulate,
        duration = math.remap(player.health.normalized, 0.001, 0.33, 0.4, 1.25),
        iterations = 1,
        callback = function()
            if player and not player.isDead
                and config.PChealth
                and player.health.normalized > 0
                and player.health.normalized < 0.33 then
                tes3.playSound {
                    soundPath = "tew\\A\\PC\\health.wav",
                    volume = 0.7 * (config.volumes.misc.vsVol / 100),
                    pitch = math.remap(player.health.normalized, 0.0, 0.33, 1.05, 0.95),
                    reference = player,
                }
            end

            healthFlag = 0
            healthTimer = nil
        end,
    }
end

-- Me when standing up for a minute --
local function playFatigue()
    if fatigueFlag == 1 then return end

    local lower = math.remap(player.fatigue.normalized, 0.0, 0.33, 10, 15)
    local upper = math.remap(player.fatigue.normalized, 0.0, 0.33, 20, 25)

    fatigueFlag = 1

    fatigueTimer = timer.start {
        type = timer.simulate,
        duration = math.random(lower, upper),
        iterations = 1,
        callback = function()
            if player and config.PCfatigue
                and not isPlayerUnderWater()
                and player.fatigue.normalized < 0.33 then
                tes3.playSound {
                    soundPath = "tew\\A\\PC\\" .. genderFatigue .. math.random(5) .. ".wav",
                    volume = config.volumes.misc.vsVol / 100,
                    pitch = math.random(95, 105) / 100,
                    reference = player,
                }
            end

            fatigueFlag = 0
            fatigueTimer = nil
        end,
    }
end

-- Weeeeeuuuuiii no casting for ya --
local function playMagicka()
    if magickaFlag == 1 then return end

    local lower = math.remap(player.magicka.normalized, 0.0, 0.33, 15, 20)
    local upper = math.remap(player.magicka.normalized, 0.0, 0.33, 25, 35)

    magickaFlag = 1

    magickaTimer = timer.start {
        type = timer.simulate,
        duration = math.random(lower, upper),
        iterations = 1,
        callback = function()
            if player and config.PCmagicka
                and player.magicka.normalized < 0.33 then
                tes3.playSound {
                    soundPath = "tew\\A\\PC\\magicka.wav",
                    volume = 0.6 * (config.volumes.misc.vsVol / 100),
                    pitch = math.remap(player.magicka.normalized, 0.0, 0.33, 1.05, 0.95),
                    reference = player,
                }
            end

            magickaFlag = 0
            magickaTimer = nil
        end,
    }
end

-- Centralised vitals resolver --
local function playVitals()
    if not player then return end

    if config.PChealth then
        local health = player.health.normalized

        if not player.isDead and health ~= 0 and health < 0.33 then
            playHealth()
        else
            cancelTimer(healthTimer)
            healthTimer = nil
            healthFlag = 0
        end
    else
        cancelTimer(healthTimer)
        healthTimer = nil
        healthFlag = 0
    end

    if config.PCfatigue then
        if isPlayerUnderWater() then
            cancelTimer(fatigueTimer)
            fatigueTimer = nil
            fatigueFlag = 0
        else
            local fatigue = player.fatigue.normalized

            if fatigue < 0.33 then
                playFatigue()
            else
                cancelTimer(fatigueTimer)
                fatigueTimer = nil
                fatigueFlag = 0
            end
        end
    else
        cancelTimer(fatigueTimer)
        fatigueTimer = nil
        fatigueFlag = 0
    end

    if config.PCmagicka then
        local magicka = player.magicka.normalized

        if magicka < 0.33 then
            playMagicka()
        else
            cancelTimer(magickaTimer)
            magickaTimer = nil
            magickaFlag = 0
        end
    else
        cancelTimer(magickaTimer)
        magickaTimer = nil
        magickaFlag = 0
    end

    if config.PCDisease then
        if isPlayerUnderWater() then
            cancelTimer(diseaseTimer)
            diseaseTimer = nil
            diseaseFlag = 0
        elseif checkDisease(player) then
            playDisease()
        else
            cancelTimer(diseaseTimer)
            diseaseTimer = nil
            diseaseFlag = 0
        end
    else
        cancelTimer(diseaseTimer)
        diseaseTimer = nil
        diseaseFlag = 0
    end

    if config.PCBlight then
        if checkBlight(player) then
            playBlight()
        else
            cancelTimer(blightTimer)
            blightTimer = nil
            blightFlag = 0
        end
    else
        cancelTimer(blightTimer)
        blightTimer = nil
        blightFlag = 0
    end
end

-- For underwater stuff --
local function positionCheck()
    cancelTimer(fatigueTimer)
    fatigueTimer = nil
    fatigueFlag = 0

    cancelTimer(diseaseTimer)
    diseaseTimer = nil
    diseaseFlag = 0

    cancelTimer(blightTimer)
    blightTimer = nil
    blightFlag = 0
end

event.register("uiActivated", onStatReview, {
    filter = "MenuStatReview",
})

event.register("uiActivated", positionCheck, {
    filter = "MenuSwimFillBar",
})

event.register("loaded", onLoaded)
event.register("simulate", playVitals)
