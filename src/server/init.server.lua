local playersService = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")

local RojoForge = require(replicatedStorage:WaitForChild("RojoForge"))

local configuration = RojoForge.Configuration
local logger = RojoForge.Logger.new("Server", configuration.logLevel)
local network = RojoForge.Network.new(configuration.remoteFolderName)
local maid = RojoForge.Janitor.new()

---Send a small lifecycle message so the starter project proves remotes work.
---@param player Player
local function onPlayerAdded(player)
	if not configuration.featureFlags.enableExampleMessages then
		return
	end

	network:fireClient("SystemMessage", player, {
		message = "Welcome to RojoForge.",
	})
end

---Clean project resources when the server closes.
local function bindShutdown()
	game:BindToClose(function()
		maid:cleanup()
	end)
end

logger:info("Server initialized.")
maid:add(playersService.PlayerAdded:Connect(onPlayerAdded), "Disconnect", "playerAdded")
bindShutdown()

for _, player in ipairs(playersService:GetPlayers()) do
	task.spawn(onPlayerAdded, player)
end
