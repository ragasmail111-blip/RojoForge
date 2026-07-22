local replicatedStorage = game:GetService("ReplicatedStorage")

local RojoForge = require(replicatedStorage:WaitForChild("RojoForge"))

local configuration = RojoForge.Configuration
local logger = RojoForge.Logger.new("BasicGameClient", configuration.logLevel)
local network = RojoForge.Network.new(configuration.remoteFolderName)

---Display the example server's welcome payload in output.
---@param payload table
local function onWelcome(payload)
	if type(payload) ~= "table" then
		return
	end

	logger:info(payload.message or "Welcome payload received.")
end

network:onClientEvent("Welcome", onWelcome)
