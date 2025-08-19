-- pixelWatcher.lua

-- Configuration
local watchPos = {x = 500, y = 300}        -- screen coordinates to check
local targetColor = {r=1, g=0, b=0, a=1}  -- target color in 0-1 RGBA
local pollInterval = 0.2                   -- seconds between checks

-- Helper: compare two colors with tolerance
local function colorsMatch(c1, c2, tol)
    tol = tol or 0.03
    return math.abs(c1.r - c2.r) <= tol
       and math.abs(c1.g - c2.g) <= tol
       and math.abs(c1.b - c2.b) <= tol
       and math.abs(c1.a - c2.a) <= tol
end

-- Action: show alert
local function onColorMatch()
    hs.alert.show("Pixel color matched!")
end

-- Timer to poll pixel
local watcherTimer = hs.timer.doEvery(pollInterval, function()
    local screen = hs.mouse.getCurrentScreen() or hs.screen.mainScreen()
    local img = screen:snapshot(hs.geometry.rect(watchPos.x, watchPos.y, 1, 1))
    if img then
        local color = img:colorAt({x=0, y=0})
        if color and colorsMatch(color, targetColor) then
            onColorMatch()
        end
    end
end)

-- Store globally in case you want to stop it
_G.pixelWatcherTimer = watcherTimer
