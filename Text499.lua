local Players = game:GetService("Players")
local player = Players.LocalPlayer

print("=== SCRIPT INICIADO ===")

-- Valor inicial
player:SetAttribute("CurrentTool", "None")
print("CurrentTool:", player:GetAttribute("CurrentTool"))

-- Buscar la carpeta Tool
local ToolFolder = workspace
    :WaitForChild("GameplayAssets")
    :WaitForChild("Items")
    :WaitForChild("Normal")
    :WaitForChild("Tool")

print("ToolFolder encontrado:", ToolFolder:GetFullName())

-- Registrar las Tools existentes
local tools = {}

for _, tool in ipairs(ToolFolder:GetChildren()) do
    tools[tool] = true
    print("Vigilando Tool:", tool.Name)
end

-- Detectar cuando una Tool desaparece
ToolFolder.ChildRemoved:Connect(function(tool)

    if tools[tool] then
        tools[tool] = nil

        player:SetAttribute("CurrentTool", tool.Name)

        print("TOOL DESAPARECIÓ:", tool.Name)
        print("CurrentTool:", player:GetAttribute("CurrentTool"))
    end

end)

-- Detectar Tools nuevas
ToolFolder.ChildAdded:Connect(function(tool)

    tools[tool] = true

    print("TOOL APARECIÓ:", tool.Name)

end)

-- Reiniciar al morir
local function setupCharacter(character)

    local humanoid = character:WaitForChild("Humanoid")

    humanoid.Died:Connect(function()

        player:SetAttribute("CurrentTool", "None")

        tools = {}

        for _, tool in ipairs(ToolFolder:GetChildren()) do
            tools[tool] = true
        end

        print("=== MURIÓ ===")
        print("CurrentTool: None")

    end)

end

if player.Character then
    setupCharacter(player.Character)
end

player.CharacterAdded:Connect(setupCharacter)

print("=== SCRIPT LISTO ===")
