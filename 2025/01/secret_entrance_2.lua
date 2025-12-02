#!/usr/bin/env lua

local position = 50
local acc, inc = 0, 1

print("position:\t" .. position .. "\n")

for line in io.lines() do
	local direction, distance = string.sub(line, 1, 1), tonumber(string.sub(line, 2))

	if direction == "L" then
		inc = -1
	else
		inc = 1
	end

	while distance > 0 do
		position = position + inc

		if position == 100 then
			position = 0
		elseif position == -1 then
			position = 99
		end

		if position == 0 then
			acc = acc + 1
		end

		distance = distance - 1
	end
end

print(acc)
