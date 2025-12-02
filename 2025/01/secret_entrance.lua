#!/usr/bin/env lua

local position = 50
local acc = 0
local raw_sum = 0

for line in io.lines() do
	local direction, distance = string.sub(line, 1, 1), tonumber(string.sub(line, 2))
	print(direction, distance)

	if direction == "L" then
		raw_sum = position - distance
		print("raw sum: " .. raw_sum)
		position = raw_sum % 100
	else
		raw_sum = position + distance
		print("raw sum: " .. raw_sum)
		position = raw_sum % 100
	end

	print("position: " .. position)

	if position == 0 then
		acc = acc + 1
	end

	print("acc:" .. acc)
end

print(acc)
