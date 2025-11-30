-- City RP by GG: Client HUD (Client)

-- Create Tahoma font (for HUD/Derma)
surface.CreateFont("cityrp_font", {
    font = "Tahoma",
    size = 16,
    weight = 500,
    antialias = true,
})

-- Hide default health bar
hook.Add("HUDShouldDraw", "cityrp_hide_default_hud", function(name)
    if name == "CHudHealth" or name == "CHudBattery" then
        return false
    end
    return true
end)

-- Precache icon material
local userIcon = Material("icon16/user.png", "noclamp smooth")

-- Basic HUD hook (prefixed)
hook.Add("HUDPaint", "cityrp_hud", function()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end
    
    local rpname = ply:GetNWString("cityrp_name", ply:Nick())
    local font = "cityrp_font"
    surface.SetFont(font)
    local nameLabel = "Name: "
    local label_tw, label_th = surface.GetTextSize(nameLabel)
    local name_tw, name_th = surface.GetTextSize(rpname)
    local th = math.max(label_th, name_th)
    
    local iconSize = 16
    local h = 24
    local w = 10 + iconSize + 10 + label_tw + 7 + name_tw + 10  -- Left margin 10 + icon + 10 + label + 7 + name + right margin 10
    local x = 20
    local y = ScrH() - h - 25  -- Positioned similarly to original
    local radius = 6
    
    -- Background (black semi-transparent)
    draw.RoundedBox(radius, x, y, w, h, Color(0, 0, 0, 150))
    
    -- Icon (10px from left, centered vertically)
    surface.SetMaterial(userIcon)
    surface.SetDrawColor(200, 200, 200, 255)  -- Grey tint
    surface.DrawTexturedRect(x + 10, y + (h - iconSize) / 2, iconSize, iconSize)
    
    -- "Name:" (10px right of icon, centered vertically)
    local label_x = x + 10 + iconSize + 10
    draw.SimpleText(nameLabel, font, label_x, y + (h - th) / 2, Color(200, 200, 200, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    
    -- RP Name (7px right of "Name:", centered vertically)
    local name_x = label_x + label_tw + 7
    draw.SimpleText(rpname, font, name_x, y + (h - th) / 2, Color(200, 200, 200, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    
    -- Outline (grey semi-transparent)
    surface.SetDrawColor(100, 100, 100, 100)
    surface.DrawOutlinedRect(x, y, w, h)
end)

print("[CityRP] Client HUD loaded.")