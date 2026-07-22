local playersService = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")

local RojoForge = require(replicatedStorage:WaitForChild("RojoForge"))

local configuration = RojoForge.Configuration
local logger = RojoForge.Logger.new("BasicGameServer", configuration.logLevel)
local network = RojoForge.Network.new(configuration.remoteFolderName)

---Send a welcome payload when a player joins the example place.
---@param player Player
local function onPlayerAdded(player)
	logger:info("Player joined.", player.Name)

	network:fireClient("Welcome", player, {
		message = "BasicGame is running on RojoForge.",
	})
end

playersService.PlayerAdded:Connect(onPlayerAdded)

for _, player in ipairs(playersService:GetPlayers()) do
	task.spawn(onPlayerAdded, player)
end
