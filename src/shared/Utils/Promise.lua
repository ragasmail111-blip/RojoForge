local Promise = {}
Promise.__index = Promise

local STATUS_PENDING = "Pending"
local STATUS_FULFILLED = "Fulfilled"
local STATUS_REJECTED = "Rejected"

---Settle a pending promise and flush queued handlers.
---@param self table
---@param status string
---@param value any
local function settle(self, status, value)
	if self.status ~= STATUS_PENDING then
		return
	end

	self.status = status
	self.value = value

	for _, handler in ipairs(self.queue) do
		task.defer(handler)
	end

	table.clear(self.queue)
end

---Adopt another promise when chaining callbacks.
---@param value any
---@param resolve function
---@param reject function
local function resolveValue(value, resolve, reject)
	if getmetatable(value) == Promise then
		value:andThen(resolve, reject)
		return
	end

	resolve(value)
end

---Create a promise and run the executor on a task thread.
---@param executor function
---@return table
function Promise.new(executor)
	assert(type(executor) == "function", "Promise executor must be a function.")

	local self = setmetatable({}, Promise)

	self.status = STATUS_PENDING
	self.value = nil
	self.queue = {}

	local function resolve(value)
		resolveValue(value, function(resolvedValue)
			settle(self, STATUS_FULFILLED, resolvedValue)
		end, function(reason)
			settle(self, STATUS_REJECTED, reason)
		end)
	end

	local function reject(reason)
		settle(self, STATUS_REJECTED, reason)
	end

	task.spawn(function()
		local success, result = pcall(executor, resolve, reject)
		if not success then
			reject(result)
		end
	end)

	return self
end

---Create an already fulfilled promise.
---@param value any
---@return table
function Promise.resolve(value)
	return Promise.new(function(resolve)
		resolve(value)
	end)
end

---Create an already rejected promise.
---@param reason any
---@return table
function Promise.reject(reason)
	return Promise.new(function(_, reject)
		reject(reason)
	end)
end

---Resolve with value after the requested delay.
---@param seconds number
---@param value any
---@return table
function Promise.delay(seconds, value)
	return Promise.new(function(resolve)
		task.delay(seconds, resolve, value)
	end)
end

---Chain fulfillment and rejection callbacks.
---@param onFulfilled function
---@param onRejected function
---@return table
function Promise:andThen(onFulfilled, onRejected)
	return Promise.new(function(resolve, reject)
		local function runHandler()
			local callback = self.status == STATUS_FULFILLED and onFulfilled or onRejected

			if type(callback) ~= "function" then
				if self.status == STATUS_FULFILLED then
					resolve(self.value)
					return
				end

				reject(self.value)
				return
			end

			local success, result = pcall(callback, self.value)
			if not success then
				reject(result)
				return
			end

			resolveValue(result, resolve, reject)
		end

		if self.status == STATUS_PENDING then
			table.insert(self.queue, runHandler)
			return
		end

		task.defer(runHandler)
	end)
end

---Handle a rejected promise.
---@param onRejected function
---@return table
function Promise:catch(onRejected)
	return self:andThen(nil, onRejected)
end

---Run a callback regardless of fulfillment state.
---@param callback function
---@return table
function Promise:finally(callback)
	return self:andThen(function(value)
		callback()
		return value
	end, function(reason)
		callback()
		return Promise.reject(reason)
	end)
end

return Promise
