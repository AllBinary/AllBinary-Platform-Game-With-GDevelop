-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDViewControl = {}
package.loaded["org.allbinary.game.layer.GDViewControl"] = GDViewControl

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
        maximum = maximum + 0.0
        value = value + 0.0
        if width < 1 or height < 1 or width > 4096 or height > 4096 or (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) > 4194304 then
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
        minimum = minimum + 0.0
        maximum = maximum + 0.0
        interval = interval + 0.0
        initial = initial + 0.0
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
        next = next + 0.0
        self.value_f_pGDViewControl = java_fmin(self.high_pGDViewControl, java_fmax(self.low_pGDViewControl, next))
end


function GDViewControl:setMaximum(maximum)
        maximum = maximum + 0.0
        self.high_pGDViewControl = java_fmax(self.low_pGDViewControl, maximum)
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
        return not (self.border_pGDViewControl) and x >= java_idiv((((-(self.size_f_pGDViewControl)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 2) and x <= (((self.width_pGDViewControl + java_idiv(self.size_f_pGDViewControl, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and (((math.abs(y)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) <= self.size_f_pGDViewControl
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
            local ticks = java_round_l(offset / self.spacing_pGDViewControl)
            local inverse = 1.0 / self.spacing_pGDViewControl
            self:setValue(self.low_pGDViewControl + ((function() if rawequal(inverse, require("java.lang.Math").rint(inverse)) then return (ticks + 0.0) / inverse else return (ticks + 0.0) * self.spacing_pGDViewControl end end)()))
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
        local filled = (function() if self.high_pGDViewControl > self.low_pGDViewControl then return (((java_round_l((self.width_pGDViewControl + 0.0) * (self.value_f_pGDViewControl - self.low_pGDViewControl) / (self.high_pGDViewControl - self.low_pGDViewControl))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return 0 end end)()
        local length = (((self.width_pGDViewControl * self.trackHeight_pGDViewControl) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if not rawequal(length, (self.pixels_pGDViewControl.n or #self.pixels_pGDViewControl)) or not rawequal(filled, self.filledWidth_pGDViewControl) or not rawequal(self.lineColor_pGDViewControl, self.color_pGDViewControl) then
            if not rawequal((self.pixels_pGDViewControl.n or #self.pixels_pGDViewControl), length) then
                self.pixels_pGDViewControl = java_typed_array("I", java_new_array(0, length))
            end
            self.lineColor_pGDViewControl = self.color_pGDViewControl
            self.filledWidth_pGDViewControl = filled
            local paint = (0xff000000 - 0x100000000) | self.color_pGDViewControl
            for column = 0, self.width_pGDViewControl - 1 do
                self.pixels_pGDViewControl[column + 1] = (function() if column < filled then return paint else return 0x609ba9b8 end end)()
            end
            do
                local offset = self.width_pGDViewControl
                while offset < length do
                table.move(self.pixels_pGDViewControl, (0) + 1, (0) + (self.width_pGDViewControl), (offset) + 1, self.pixels_pGDViewControl)
                offset = (((offset + (self.width_pGDViewControl)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
            end
        end
        graphics:drawRGB(self.pixels_pGDViewControl, 0, self.width_pGDViewControl, x, (function() if self.topAligned_pGDViewControl then return y else return (((y - java_idiv(self.trackHeight_pGDViewControl, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)(), self.width_pGDViewControl, self.trackHeight_pGDViewControl, true)
end


function GDViewControl:edge(graphics, x, y, width, height)
        local left = math.max(x, graphics:getClipX())
        local top = math.max(y, graphics:getClipY())
        local right = math.min((((x + width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((graphics:getClipX() + graphics:getClipWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        local bottom = math.min((((y + height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((graphics:getClipY() + graphics:getClipHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        if left >= right or top >= bottom then
            return
        end
        local length = ((((right - left) * (bottom - top)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if length > (self.pixels_pGDViewControl.n or #self.pixels_pGDViewControl) or not rawequal(self.lineColor_pGDViewControl, self.color_pGDViewControl) then
            self.pixels_pGDViewControl = java_typed_array("I", java_new_array(0, length))
            self.lineColor_pGDViewControl = self.color_pGDViewControl
            Arrays.fill(self.pixels_pGDViewControl, (0xff000000 - 0x100000000) | self.color_pGDViewControl)
        end
        graphics:drawRGB(self.pixels_pGDViewControl, 0, (((right - left) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), left, top, (((right - left) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((bottom - top) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), true)
end


function GDViewControl:paint(graphics, x, y)
        if self.border_pGDViewControl then
            if self.drawBorder_pGDViewControl then
                local width = (((self.right_pGDViewControl - self.left_pGDViewControl) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local height = (((self.bottom_pGDViewControl - self.top_pGDViewControl) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                self:edge(graphics, (((x + self.left_pGDViewControl) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.top_pGDViewControl) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), width, self.thickness)
                self:edge(graphics, (((x + self.left_pGDViewControl) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.bottom_pGDViewControl - self.thickness) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), width, self.thickness)
                self:edge(graphics, (((x + self.left_pGDViewControl) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.top_pGDViewControl) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.thickness, height)
                self:edge(graphics, (((x + self.right_pGDViewControl - self.thickness) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.top_pGDViewControl) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.thickness, height)
            end
            return
        end
        if self.readOnly_pGDViewControl and not (self.checkbox_f_pGDViewControl) and (self.topAligned_pGDViewControl or self.trackHeight_pGDViewControl >= self.size_f_pGDViewControl) then
            self:paintMeter(graphics, x, y)
            return
        end
        local radius = java_idiv(self.size_f_pGDViewControl, 2)
        local width = (function() if self.checkbox_f_pGDViewControl then return self.size_f_pGDViewControl else return (((self.width_pGDViewControl + self.size_f_pGDViewControl) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
        if width <= 0 or self.size_f_pGDViewControl <= 0 then
            return
        end
        if not rawequal((self.pixels_pGDViewControl.n or #self.pixels_pGDViewControl), (((width * self.size_f_pGDViewControl) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) then
            self.pixels_pGDViewControl = java_typed_array("I", java_new_array(0, (((width * self.size_f_pGDViewControl) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        end
        local thumb = (((radius + ((function() if self.high_pGDViewControl > self.low_pGDViewControl then return (((java_round_l((self.width_pGDViewControl + 0.0) * (self.value_f_pGDViewControl - self.low_pGDViewControl) / (self.high_pGDViewControl - self.low_pGDViewControl))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return 0 end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local ink = (0xff000000 - 0x100000000) | self.color_pGDViewControl
        for row = 0, self.size_f_pGDViewControl - 1 do
            for column = 0, width - 1 do
                local pixel = 0
                if self.checkbox_f_pGDViewControl then
                    local edge = row < 2 or column < 2 or row >= (((self.size_f_pGDViewControl - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) or column >= (((self.size_f_pGDViewControl - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    local tick = (((math.abs((((row + (((math.abs((((column - java_idiv(self.size_f_pGDViewControl, 3)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - java_idiv((((self.size_f_pGDViewControl * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 3)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) <= 1 and column >= java_idiv(self.size_f_pGDViewControl, 6) and column < java_idiv((((self.size_f_pGDViewControl * 5) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 6)
                    pixel = (function() if edge or (self.checked_f_pGDViewControl and not (tick)) then return ink else return (0xffffffff - 0x100000000) end end)()
                else
                    local dx = (((column - thumb) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    local dy = (((row - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    if (((dx * dx + dy * dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) <= (((radius * radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
                        pixel = ink
                    elseif column >= radius and column < (((width - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and row >= (((radius - java_idiv(self.trackHeight_pGDViewControl, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and row < (((radius - java_idiv(self.trackHeight_pGDViewControl, 2) + self.trackHeight_pGDViewControl) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
                        pixel = (function() if column < thumb then return ink else return (0xff9ba9b8 - 0x100000000) end end)()
                    end
                end
                self.pixels_pGDViewControl[row * width + column + 1] = pixel
            end
        end
        graphics:drawRGB(self.pixels_pGDViewControl, 0, width, (function() if self.checkbox_f_pGDViewControl then return x else return (((x - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)(), (function() if self.checkbox_f_pGDViewControl then return y else return (((y - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)(), width, self.size_f_pGDViewControl, true)
end

GDViewControl.EMPTY = GDViewControl.new()

return GDViewControl

