-- World Shards Test Script
-- This script handles basic server-side functionality for player joins

local Players = game:GetService("Players")

-- Function to handle when a player joins the game
local function onPlayerAdded(player)
    print("World Shards is loading!")
    print("Player joined: " .. player.Name)
    
    -- Wait for the player's character to spawn
    player.CharacterAdded:Connect(function(character)
        print(player.Name .. " has spawned into World Shards!")
    end)
end

-- Connect the function to the PlayerAdded event
Players.PlayerAdded:Connect(onPlayerAdded)

-- Handle players who might already be in the game when script starts
for _, player in pairs(Players:GetPlayers()) do
    onPlayerAdded(player)
end

print("World Shards server script initialized!")