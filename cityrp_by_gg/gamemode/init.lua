-- City RP by GG: City Roleplay Framework (Server)

AddCSLuaFile("cl_init.lua")
AddCSLuaFile("sh_init.lua")
AddCSLuaFile("cl_language.lua")
AddCSLuaFile("libraries/cl_hud.lua")
AddCSLuaFile("derma/qderma.lua")

include("sh_init.lua")

-- Load configs and libraries
include("sv_config.lua")
include("libraries/sv_database.lua")
include("libraries/sv_hud.lua")
include("commands/sv_commands.lua")

-- Server initialization hook
function GM:Initialize()
    print("[CityRP] Server initializing...")
    
    -- Database setup
    cityrp_DBConnect()
    
    -- Create example table if not exists
    cityrp_DBQuery("CREATE TABLE IF NOT EXISTS players (steamid TEXT PRIMARY KEY, money INTEGER DEFAULT 0, name TEXT DEFAULT '')")
    
    -- Load plugins later here
end

-- Player spawn hook example
function GM:PlayerInitialSpawn(ply)
    print("[CityRP] Player " .. ply:Nick() .. " spawned.")
    
    local steamid = ply:SteamID()
    cityrp_DBQuery("SELECT money, name FROM players WHERE steamid = " .. sql.SQLStr(steamid), function(result)
        if result and result[1] then
            ply:SetNWInt("cityrp_money", tonumber(result[1].money) or 0)
            ply:SetNWString("cityrp_name", result[1].name or ply:Nick())
        else
            ply:SetNWInt("cityrp_money", CITYRP.Config.StartMoney)
            ply:SetNWString("cityrp_name", ply:Nick())
            cityrp_DBQuery("INSERT INTO players (steamid, money, name) VALUES (" .. sql.SQLStr(steamid) .. ", " .. CITYRP.Config.StartMoney .. ", " .. sql.SQLStr(ply:Nick()) .. ")")
        end
    end)
end

print("[CityRP] Server init loaded.")