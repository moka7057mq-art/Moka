local UserInputService = game:GetService("UserInputService")

setfflag("TouchEnabled", "False") 
setfflag("ConsoleEnabled", "True")

local metatbl = getrawmetatable(game)
local oldindex = metatbl.__index
setreadonly(metatbl, false)

metatbl.__index = newcclosure(function(self, index)
    if self == UserInputService and index == "GamepadEnabled" then
        return true
    elseif self == UserInputService and index == "TouchEnabled" then
        return false
    end
    return oldindex(self, index)
end)

setreadonly(metatbl, true)
print("Device spoofed to Console successfully!")
