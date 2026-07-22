local Signal = {}
Signal.__index = Signal

---Create a lightweight local event object.
---@return table
function Signal.new()
	local self = setmetatable({}, Signal)

	self.connections = {}
	self.waitingThreads = {}
	self.destroyed = false

	return self
end

---Connect a callback to the signal.
---@param callback function
---@return table
function Signal:connect(callback)
	assert(type(callback) == "function", "Signal callback must be a function.")
	assert(not self.destroyed, "Cannot connect to a destroyed signal.")

	local connection = {
		connected = true,
		callback = callback,
		signal = self,
	}

	---Disconnect this callback from the owning signal.
	function connection:disconnect()
		if not self.connected then
			return
		end

		self.connected = false

		for index = #self.signal.connections, 1, -1 do
			if self.signal.connections[index] == self then
				table.remove(self.signal.connections, index)
				break
			end
		end
	end

	table.insert(self.connections, connection)

	return connection
end

---Connect a callback that runs once.
---@param callback function
---@return table
function Signal:once(callback)
	local connection

	connection = self:connect(function(...)
		connection:disconnect()
		callback(...)
	end)

	return connection
end

---Fire the signal for all connected callbacks and waiters.
function Signal:fire(...)
	if self.destroyed then
		return
	end

	for _, connection in ipairs(table.clone(self.connections)) do
		if connection.connected then
			task.spawn(connection.callback, ...)
		end
	end

	local waitingThreads = self.waitingThreads
	self.waitingThreads = {}

	for _, waitingThread in ipairs(waitingThreads) do
		task.spawn(waitingThread, ...)
	end
end

---Yield until the signal fires.
---@return ...
function Signal:wait()
	assert(not self.destroyed, "Cannot wait on a destroyed signal.")

	local waitingThread = coroutine.running()
	table.insert(self.waitingThreads, waitingThread)

	return coroutine.yield()
end

---Disconnect every callback and release waiting threads.
function Signal:destroy()
	if self.destroyed then
		return
	end

	self.destroyed = true

	for _, connection in ipairs(self.connections) do
		connection.connected = false
	end

	table.clear(self.connections)

	for _, waitingThread in ipairs(self.waitingThreads) do
		task.spawn(waitingThread)
	end

	table.clear(self.waitingThreads)
end

return Signal
