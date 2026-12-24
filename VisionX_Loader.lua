-- VisionX Loader: carrega o menu e depois os modulos
local MENU_URL    = "https://raw.githubusercontent.com/Fross006/VisionX-Menu/main/VisionX_Menu.lua"
local MODULOS_URL = "https://raw.githubusercontent.com/Fross006/VisionX-Modules/main/VisionX_Modulos.lua"

local function carregar(nome, url)
    local okGet, src = pcall(game.HttpGet, game, url)
    if not okGet or type(src) ~= "string" or #src < 50 then
        warn("[VisionX] nao baixou " .. nome .. ": " .. tostring(src))
        return false
    end
    local fn, err = loadstring(src)
    if not fn then
        warn("[VisionX] erro de sintaxe em " .. nome .. ": " .. tostring(err))
        return false
    end
    local okRun, runErr = pcall(fn)
    if not okRun then
        warn("[VisionX] erro ao rodar " .. nome .. ": " .. tostring(runErr))
        return false
    end
    return true
end

if carregar("menu", MENU_URL) then
    task.wait(0.5)
    carregar("modulos", MODULOS_URL)
end
