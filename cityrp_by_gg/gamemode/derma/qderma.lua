-- City RP by GG: Quick Derma Utilities (Client)

-- Stub for Derma panels using Tahoma font

-- Example function (prefixed)
function cityrp_CreateMenu()
    local frame = vgui.Create("DFrame")
    frame:SetSize(300, 200)
    frame:Center()
    frame:SetTitle("CityRP Menu")
    frame:MakePopup()
   
    local label = vgui.Create("DLabel", frame)
    label:SetPos(10, 30)
    label:SetText(cityrp_GetPhrase("welcome", "Menu"))
    label:SetFont("cityrp_font")
    label:SizeToContents()
end

-- Call this via concommand later, e.g., concommand.Add("cityrp_menu", cityrp_CreateMenu)
print("[CityRP] Quick Derma loaded.")