--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDGamepadTester = {}
JR.loaded["org.allbinary.game.canvas.GDGamepadTester"] = GDGamepadTester

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Double = JR.java_lazy("java.lang.Double")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local ArrayList = java_lazy("java.util.ArrayList")
local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local Control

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

local function java_idiv(a, b)
    local q = a / b
    if q < 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_int(value)
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value < 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

local luau_idiv, luau_ldiv, luau_irem, luau_imul = JR.idiv, JR.ldiv, JR.irem, JR.imul

-- Passive GamepadTester row. Only the local input adapter updates controller state. 
-- class table GDGamepadTester is declared before the requires
GDGamepadTester.__index = GDGamepadTester
GDGamepadTester.className = "GDGamepadTester"
GDGamepadTester.javaClassName = "org.allbinary.game.canvas.GDGamepadTester"
Control = {}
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
            self.x = JR.d2i(tonumber(spec[4]))
            self.y = JR.d2i(tonumber(spec[5]))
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
        for java_i_N67159, spec in JR.each(specs) do
            if (spec.n or #spec) == 5 and not (spec[3]:isEmpty()) then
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
        return not (self.state_pGDGamepadTester:gamepadType(self.player):isEmpty())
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
        return math.floor((GDGamepadTester.TRAVEL + 0.0) * self.state_pGDGamepadTester:axisValue(self.player, (function() if right then return "Right" else return "Left" end end)(), (function() if vertical then return "Vertical" else return "Horizontal" end end)()) + 0.5)
end


function GDGamepadTester:draw(graphics, control, left, top, scale, alpha, direction)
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
            x = (((x + (luau_idiv(((((GDGamepadTester.CELL - w) + 2147483648) % 4294967296 - 2147483648)), 2) + self:offset(right, false))) + 2147483648) % 4294967296 - 2147483648)
            y = (((y + (luau_idiv(((((GDGamepadTester.CELL - h) + 2147483648) % 4294967296 - 2147483648)), 2) + self:offset(right, true))) + 2147483648) % 4294967296 - 2147483648)
        elseif (("Bar") == control.frame) then
            if not (down) then
                return
            end
            x = (((x + (14)) + 2147483648) % 4294967296 - 2147483648)
            y = (((y + (90)) + 2147483648) % 4294967296 - 2147483648)
            w = 72
            h = 6
        end
        local screenX = (((left + JR.toint(math.floor((x + 0.0) * scale + 0.5))) + 2147483648) % 4294967296 - 2147483648)
        local screenY = (((top + JR.toint(math.floor((y + 0.0) * scale + 0.5))) + 2147483648) % 4294967296 - 2147483648)
        local screenW = JR.toint(math.floor((w + 0.0) * scale + 0.5))
        local screenH = JR.toint(math.floor((h + 0.0) * scale + 0.5))
        if down and not ((("Bar") == control.frame)) then
            graphics:setColor((0xfff7bd53 - 0x100000000))
            graphics:fillRect(screenX, screenY, screenW, screenH)
        end
        if alpha == 255 and screenW == control.image:getSource():getWidth() and screenH == control.image:getSource():getHeight() then
            graphics:drawImage(control.image:getSource(), screenX, screenY, JR.bor(Graphics.LEFT, Graphics.TOP))
        else
            control.image:draw(graphics, screenX, screenY, 0, screenW, screenH, JR.bor(JR.lshift(alpha, 24), GDGamepadTester.WHITE))
        end
end


function GDGamepadTester:paint(graphics, layer, x, y)
        local alpha = JR.d2i(layer.gdObject.opacity)
        if alpha <= 0 then
            return
        end
        local availableWidth = graphics:getClipWidth()
        local availableHeight = graphics:getClipHeight()
        local scale = (function() if self.sceneWidth_pGDGamepadTester > 0 and self.sceneHeight_pGDGamepadTester > 0 and availableWidth > 0 and availableHeight > 0 then return math.min(1.0, math.min((availableWidth + 0.0) / (self.sceneWidth_pGDGamepadTester + 0.0), (availableHeight + 0.0) / (self.sceneHeight_pGDGamepadTester + 0.0))) else return 1 end end)()
        local left = JR.toint(math.floor((x + 0.0) * scale + 0.5))
        local top = JR.toint(math.floor((y + 0.0) * scale + 0.5))
        local oldColor = graphics:getColor()
        local oldFont = graphics:getFont()
        local try_ok, try_error, try_value = pcall(function()
            local online = self:connected()
            graphics:setColor((function() if online then return (0xff404040 - 0x100000000) else return (0xff292929 - 0x100000000) end end)())
            graphics:fillRect(left, top, JR.toint(math.floor((self.width_pGDGamepadTester + 0.0) * scale + 0.5)), JR.toint(math.floor((self.height_pGDGamepadTester + 0.0) * scale + 0.5)))
            local direction = self:direction()
            for java_i_N70890, control in JR.each(self.controls_pGDGamepadTester) do
                self:draw(graphics, control, left, top, scale, alpha, direction)
            end
            local center = (((left + JR.toint(math.floor(65.0 * scale + 0.5))) + 2147483648) % 4294967296 - 2147483648)
            graphics:setColor((function() if online then return (0xffe4e4e4 - 0x100000000) else return (0xff989898 - 0x100000000) end end)())
            graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, math.max(12, JR.d2i((46.0 * scale)))))
            graphics:drawString("P" .. tostring(self.player + 0), center, (((top + JR.d2i((53.0 * scale))) + 2147483648) % 4294967296 - 2147483648), JR.bor(Graphics.HCENTER, Graphics.TOP))
            graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, math.max(9, JR.d2i((16.0 * scale)))))
            graphics:drawString((function() if online then return "Connected" else return "Disconnected" end end)(), center, (((top + JR.d2i((123.0 * scale))) + 2147483648) % 4294967296 - 2147483648), JR.bor(Graphics.HCENTER, Graphics.TOP))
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

