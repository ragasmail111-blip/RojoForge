local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")

local Network = {}
Network.__index = Network

local DEFAULT_FOLDER_NAME = "RojoForgeRemotes"

---Create or wait for the shared remote folder depending on runtime side.
---@param folderName string
---@return Folder
local function getRemoteFolder(folderName)
	local folder = replicatedStorage:FindFirstChild(folderName)

	if folder then
		return folder
	end

	if runService:IsClient() then
		return replicatedStorage:WaitForChild(folderName)
	end

	folder = Instance.new("Folder")
	folder.Name = folderName
	folder.Parent = replicatedStorage

	return folder
end

---Create a network facade around a remote folder.
---@param folderName string
---@return table
function Network.new(folderName)
	local self = setmetatable({}, Network)

	self.folderName = folderName or DEFAULT_FOLDER_NAME
	self.folder = nil
	self.cache = {}

	return self
end

---Resolve the remote folder lazily so configuration can load first.
---@return Folder
function Network:getFolder()
	if self.folder then
		return self.folder
	end

	self.folder = getRemoteFolder(self.folderName)

	return self.folder
end

---Create or wait for a remote instance by name and class.
---@param remoteName string
---@param className string
---@return Instance
function Network:getRemote(remoteName, className)
	local cacheKey = className .. ":" .. remoteName

	if self.cache[cacheKey] then
		return self.cache[cacheKey]
	end

	local folder = self:getFolder()
	local remote = folder:FindFirstChild(remoteName)

	if not remote and runService:IsServer() then
		remote = Instance.new(className)
		remote.Name = remoteName
		remote.Parent = folder
	end

	if not remote then
		remote = folder:WaitForChild(remoteName)
	end

	assert(remote:IsA(className), string.format("%s must be a %s.", remoteName, className))

	self.cache[cacheKey] = remote

	return remote
end

---Resolve a RemoteEvent by name.
---@param remoteName string
---@return RemoteEvent
function Network:getEvent(remoteName)
	return self:getRemote(remoteName, "RemoteEvent")
end

---Resolve a RemoteFunction by name.
---@param remoteName string
---@return RemoteFunction
function Network:getFunction(remoteName)
	return self:getRemote(remoteName, "RemoteFunction")
end

---Listen for a client-to-server event.
---@param remoteName string
---@param callback function
---@return RBXScriptConnection
function Network:onServerEvent(remoteName, callback)
	assert(runService:IsServer(), "onServerEvent can only run on the server.")
	return self:getEvent(remoteName).OnServerEvent:Connect(callback)
end

---Listen for a server-to-client event.
---@param remoteName string
---@param callback function
---@return RBXScriptConnection
function Network:onClientEvent(remoteName, callback)
	assert(runService:IsClient(), "onClientEvent can only run on the client.")
	return self:getEvent(remoteName).OnClientEvent:Connect(callback)
end

---Fire a RemoteEvent from client to server.
---@param remoteName string
function Network:fireServer(remoteName, ...)
	assert(runService:IsClient(), "fireServer can only run on the client.")
	self:getEvent(remoteName):FireServer(...)
end

---Fire a RemoteEvent from server to one client.
---@param remoteName string
---@param player Player
function Network:fireClient(remoteName, player, ...)
	assert(runService:IsServer(), "fireClient can only run on the server.")
	self:getEvent(remoteName):FireClient(player, ...)
end

---Fire a RemoteEvent from server to all clients.
---@param remoteName string
function Network:fireAllClients(remoteName, ...)
	assert(runService:IsServer(), "fireAllClients can only run on the server.")
	self:getEvent(remoteName):FireAllClients(...)
end

---Invoke a RemoteFunction from client to server.
---@param remoteName string
---@return ...
function Network:invokeServer(remoteName, ...)
	assert(runService:IsClient(), "invokeServer can only run on the client.")
	return self:getFunction(remoteName):InvokeServer(...)
end

---Register a server RemoteFunction callback.
---@param remoteName string
---@param callback function
---@return function
function Network:onServerInvoke(remoteName, callback)
	assert(runService:IsServer(), "onServerInvoke can only run on the server.")

	local remoteFunction = self:getFunction(remoteName)
	remoteFunction.OnServerInvoke = callback

	return function()
		if remoteFunction.OnServerInvoke == callback then
			remoteFunction.OnServerInvoke = nil
		end
	end
end

return Network
