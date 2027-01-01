--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDViewControl = {}
JR.loaded["org.allbinary.game.layer.GDViewControl"] = GDViewControl

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local System = JR.java_lazy("java.lang.System")
local IllegalArgumentException = JR.java_lazy("java.lang.IllegalArgumentException")
local Arrays = java_lazy("java.util.Arrays")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDRichText = java_lazy("org.allbinary.game.layer.GDRichText")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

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

-- Screen controls and outline for a primitive drawing object. 
-- class table GDViewControl is declared before the requires
GDViewControl.__index = GDViewControl
GDViewControl.className = "GDViewControl"
GDViewControl.javaClassName = "org.allbinary.game.layer.GDViewControl"

function GDViewControl:_init_fields()
    if self.width_pGDViewControl == nil then self.width_pGDViewControl = 0 end
    if self.size_f_pGDViewControl == nil then self.size_f_pGDViewControl = 0 end
    if self.color_pGDViewControl == nil then self.color_pGDViewControl = 0 end
    if self.trackHeight_pGDViewControl == nil then self.trackHeight_pGDViewControl = 0 end
    if self.low_pGDViewControl == nil then self.low_pGDViewControl = 0.0 end
    if self.high_pGDViewControl == nil then self.high_pGDViewControl = 0.0 end
    if self.spacing_pGDViewControl == nil then self.spacing_pGDViewControl = 0.0 end
    if self.value_f_pGDViewControl == nil then self.value_f_pGDViewControl = 0.0 end
    if self.checkbox_f_pGDViewControl == nil then self.checkbox_f_pGDViewControl = false end
    if self.checked_f_pGDViewControl == nil then self.checked_f_pGDViewControl = false end
    if self.readOnly_pGDViewControl == nil then self.readOnly_pGDViewControl = false end
    if self.topAligned_pGDViewControl == nil then self.topAligned_pGDViewControl = false end
    if self.border_pGDViewControl == nil then self.border_pGDViewControl = false end
    if self.left_pGDViewControl == nil then self.left_pGDViewControl = 0 end
    if self.top_pGDViewControl == nil then self.top_pGDViewControl = 0 end
    if self.right_pGDViewControl == nil then self.right_pGDViewControl = 0 end
    if self.bottom_pGDViewControl == nil then self.bottom_pGDViewControl = 0 end
    if self.outline == nil then self.outline = 0 end
    self.thickness = 1
    if self.drawBorder_pGDViewControl == nil then self.drawBorder_pGDViewControl = false end
    self.pixels_pGDViewControl = java_typed_array("I", java_new_array(0, 0))
    if self.lineColor_pGDViewControl == nil then self.lineColor_pGDViewControl = 0 end
    self.filledWidth_pGDViewControl = -(1)
end

function GDViewControl._jinit(self)
    GDViewControl._init_fields(self)
    return self
end

function GDViewControl.new()
    return GDViewControl._jinit(setmetatable({}, GDViewControl))
end


function GDViewControl:meter(width, height, maximum, value)
        if width < 1 or height < 1 or width > 4096 or height > 4096 or luau_imul(width, height) > 4194304 then
            error(require("java.lang.IllegalArgumentException").new("Invalid continuous bar dimensions"), 0)
        end
        self:slider(width, height, 1, 0x1877d3, 0, maximum, 0, value)
        self.readOnly_pGDViewControl = true
        self.topAligned_pGDViewControl = true
end


function GDViewControl:maximum()
        return self.high_pGDViewControl
end


function GDViewControl:isMeter()
        return self.topAligned_pGDViewControl
end


function GDViewControl:parseColor(tint)
        return GDRichText.rgb(tint:replace(" ", ""))
end


function GDViewControl:slider(length, height, thumb, tint, minimum, maximum, interval, initial)
        self.width_pGDViewControl = math.max(1, length)
        self.trackHeight_pGDViewControl = math.max(1, height)
        self.size_f_pGDViewControl = math.max(1, thumb)
        self.color_pGDViewControl = tint
        self.low_pGDViewControl = minimum
        self.high_pGDViewControl = maximum
        self.spacing_pGDViewControl = interval
        self:setValue(initial)
