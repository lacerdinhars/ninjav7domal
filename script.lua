-- DIVISIONAL NINJA V8 (EXTREME RANGE & CLEAN)
-- Ativação: [K] Aimbot Ultra | [V] ESP Full Range

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

local AimbotAtivo = false
local EspAtivo = false
local MAX_DIST = 2000 -- Alcance extremo para Raids e Arena

-- Notificação
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "Divisional V8",
    Text = "Alcance Máximo Ativado! K: Mira | V: ESP",
    Duration = 5
})

local function IsVisible(targetPart)
    local character = LocalPlayer.Character
    if not character then return false end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {character, targetPart.Parent}
    local result = workspace:Raycast(Camera.CFrame.Position, targetPart.Position - Camera.CFrame.Position, params)
    return result == nil
end

local function GetClosest()
    local target = nil
    local shortestDistance = math.huge 

    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Team ~= LocalPlayer.Team and p.Character and p.Character:FindFirstChild("Head") then
            local head = p.Character.Head
            local pos, onScreen = Camera:WorldToViewportPoint(head.Position)
            
            if onScreen and IsVisible(head) then
                local mousePos = Vector2.new(Mouse.X, Mouse.Y)
                local screenPos = Vector2.new(pos.X, pos.Y)
                local distance = (mousePos - screenPos).Magnitude
                
                -- Detecta qualquer um na tela, priorizando o mais próximo da mira
                if distance < 1000 then -- Círculo de detecção expandido
                    target = head
                    shortestDistance = distance
                end
            end
        end
    end
    return target
end

RunService.RenderStepped:Connect(function()
    if AimbotAtivo then
        local target = GetClosest()
        if target then
            local targetCFrame = CFrame.new(Camera.CFrame.Position, target.Position)
            Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, 0.1)
        end
    end
end)

Mouse.KeyDown:Connect(function(key)
    if key:lower() == "k" then
        AimbotAtivo = not AimbotAtivo
    elseif key:lower() == "v" then
        EspAtivo = not EspAtivo
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                if EspAtivo then
                    local hl = p.Character:FindFirstChild("Div_View") or Instance.new("Highlight", p.Character)
                    hl.Name = "Div_View"
                    hl.FillTransparency = 0.5
                    hl.OutlineTransparency = 0
                    hl.Adornee = p.Character
                    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    hl.OutlineColor = (p.Team == LocalPlayer.Team) and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
                else
                    if p.Character:FindFirstChild("Div_View") then p.Character.Div_View:Destroy() end
                end
            end
        end
    end
end)
