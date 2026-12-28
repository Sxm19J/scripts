function feed(x, y, amount)
	local Event = game:GetService("ReplicatedStorage").Events.ConstructHiveCellFromEgg
	Event:InvokeServer(
		tonumber(x),
		tonumber(y),
		"Treat",
		tonumber(amount),
		false,
		nil
	)
end
x = {1, 2, 3, 4, 5}
y = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10}

function feedall(num)

	for _, xv in ipairs(x) do
		for _, yv in ipairs(y) do
			feed(xv, yv, num)
			task.wait(.5)
		end
	end
end

feedall(10000000)