end


function GDViewControl:checkbox(side, tint, initial)
        self.checkbox_f_pGDViewControl = true
        self.color_pGDViewControl = tint
        self.size_f_pGDViewControl = side
        self.checked_f_pGDViewControl = initial
end


function GDViewControl:setChecked(value)
        self.checked_f_pGDViewControl = value
end


function GDViewControl:setReadOnly(readOnly)
        self.readOnly_pGDViewControl = readOnly
end


function GDViewControl:checked()
        return self.checked_f_pGDViewControl
end


function GDViewControl:setValue(next)
        self.value_f_pGDViewControl = math.min(self.high_pGDViewControl, math.max(self.low_pGDViewControl, next))
end


function GDViewControl:setMaximum(maximum)
        self.high_pGDViewControl = math.max(self.low_pGDViewControl, maximum)
        self:setValue(self.value_f_pGDViewControl)
end


function GDViewControl:value()
        return self.value_f_pGDViewControl
end


function GDViewControl:contains(x, y)
        if self.readOnly_pGDViewControl then
            return false
        end
        if self.checkbox_f_pGDViewControl then
            return x >= 0 and y >= 0 and x < self.size_f_pGDViewControl and y < self.size_f_pGDViewControl
        end
        return not (self.border_pGDViewControl) and x >= luau_idiv((((-(self.size_f_pGDViewControl)) + 2147483648) % 4294967296 - 2147483648), 2) and x <= (((self.width_pGDViewControl + luau_idiv(self.size_f_pGDViewControl, 2)) + 2147483648) % 4294967296 - 2147483648) and ((math.abs(y) + 2147483648) % 4294967296 - 2147483648) <= self.size_f_pGDViewControl
end


function GDViewControl:input(x, press)
        if self.readOnly_pGDViewControl then
            return
        end
        if self.checkbox_f_pGDViewControl then
            if press then
                self.checked_f_pGDViewControl = not (self.checked_f_pGDViewControl)
            end
            return
        end
        local offset = (x + 0.0) * (self.high_pGDViewControl - self.low_pGDViewControl) / (self.width_pGDViewControl + 0.0)
        if self.spacing_pGDViewControl > 0.0 then
            local ticks = math.floor(offset / self.spacing_pGDViewControl + 0.5)
            local inverse = 1.0 / self.spacing_pGDViewControl
            self:setValue(self.low_pGDViewControl + ((function() if inverse == require("java.lang.Math").rint(inverse) then return (ticks + 0.0) / inverse else return (ticks + 0.0) * self.spacing_pGDViewControl end end)()))
        else
            self:setValue(self.low_pGDViewControl + offset)
        end
end


function GDViewControl:rectangle(x1, y1, x2, y2, tint)
        self.border_pGDViewControl = true
        self.drawBorder_pGDViewControl = true
        self.left_pGDViewControl = x1
        self.top_pGDViewControl = y1
        self.right_pGDViewControl = x2
        self.bottom_pGDViewControl = y2
        self.color_pGDViewControl = tint
end


function GDViewControl:beginFrame()
        self.drawBorder_pGDViewControl = false
end


