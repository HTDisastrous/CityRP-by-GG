-- City RP by GG: Commands (Server)

-- Simple command system
local commands = {}

function cityrp_command_add(cmd, min_args, func)
    commands[cmd:lower()] = {min_args = min_args or 0, func = func}
end

hook.Add("PlayerSay", "cityrp_commands", function(ply, text)
    if text:sub(1, 1) == "/" then
        local parts = string.Explode(" ", text:sub(2))
        local cmd = parts[1]:lower()
        table.remove(parts, 1)
        
        local command = commands[cmd]
        if command then
            if #parts < command.min_args then
                ply:ChatPrint("Invalid arguments for /" .. cmd)
                return ""
            end
            local success, err = pcall(command.func, ply, parts)
            if not success then
                ply:ChatPrint("Error: " .. (err or "Unknown error"))
            end
            return ""
        end
    end
end)

-- Command to change RP name
cityrp_command_add("name", 1, function(ply, args)
    local name = table.concat(args, " "):sub(1, 64):Trim()
    
    if not name or name:match("%p") or name:match("%d") or name:len() < 7 then
        ply:ChatPrint("Invalid name! Must be at least 7 characters, no punctuation or numbers.")
        return
    end
    
    ply:SetNWString("cityrp_name", name)
    cityrp_DBQuery("UPDATE players SET name = " .. sql.SQLStr(name) .. " WHERE steamid = " .. sql.SQLStr(ply:SteamID()))
    
    ply:ChatPrint("Your RP name has been changed to: " .. name)
    print("[CityRP] " .. ply:Nick() .. " (" .. ply:SteamID() .. ") changed their RP name to '" .. name .. "'.")
end)

print("[CityRP] Commands loaded.")