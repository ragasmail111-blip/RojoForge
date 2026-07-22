-- selene: allow(undefined_variable)

return function()
	local replicatedStorage = game:GetService("ReplicatedStorage")
	local RojoForge = require(replicatedStorage:WaitForChild("RojoForge"))
	local Signal = RojoForge.Signal

	describe("Signal", function()
		it("fires connected callbacks", function()
			local signal = Signal.new()
			local received = nil

			signal:connect(function(value)
				received = value
			end)

			signal:fire("ready")
			task.wait()

			expect(received).to.equal("ready")
			signal:destroy()
		end)

		it("disconnects callbacks", function()
			local signal = Signal.new()
			local count = 0
			local connection = signal:connect(function()
				count += 1
			end)

			connection:disconnect()
			signal:fire()
			task.wait()

			expect(count).to.equal(0)
			signal:destroy()
		end)
	end)
end
