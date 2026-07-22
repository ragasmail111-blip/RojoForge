local dataStoreService = game:GetService("DataStoreService")
local runService = game:GetService("RunService")

local DataStore = {}
DataStore.__index = DataStore

local DEFAULT_RETRIES = 3
local DEFAULT_RETRY_DELAY = 1

---Retry a yielding DataStore operation before returning failure.
---@param self table
---@param operation function
---@return boolean, any
local function retryOperation(self, operation)
	local lastError = nil

	for attempt = 1, self.retries do
		local success, result = pcall(operation)
		if success then
			return true, result
		end

		lastError = result

		if attempt < self.retries then
			task.wait(self.retryDelay)
		end
	end

	return false, lastError
end

---Create a server-only DataStore wrapper.
---@param name string
---@param options table
---@return table
function DataStore.new(name, options)
	assert(runService:IsServer(), "DataStore can only be created on the server.")
	assert(type(name) == "string" and name ~= "", "DataStore name must be a non-empty string.")

	options = options or {}

	local self = setmetatable({}, DataStore)

	self.name = name
	self.scope = options.scope
	self.retries = options.retries or DEFAULT_RETRIES
	self.retryDelay = options.retryDelay or DEFAULT_RETRY_DELAY
	self.store = dataStoreService:GetDataStore(name, self.scope)

	return self
end

---Read a value by key.
---@param key string
---@return boolean, any
function DataStore:get(key)
	return retryOperation(self, function()
		return self.store:GetAsync(key)
	end)
end

---Set a value by key.
---@param key string
---@param value any
---@return boolean, any
function DataStore:set(key, value)
	return retryOperation(self, function()
		self.store:SetAsync(key, value)
		return value
	end)
end

---Update a value by key.
---@param key string
---@param transform function
---@return boolean, any
function DataStore:update(key, transform)
	assert(type(transform) == "function", "DataStore transform must be a function.")

	return retryOperation(self, function()
		return self.store:UpdateAsync(key, transform)
	end)
end

---Remove a value by key.
---@param key string
---@return boolean, any
function DataStore:remove(key)
	return retryOperation(self, function()
		return self.store:RemoveAsync(key)
	end)
end

return DataStore
