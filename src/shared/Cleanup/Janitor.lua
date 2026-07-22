local Janitor = {}
Janitor.__index = Janitor

local DEFAULT_METHODS = {
	Instance = "Destroy",
	RBXScriptConnection = "Disconnect",
}

---Resolve the cleanup method for common Roblox values.
---@param task any
---@param methodName any
---@return any
local function getCleanupMethod(task, methodName)
	if methodName ~= nil then
		return methodName
	end

	if type(task) == "function" then
		return true
	end

	local taskType = typeof(task)
	if DEFAULT_METHODS[taskType] then
		return DEFAULT_METHODS[taskType]
	end

	if type(task) == "table" then
		if type(task.destroy) == "function" then
			return "destroy"
		end

		if type(task.Destroy) == "function" then
			return "Destroy"
		end

		if type(task.cleanup) == "function" then
			return "cleanup"
		end

		if type(task.Cleanup) == "function" then
			return "Cleanup"
		end
	end

	return nil
end

---Run one cleanup record using its configured method.
---@param record table
local function cleanupRecord(record)
	local task = record.task
	local methodName = record.methodName

	if methodName == true then
		task()
		return
	end

	if type(methodName) == "function" then
		methodName(task)
		return
	end

	task[methodName](task)
end

---Create a new cleanup container.
---@return table
function Janitor.new()
	local self = setmetatable({}, Janitor)

	self.tasks = {}
	self.index = {}
	self.destroyed = false

	return self
end

---Track a task and optionally replace any previous task at key.
---@param task any
---@param methodName any
---@param key any
---@return any
function Janitor:add(task, methodName, key)
	assert(not self.destroyed, "Cannot add tasks to a destroyed Janitor.")
	assert(task ~= nil, "Janitor task cannot be nil.")

	local cleanupMethod = getCleanupMethod(task, methodName)
	assert(cleanupMethod ~= nil, "Janitor could not infer a cleanup method.")

	local record = {
		task = task,
		methodName = cleanupMethod,
	}

	if key ~= nil then
		self:remove(key)
		self.index[key] = record
		return task
	end

	table.insert(self.tasks, record)

	return task
end

---Clean and forget the task stored at key.
---@param key any
---@return any
function Janitor:remove(key)
	local record = self.index[key]
	if not record then
		return nil
	end

	self.index[key] = nil
	cleanupRecord(record)

	return record.task
end

---Clean every tracked task.
function Janitor:cleanup()
	for key, record in pairs(self.index) do
		self.index[key] = nil
		cleanupRecord(record)
	end

	for index = #self.tasks, 1, -1 do
		local record = self.tasks[index]
		self.tasks[index] = nil
		cleanupRecord(record)
	end
end

---Clean and permanently close this container.
function Janitor:destroy()
	if self.destroyed then
		return
	end

	self:cleanup()
	self.destroyed = true
end

return Janitor
