local GROUP_ID = 693335996
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function checkForGroupMember()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player:IsInGroup(GROUP_ID) then
            LocalPlayer:Kick(player.Name .. " joined the server.")
            return true
        end
    end
    return false
end

-- Ständig prüfen (z.B. alle 1 Sekunde)
while true do
    if checkForGroupMember() then
        break -- Falls gekickt, Schleife beenden
    end
    task.wait(1) -- 1 Sekunde warten
end

-- Zusätzlich prüfen, wenn ein neuer Spieler joint
Players.PlayerAdded:Connect(function(player)
    if player ~= LocalPlayer and player:IsInGroup(GROUP_ID) then
        LocalPlayer:Kick(player.Name .. " joined the server.")
    end
end)
