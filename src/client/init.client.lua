local replicatedStorage = game:GetService("ReplicatedStorage")

local RojoForge = require(replicatedStorage:WaitForChild("RojoForge"))

local configuration = RojoForge.Configuration
local logger = RojoForge.Logger.new("Client", configuration.logLevel)
local network = RojoForge.Network.new(configuration.remoteFolderName)
local maid = RojoForge.Janitor.new()

---Handle server lifecycle messages from the starter project.
---@param payload table
local function onSystemMessage(payload)
	if type(payload) ~= "table" then
		return
	end

	logger:info(payload.message or "Received system message.")
end

logger:info("Client initialized.")
maid:add(network:onClientEvent("SystemMessage", onSystemMessage), "Disconnect", "systemMessage")
