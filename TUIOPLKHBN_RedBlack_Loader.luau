--[[
    TUIOPLKHBN
    Branded loader
    Theme preference: Red / Black

    Note:
    This file is only a loader. The actual game script is fetched from
    the remote GitHub repository, so its in-game GUI colors cannot be
    changed from this file alone.
]]

repeat task.wait() until game:IsLoaded()

local executorname = "Unknown"

if getexecutorname then
    executorname = getexecutorname()
elseif identifyexecutor then
    executorname = identifyexecutor()
end

local FAKE_EXECUTOR = {}

for _, v in pairs(FAKE_EXECUTOR) do
    if executorname:lower():find(v) then
        game.Players.LocalPlayer:Kick("\n\n" .. executorname .. " is not supported")
        return
    end
end

local GameId = game.GameId

local GameList = {
    [994732206] = "Blox%20Fruits/loader.luau",
    [10526853622] = "Deep%20Fishing/loader.luau"
}

local scriptPath = GameList[GameId]

if not scriptPath then
    warn("[TUIOPLKHBN] This game is not supported.")
    return
end

local url = string.format(
    "https://raw.githubusercontent.com/QuartyzUwU/scripts/main/%s",
    scriptPath
)

local success, result = pcall(function()
    local source = game:HttpGet(url)
    local loadedFunction = loadstring(source)

    if not loadedFunction then
        error("Could not compile the downloaded script.")
    end

    loadedFunction()
end)

if not success then
    warn("[TUIOPLKHBN] Loader error: " .. tostring(result))
end