function GDViewControl:paintMeter(graphics, x, y)
        local filled = (function() if self.high_pGDViewControl > self.low_pGDViewControl then return JR.toint(math.floor((self.width_pGDViewControl + 0.0) * (self.value_f_pGDViewControl - self.low_pGDViewControl) / (self.high_pGDViewControl - self.low_pGDViewControl) + 0.5)) else return 0 end end)()
        local length = luau_imul(self.width_pGDViewControl, self.trackHeight_pGDViewControl)
        if length ~= (self.pixels_pGDViewControl.n or #self.pixels_pGDViewControl) or filled ~= self.filledWidth_pGDViewControl or self.lineColor_pGDViewControl ~= self.color_pGDViewControl then
            if (self.pixels_pGDViewControl.n or #self.pixels_pGDViewControl) ~= length then
                self.pixels_pGDViewControl = java_typed_array("I", java_new_array(0, length))
            end
            self.lineColor_pGDViewControl = self.color_pGDViewControl
            self.filledWidth_pGDViewControl = filled
            local paint = JR.bor((0xff000000 - 0x100000000), self.color_pGDViewControl)
            for column = 0, self.width_pGDViewControl - 1 do
                self.pixels_pGDViewControl[column + 1] = (function() if column < filled then return paint else return 0x609ba9b8 end end)()
            end
            do
                local offset = self.width_pGDViewControl
                while offset < length do
                table.move(self.pixels_pGDViewControl, (0) + 1, (0) + (self.width_pGDViewControl), (offset) + 1, self.pixels_pGDViewControl)
                offset = (((offset + (self.width_pGDViewControl)) + 2147483648) % 4294967296 - 2147483648)
                end
            end
        end
        graphics:drawRGB(self.pixels_pGDViewControl, 0, self.width_pGDViewControl, x, (function() if self.topAligned_pGDViewControl then return y else return (((y - luau_idiv(self.trackHeight_pGDViewControl, 2)) + 2147483648) % 4294967296 - 2147483648) end end)(), self.width_pGDViewControl, self.trackHeight_pGDViewControl, true)
end


function GDViewControl:edge(graphics, x, y, width, height)
        local left = math.max(x, graphics:getClipX())
        local top = math.max(y, graphics:getClipY())
        local right = math.min((((x + width) + 2147483648) % 4294967296 - 2147483648), (((graphics:getClipX() + graphics:getClipWidth()) + 2147483648) % 4294967296 - 2147483648))
        local bottom = math.min((((y + height) + 2147483648) % 4294967296 - 2147483648), (((graphics:getClipY() + graphics:getClipHeight()) + 2147483648) % 4294967296 - 2147483648))
        if left >= right or top >= bottom then
            return
        end
        local length = luau_imul((right - left), (bottom - top))
        if length > (self.pixels_pGDViewControl.n or #self.pixels_pGDViewControl) or self.lineColor_pGDViewControl ~= self.color_pGDViewControl then
            self.pixels_pGDViewControl = java_typed_array("I", java_new_array(0, length))
            self.lineColor_pGDViewControl = self.color_pGDViewControl
            Arrays.fill(self.pixels_pGDViewControl, JR.bor((0xff000000 - 0x100000000), self.color_pGDViewControl))
        end
        graphics:drawRGB(self.pixels_pGDViewControl, 0, (((right - left) + 2147483648) % 4294967296 - 2147483648), left, top, (((right - left) + 2147483648) % 4294967296 - 2147483648), (((bottom - top) + 2147483648) % 4294967296 - 2147483648), true)
end


function GDViewControl:paint(graphics, x, y)
        if self.border_pGDViewControl then
            if self.drawBorder_pGDViewControl then
                local width = (((self.right_pGDViewControl - self.left_pGDViewControl) + 2147483648) % 4294967296 - 2147483648)
                local height = (((self.bottom_pGDViewControl - self.top_pGDViewControl) + 2147483648) % 4294967296 - 2147483648)
                self:edge(graphics, (((x + self.left_pGDViewControl) + 2147483648) % 4294967296 - 2147483648), (((y + self.top_pGDViewControl) + 2147483648) % 4294967296 - 2147483648), width, self.thickness)
                self:edge(graphics, (((x + self.left_pGDViewControl) + 2147483648) % 4294967296 - 2147483648), (((y + self.bottom_pGDViewControl - self.thickness) + 2147483648) % 4294967296 - 2147483648), width, self.thickness)
                self:edge(graphics, (((x + self.left_pGDViewControl) + 2147483648) % 4294967296 - 2147483648), (((y + self.top_pGDViewControl) + 2147483648) % 4294967296 - 2147483648), self.thickness, height)
                self:edge(graphics, (((x + self.right_pGDViewControl - self.thickness) + 2147483648) % 4294967296 - 2147483648), (((y + self.top_pGDViewControl) + 2147483648) % 4294967296 - 2147483648), self.thickness, height)
            end
            return
        end
        if self.readOnly_pGDViewControl and not (self.checkbox_f_pGDViewControl) and (self.topAligned_pGDViewControl or self.trackHeight_pGDViewControl >= self.size_f_pGDViewControl) then
            self:paintMeter(graphics, x, y)
            return
        end
        local radius = luau_idiv(self.size_f_pGDViewControl, 2)
        local width = (function() if self.checkbox_f_pGDViewControl then return self.size_f_pGDViewControl else return (((self.width_pGDViewControl + self.size_f_pGDViewControl) + 2147483648) % 4294967296 - 2147483648) end end)()
        if width <= 0 or self.size_f_pGDViewControl <= 0 then
            return
        end
        if (self.pixels_pGDViewControl.n or #self.pixels_pGDViewControl) ~= luau_imul(width, self.size_f_pGDViewControl) then
            self.pixels_pGDViewControl = java_typed_array("I", java_new_array(0, luau_imul(width, self.size_f_pGDViewControl)))
        end
        local thumb = (((radius + ((function() if self.high_pGDViewControl > self.low_pGDViewControl then return JR.toint(math.floor((self.width_pGDViewControl + 0.0) * (self.value_f_pGDViewControl - self.low_pGDViewControl) / (self.high_pGDViewControl - self.low_pGDViewControl) + 0.5)) else return 0 end end)())) + 2147483648) % 4294967296 - 2147483648)
        local ink = JR.bor((0xff000000 - 0x100000000), self.color_pGDViewControl)
        do
            local row = 0
            while row < self.size_f_pGDViewControl do
            for column = 0, width - 1 do
                local pixel = 0
                if self.checkbox_f_pGDViewControl then
                    local edge = row < 2 or column < 2 or row >= (((self.size_f_pGDViewControl - 2) + 2147483648) % 4294967296 - 2147483648) or column >= (((self.size_f_pGDViewControl - 2) + 2147483648) % 4294967296 - 2147483648)
                    local tick = math.abs(JR.add(row, ((math.abs((((column - luau_idiv(self.size_f_pGDViewControl, 3)) + 2147483648) % 4294967296 - 2147483648)) + 2147483648) % 4294967296 - 2147483648)) - luau_idiv((((self.size_f_pGDViewControl * 2) + 2147483648) % 4294967296 - 2147483648), 3)) <= 1 and column >= luau_idiv(self.size_f_pGDViewControl, 6) and column < luau_idiv((((self.size_f_pGDViewControl * 5) + 2147483648) % 4294967296 - 2147483648), 6)
                    pixel = (function() if edge or (self.checked_f_pGDViewControl and not (tick)) then return ink else return (0xffffffff - 0x100000000) end end)()
                else
                    local dx = (((column - thumb) + 2147483648) % 4294967296 - 2147483648)
                    local dy = (((row - radius) + 2147483648) % 4294967296 - 2147483648)
                    if (((luau_imul(dx, dx) + luau_imul(dy, dy)) + 2147483648) % 4294967296 - 2147483648) <= luau_imul(radius, radius) then
                        pixel = ink
                    elseif column >= radius and column < (((width - radius) + 2147483648) % 4294967296 - 2147483648) and row >= (((radius - luau_idiv(self.trackHeight_pGDViewControl, 2)) + 2147483648) % 4294967296 - 2147483648) and row < (((radius - luau_idiv(self.trackHeight_pGDViewControl, 2) + self.trackHeight_pGDViewControl) + 2147483648) % 4294967296 - 2147483648) then
                        pixel = (function() if column < thumb then return ink else return (0xff9ba9b8 - 0x100000000) end end)()
                    end
                end
                self.pixels_pGDViewControl[luau_imul(row, width) + column + 1] = pixel
            end
            row = row + (1)
            end
        end
        graphics:drawRGB(self.pixels_pGDViewControl, 0, width, (function() if self.checkbox_f_pGDViewControl then return x else return (((x - radius) + 2147483648) % 4294967296 - 2147483648) end end)(), (function() if self.checkbox_f_pGDViewControl then return y else return (((y - radius) + 2147483648) % 4294967296 - 2147483648) end end)(), width, self.size_f_pGDViewControl, true)
end

GDViewControl.EMPTY = GDViewControl.new()

return GDViewControl

