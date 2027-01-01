-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDGamepadTester = {}
package.loaded["org.allbinary.game.canvas.GDGamepadTester"] = GDGamepadTester

local Control = {}
require("java.lang.String")
local function java_lazy(name)
    local module
    return setmetatable({}, {__jmodule = name,
        __index = function(_, key) module = module or require(name) return module[key] end,
        __newindex = function(_, key, value) module = module or require(name) module[key] = value end})
end
local function java_real(class)
    local metatable = type(class) == "table" and getmetatable(class)
    if metatable and rawget(metatable, "__jmodule") then return require(metatable.__jmodule) end
    return class
end

local ArrayList = java_lazy("java.util.ArrayList")
local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) > 0 then
        for index = 1, size do array[index] = java_new_array(default, ...) end
    else
        for index = 1, size do array[index] = default end
    end
    return array
end

-- JNI element code (I, J, S, B, F, D) of a primitive array for the overload type dispatch
local function java_typed_array(code, array)
    array.jt = code
    return array
end

local java_fmod = math.fmod
local function java_div_zero()
    error(require("java.lang.ArithmeticException").new("/ by zero"), 0)
end

local function java_idiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    if q == 0x80000000 then return -0x80000000 end
    return q | 0
end

local function java_ldiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    return q | 0
end

local function java_irem(a, b)
    if b == 0 then java_div_zero() end
    return java_fmod(a, b)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        if b == 0 then java_div_zero() end
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_rem(a, b)
    if b == 0 and math.type(a) == "integer" and math.type(b) == "integer" then java_div_zero() end
    return java_fmod(a, b)
end

local function java_lsar(a, n)
    n = n & 63
    if n == 63 then if a < 0 then return -1 end return 0 end
    return a // (1 << n)
end

local function java_int(value)
    if math.type(value) == "integer" then return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000 end
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

local function java_long(value)
    if math.type(value) == "integer" then return value end
    if type(value) == "string" then return java_int(value) end
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

