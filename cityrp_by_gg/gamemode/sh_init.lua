-- City RP by GG: City Roleplay Framework (Shared)

-- This file sets up shared gamemode basics.
AddCSLuaFile("sh_init.lua") -- Send to client
GM = GM or GAMEMODE -- Derive from base
GM.Name = "2000's City Roleplay"
GM.Author = "Disastrous & Grok"
GM.Email = ""
GM.Website = ""
GM.Version = "0.1"

-- Basic shared constants (expand later)
CITYRP = {} -- Global table for our stuff to avoid pollution
CITYRP.Jobs = {} -- Job table stub
CITYRP.JOB_CITIZEN = 1

-- Include shared files
include("cl_language.lua") -- For phrases
CITYRP.lang.t = CITYRP.lang.tbl[CITYRP.lang.selected]

-- Shared function example (prefixed)
function cityrp_GetPhrase(key, ...)
    return string.format(CITYRP.lang.t[key] or key, ...)
end

print("[CityRP] Shared init loaded.")