local scriptsDir = hs.configdir .. "/scripts"
local attr = hs.fs.attributes(scriptsDir)

if attr and attr.mode == "directory" then
    for file in hs.fs.dir(scriptsDir) do
        if file:sub(-4) == ".lua" then
            local fullPath = scriptsDir .. "/" .. file
            dofile(fullPath)
            hs.console.printStyledtext("Loaded: " .. file)
        end
    end
else
    hs.console.printStyledtext("Scripts directory not found: " .. scriptsDir)
end
