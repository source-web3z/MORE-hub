local folders = {
    "Neon",
    "Neon/Settings",
    "Neon/Runtime",
    "Neon/log",
    "Neon/use",
    "Neon/download"
}

for _, path in ipairs(folders) do
    if not isfolder(path) then
        makefolder(path)
    end
end

local function allFoldersReady()
    for _, path in ipairs(folders) do
        if not isfolder(path) then
            return false
        end
    end
    return true
end

local Players = game:GetService("Players")
local p = Players.LocalPlayer

if not allFoldersReady() then
    if p then
        p:Kick("unknown")
    end
    return
end

writefile("Neon/log/startup.log", "yep, your startup is done!")
pcall(function()
     loadstring(game:HttpGet("https://raw.githubusercontent.com/source-web3z/MORE-hub/refs/heads/main/game.lua"))()
end)