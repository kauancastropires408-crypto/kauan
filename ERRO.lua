
-- 亗 ERRO 亗
-- LOCALIZADOR DE BASE

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local nomeBase = "Base de kzzin_xp"

local function procurarBase()
    local encontrados = {}

    for _, objeto in ipairs(workspace:GetDescendants()) do
        if objeto:IsA("TextLabel")
        or objeto:IsA("TextButton") then
            if objeto.Text == nomeBase then
                table.insert(encontrados, objeto)
            end
        end
    end

    if #encontrados > 0 then
        print("亗 ERRO 亗: Base encontrada!")
    else
        print("亗 ERRO 亗: Base não encontrada.")
    end
end

procurarBase()


