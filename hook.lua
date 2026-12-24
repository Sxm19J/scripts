-- USAGE: 
-- local ReplicatedStorage = game:GetService("ReplicatedStorage")
-- local Event = ReplicatedStorage.endpoints.client_to_server.get_typed_challenges
-- don't type this but Event:InvokeServer() from your remotespy

local function dump(value, indent)
    indent = indent or ""
    if type(value) ~= "table" then
        return tostring(value)
    end
    local lines = {"{"}
    for k, v in pairs(value) do
        local keyStr = type(k) == "string" and k or ("[" .. tostring(k) .. "]")
        table.insert(lines, indent .. "  " .. keyStr .. " = " .. dump(v, indent .. "  ") .. ",")
    end
    table.insert(lines, indent .. "}")
    return table.concat(lines, "\n")
end

local function run()
    local success, result = pcall(function()
        return Event:InvokeServer()
    end)

    if success then
        print("Result:")
        print(dump(result))
    else
        warn("Failed:", result)
    end

    return result
end

function help()
  print("Set Event as variable to whatever :InvokeServer() you're doing")
end

run()
