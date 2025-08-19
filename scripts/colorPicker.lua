-- Pick color: ctrl opt c
hs.hotkey.bind({"ctrl", "alt"}, "c", function()
    local pos = hs.mouse.absolutePosition()
    local screen = hs.window.focusedWindow():screen() or hs.screen.mainScreen()
    local img = screen:snapshot(hs.geometry.rect(pos.x, pos.y, 1, 1))
    if not img then
        print("Failed to capture screen at", pos.x, pos.y)
        hs.alert.show("Capture failed")
        return
    end

    local color = img:colorAt({x=0, y=0})
    if not color then
        print("Failed to sample color")
        hs.alert.show("No color")
        return
    end

    local rgb = hs.drawing.color.asRGB(color)
    print(string.format(
        "Pixel at (%.0f,%.0f): R=%.3f G=%.3f B=%.3f A=%.3f",
        pos.x, pos.y,
        rgb.red, rgb.green, rgb.blue, rgb.alpha
    ))
    hs.alert.show("Color logged")
end)


-- Culling queue: x,y (966,831)