local function java_round_i(value)
    value = value + 0.5
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    return (value // 1) | 0
end

local function java_round_l(value)
    value = value + 0.5
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
    return (value // 1) | 0
end

local function java_fmax(a, b)
    if a ~= a then return a end
    if b ~= b then return b end
    if a == 0 and b == 0 then if 1 / a < 0 then return b end return a end
    if a >= b then return a end
    return b
end

local function java_fmin(a, b)
    if a ~= a then return a end
    if b ~= b then return b end
    if a == 0 and b == 0 then if 1 / b < 0 then return b end return a end
    if a <= b then return a end
    return b
end

-- Passive GamepadTester row. Only the local input adapter updates controller state. 
-- class table GDGamepadTester is declared before the requires
GDGamepadTester.__index = GDGamepadTester
GDGamepadTester.className = "GDGamepadTester"
GDGamepadTester.javaClassName = "org.allbinary.game.canvas.GDGamepadTester"
-- class table Control is declared before the requires
    Control.__index = Control
    Control.className = "Control"
    Control.javaClassName = "org.allbinary.game.canvas.GDGamepadTester$Control"
    GDGamepadTester.Control = Control

    function Control:_init_fields()
        if self.name_f == nil then self.name_f = nil end
        if self.frame == nil then self.frame = nil end
        if self.button == nil then self.button = nil end
        if self.x == nil then self.x = 0 end
        if self.y == nil then self.y = 0 end
        if self.image == nil then self.image = nil end
    end
    

    function Control._jinit(self, state, spec)
        Control._init_fields(self)
            self.name_f = spec[1]
            self.frame = spec[2]
            self.image = state:worldImage(spec[3])[1]
            self.x = java_int(require("java.lang.Double").parseDouble(spec[4]))
            self.y = java_int(require("java.lang.Double").parseDouble(spec[5]))
            if ("_Button" == "" or string.sub(self.name_f, -#"_Button") == "_Button") then
                self.button = string.sub(self.name_f, (0) + 1, #self.name_f - 7)
            elseif (("LeftTrigger") == self.name_f) then
                self.button = "LT"
            elseif (("RightTrigger") == self.name_f) then
                self.button = "RT"
            else
                self.button = self.name_f
            end
        return self
    end

    function Control.new(...)
        local self = setmetatable({}, Control)
        Control._jinit(self, ...)
        return self
    end


function GDGamepadTester:_init_fields()
    if self.state_pGDGamepadTester == nil then self.state_pGDGamepadTester = nil end
    self.controls_pGDGamepadTester = ArrayList.new()
    if self.sceneWidth_pGDGamepadTester == nil then self.sceneWidth_pGDGamepadTester = 0 end
    if self.sceneHeight_pGDGamepadTester == nil then self.sceneHeight_pGDGamepadTester = 0 end
    if self.width_pGDGamepadTester == nil then self.width_pGDGamepadTester = 0 end
    if self.height_pGDGamepadTester == nil then self.height_pGDGamepadTester = 0 end
    if self.player == nil then self.player = 0 end
end


function GDGamepadTester._jinit(self, state, player, specs, width, height, sceneWidth, sceneHeight)
    GDGamepadTester._init_fields(self)
        self.state_pGDGamepadTester = state
        self.player = player
        self.width_pGDGamepadTester = width
        self.height_pGDGamepadTester = height
        self.sceneWidth_pGDGamepadTester = sceneWidth
        self.sceneHeight_pGDGamepadTester = sceneHeight
        for java_i_N67159, spec in require("allbinary_java").each(specs) do
            if rawequal((spec.n or #spec), 5) and not ((#spec[3] == 0)) then
                self.controls_pGDGamepadTester:add(Control.new(state, spec))
            end
        end
    return self
end

function GDGamepadTester.new(...)
    local self = setmetatable({}, GDGamepadTester)
    GDGamepadTester._jinit(self, ...)
    return self
end


function GDGamepadTester:connected()
        return not ((#self.state_pGDGamepadTester:gamepadType(self.player) == 0))
end


function GDGamepadTester:direction()
        if self.state_pGDGamepadTester:buttonHeld(self.player, "Right") then
            return "Right"
        end
        if self.state_pGDGamepadTester:buttonHeld(self.player, "Left") then
            return "Left"
        end
        if self.state_pGDGamepadTester:buttonHeld(self.player, "Down") then
            return "Down"
        end
        if self.state_pGDGamepadTester:buttonHeld(self.player, "Up") then
            return "Up"
        end
        return "Default"
end


function GDGamepadTester:offset(right, vertical)
        return java_round_i((GDGamepadTester.TRAVEL + 0.0) * self.state_pGDGamepadTester:axisValue(self.player, (function() if right then return "Right" else return "Left" end end)(), (function() if vertical then return "Vertical" else return "Horizontal" end end)()))
end


function GDGamepadTester:draw(graphics, control, left, top, scale, alpha, direction)
        scale = scale + 0.0
        if (("Dpad") == control.name_f) and not ((direction == control.frame)) then
            return
        end
        local down = self.state_pGDGamepadTester:buttonHeld(self.player, control.button)
        local x = control.x
        local y = control.y
        local w = GDGamepadTester.CELL
        local h = GDGamepadTester.CELL
        if (("Cursor") == control.frame) then
            local right = (("RightStick") == control.name_f)
            w = GDGamepadTester.MARKER
            h = GDGamepadTester.MARKER
            x = (((x + (java_idiv(((((GDGamepadTester.CELL - w) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2) + self:offset(right, false))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            y = (((y + (java_idiv(((((GDGamepadTester.CELL - h) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2) + self:offset(right, true))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        elseif (("Bar") == control.frame) then
            if not (down) then
                return
            end
            x = (((x + (14)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            y = (((y + (90)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            w = 72
            h = 6
        end
        local screenX = (((left + (((java_round_l((x + 0.0) * scale)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local screenY = (((top + (((java_round_l((y + 0.0) * scale)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local screenW = (((java_round_l((w + 0.0) * scale)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local screenH = (((java_round_l((h + 0.0) * scale)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if down and not ((("Bar") == control.frame)) then
            graphics:setColor((0xfff7bd53 - 0x100000000))
            graphics:fillRect(screenX, screenY, screenW, screenH)
        end
        if rawequal(alpha, 255) and rawequal(screenW, control.image:getSource():getWidth()) and rawequal(screenH, control.image:getSource():getHeight()) then
            graphics:drawImage(control.image:getSource(), screenX, screenY, Graphics.LEFT | Graphics.TOP)
        else
            control.image:draw(graphics, screenX, screenY, 0, screenW, screenH, (((((alpha) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000) | GDGamepadTester.WHITE)
        end
end


function GDGamepadTester:paint(graphics, layer, x, y)
        local alpha = java_int(layer.gdObject.opacity)
        if alpha <= 0 then
            return
        end
        local availableWidth = graphics:getClipWidth()
        local availableHeight = graphics:getClipHeight()
        local scale = (function() if self.sceneWidth_pGDGamepadTester > 0 and self.sceneHeight_pGDGamepadTester > 0 and availableWidth > 0 and availableHeight > 0 then return java_fmin(1.0, java_fmin((availableWidth + 0.0) / (self.sceneWidth_pGDGamepadTester + 0.0), (availableHeight + 0.0) / (self.sceneHeight_pGDGamepadTester + 0.0))) else return 1 end end)()
        local left = (((java_round_l((x + 0.0) * scale)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local top = (((java_round_l((y + 0.0) * scale)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local oldColor = graphics:getColor()
        local oldFont = graphics:getFont()
        local try_ok, try_error, try_value = pcall(function()
            local online = self:connected()
            graphics:setColor((function() if online then return (0xff404040 - 0x100000000) else return (0xff292929 - 0x100000000) end end)())
            graphics:fillRect(left, top, (((java_round_l((self.width_pGDGamepadTester + 0.0) * scale)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_round_l((self.height_pGDGamepadTester + 0.0) * scale)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local direction = self:direction()
            for java_i_N70890, control in require("allbinary_java").each(self.controls_pGDGamepadTester) do
                self:draw(graphics, control, left, top, scale, alpha, direction)
            end
            local center = (((left + (((java_round_l(65.0 * scale)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            graphics:setColor((function() if online then return (0xffe4e4e4 - 0x100000000) else return (0xff989898 - 0x100000000) end end)())
            graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, math.max(12, java_int((46.0 * scale)))))
            graphics:drawString("P" .. require("allbinary_java").to_string(self.player), center, (((top + java_int((53.0 * scale))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), Graphics.HCENTER | Graphics.TOP)
            graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, math.max(9, java_int((16.0 * scale)))))
            graphics:drawString((function() if online then return "Connected" else return "Disconnected" end end)(), center, (((top + java_int((123.0 * scale))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), Graphics.HCENTER | Graphics.TOP)
        end)
        do -- finally
            graphics:setFont(oldFont)
            graphics:setColor(oldColor)
        end
        if not try_ok then error(try_error, 0) end
end

GDGamepadTester.NONE = java_new_array(nil, 0)
GDGamepadTester.CELL = 100
GDGamepadTester.MARKER = 16
GDGamepadTester.TRAVEL = 34
GDGamepadTester.WHITE = 0xffffff

return GDGamepadTester

