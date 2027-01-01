-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDRectanglePath = {}
package.loaded["org.allbinary.game.layer.GDRectanglePath"] = GDRectanglePath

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

local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")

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

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth > 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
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

-- Clockwise phase follows the four edge durations, with a movable origin. 
-- class table GDRectanglePath is declared before the requires
GDRectanglePath.__index = GDRectanglePath
GDRectanglePath.className = "GDRectanglePath"
GDRectanglePath.javaClassName = "org.allbinary.game.layer.GDRectanglePath"

function GDRectanglePath:_init_fields()
    if self.left_pGDRectanglePath == nil then self.left_pGDRectanglePath = 0.0 end
    if self.right_pGDRectanglePath == nil then self.right_pGDRectanglePath = 0.0 end
    if self.top_pGDRectanglePath == nil then self.top_pGDRectanglePath = 0.0 end
    if self.bottom_pGDRectanglePath == nil then self.bottom_pGDRectanglePath = 0.0 end
    if self.horizontal_pGDRectanglePath == nil then self.horizontal_pGDRectanglePath = 0.0 end
    if self.vertical_pGDRectanglePath == nil then self.vertical_pGDRectanglePath = 0.0 end
    if self.progress_pGDRectanglePath == nil then self.progress_pGDRectanglePath = 0.0 end
    self.easing_pGDRectanglePath = ""
    if self.previousX_pGDRectanglePath == nil then self.previousX_pGDRectanglePath = 0 end
    if self.previousY_pGDRectanglePath == nil then self.previousY_pGDRectanglePath = 0 end
    if self.clockwise_pGDRectanglePath == nil then self.clockwise_pGDRectanglePath = false end
end

function GDRectanglePath._jinit(self, ...)
    local count = select("#", ...)
    if count == 0 then return GDRectanglePath._new0(self, ...)
    elseif count == 8 then return GDRectanglePath._new8(self, ...)
    end
    error("No constructor of GDRectanglePath takes " .. count .. " arguments")
end

function GDRectanglePath.new(...)
    local self = setmetatable({}, GDRectanglePath)
    GDRectanglePath._jinit(self, ...)
    return self
end


function GDRectanglePath._new0(self)
    GDRectanglePath._init_fields(self)
    return self
end


function GDRectanglePath._new8(self, layer, width, height, horizontal, vertical, clockwise, corner, easing)
    GDRectanglePath._init_fields(self)
        width = width + 0.0
        height = height + 0.0
        horizontal = horizontal + 0.0
        vertical = vertical + 0.0
        self.previousX_pGDRectanglePath = layer:getXP()
        self.previousY_pGDRectanglePath = layer:getYP()
        self.left_pGDRectanglePath = (self.previousX_pGDRectanglePath + 0.0) - ((function() if (string.find(corner, "right", 1, true) ~= nil) then return width else return 0 end end)())
        self.top_pGDRectanglePath = (self.previousY_pGDRectanglePath + 0.0) - ((function() if (string.sub(corner, 1, #"Bottom") == "Bottom") then return height else return 0 end end)())
        self.right_pGDRectanglePath = self.left_pGDRectanglePath + width
        self.bottom_pGDRectanglePath = self.top_pGDRectanglePath + height
        self.horizontal_pGDRectanglePath = java_fmax(0.001, horizontal)
        self.vertical_pGDRectanglePath = java_fmax(0.001, vertical)
        self.clockwise_pGDRectanglePath = clockwise
        self.easing_pGDRectanglePath = easing
        self:corner(corner)
    return self
end


function GDRectanglePath:duration()
        return 2.0 * (self.horizontal_pGDRectanglePath + self.vertical_pGDRectanglePath)
end


function GDRectanglePath:nearestCorner(x, y)
        x = x + 0.0
        y = y + 0.0
        local rightSide = math.abs(self.right_pGDRectanglePath - x) < math.abs(self.left_pGDRectanglePath - x)
        local bottomSide = math.abs(self.bottom_pGDRectanglePath - y) < math.abs(self.top_pGDRectanglePath - y)
        if bottomSide then
            self:corner((function() if rightSide then return "Bottom-right corner" else return "Bottom-left corner" end end)())
        else
            self:corner((function() if rightSide then return "Top-right corner" else return "Top-left corner" end end)())
        end
end


function GDRectanglePath:corner(corner)
        do
            local switch_value = corner
            if switch_value == "Top-right corner" then
                self.progress_pGDRectanglePath = self.horizontal_pGDRectanglePath / self:duration()
                
            elseif switch_value == "Bottom-right corner" then
                self.progress_pGDRectanglePath = 0.5
                
            elseif switch_value == "Bottom-left corner" then
                self.progress_pGDRectanglePath = 0.5 + self.horizontal_pGDRectanglePath / self:duration()
                
            else
                self.progress_pGDRectanglePath = 0.0
            end
            ::switch_N67131::
        end
end


function GDRectanglePath:edge()
        local t = self.progress_pGDRectanglePath * self:duration()
        if t < self.horizontal_pGDRectanglePath then
            return 0
        end
        if t < self.horizontal_pGDRectanglePath + self.vertical_pGDRectanglePath then
            return 1
        end
        if t < 2.0 * self.horizontal_pGDRectanglePath + self.vertical_pGDRectanglePath then
            return 2
        end
        return 3
end


function GDRectanglePath:matches(condition)
        local edge = self:edge()
        local moving = java_fmod(((((edge + ((function() if self.clockwise_pGDRectanglePath then return 0 else return 2 end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 4)
        do
            local switch_value = condition
            if switch_value == "IsMovingClockwise" then
                return self.clockwise_pGDRectanglePath
            elseif switch_value == "IsMovingRight" then
                return rawequal(moving, 0)
            elseif switch_value == "IsMovingDown" then
                return rawequal(moving, 1)
            elseif switch_value == "IsMovingLeft" then
                return rawequal(moving, 2)
            elseif switch_value == "IsMovingUp" then
                return rawequal(moving, 3)
            elseif switch_value == "IsOnTop" then
                return rawequal(edge, 0)
            elseif switch_value == "IsOnRight" then
                return rawequal(edge, 1)
            elseif switch_value == "IsOnBottom" then
                return rawequal(edge, 2)
            elseif switch_value == "IsOnLeft" then
                return rawequal(edge, 3)
            else
                error(require("java.lang.IllegalArgumentException").new(condition), 0)
            end
            ::switch_N67800::
        end
end


function GDRectanglePath:value(property)
        do
            local switch_value = property
            if switch_value == "HorizontalEdgeDuration" then
                return self.horizontal_pGDRectanglePath
            elseif switch_value == "VerticalEdgeDuration" then
                return self.vertical_pGDRectanglePath
            elseif switch_value == "Left" then
                return self.left_pGDRectanglePath
            elseif switch_value == "Right" then
                return self.right_pGDRectanglePath
            elseif switch_value == "Top" then
                return self.top_pGDRectanglePath
            elseif switch_value == "Bottom" then
                return self.bottom_pGDRectanglePath
            elseif switch_value == "Width" then
                return self.right_pGDRectanglePath - self.left_pGDRectanglePath
            elseif switch_value == "Height" then
                return self.bottom_pGDRectanglePath - self.top_pGDRectanglePath
            elseif switch_value == "LoopDuration" then
                return self:duration()
            elseif switch_value == "CurrentTime" then
                return self.progress_pGDRectanglePath * self:duration()
            else
                error(require("java.lang.IllegalArgumentException").new(property), 0)
            end
            ::switch_N68231::
        end
end


function GDRectanglePath:toggle()
        self.clockwise_pGDRectanglePath = not (self.clockwise_pGDRectanglePath)
end


function GDRectanglePath:set(property, value)
        value = value + 0.0
        do
            local switch_value = property
            if switch_value == "SetLeft" then
                self.left_pGDRectanglePath = value
                
            elseif switch_value == "SetRight" then
                self.right_pGDRectanglePath = value
                
            elseif switch_value == "SetTop" then
                self.top_pGDRectanglePath = value
                
            elseif switch_value == "SetBottom" then
                self.bottom_pGDRectanglePath = value
                
            elseif switch_value == "SetHorizontalEdgeDuration" then
                self.horizontal_pGDRectanglePath = java_fmax(0.001, value)
                
            elseif switch_value == "SetVerticalEdgeDuration" then
                self.vertical_pGDRectanglePath = java_fmax(0.001, value)
                
            else
                error(require("java.lang.IllegalArgumentException").new(property), 0)
            end
            ::switch_N68754::
        end
end


function GDRectanglePath:ease(t)
        t = t + 0.0
        if (("easeInOutSine") == self.easing_pGDRectanglePath) then
            return (1.0 - math.cos(require("java.lang.Math").PI * t)) * 0.5
        end
        if (("easeInOutBack") == self.easing_pGDRectanglePath) then
            local s = 1.70158 * 1.525
            local x = (function() if t < 0.5 then return 2.0 * t else return 2.0 * t - 2.0 end end)()
            return (function() if t < 0.5 then return x * x * ((s + 1.0) * x - s) / 2.0 else return (x * x * ((s + 1.0) * x + s) + 2.0) / 2.0 end end)()
        end
        if (("easeInOutQuad") == self.easing_pGDRectanglePath) then
            return (function() if t < 0.5 then return 2.0 * t * t else return 1.0 - 2.0 * (1.0 - t) * (1.0 - t) end end)()
        end
        return t
end


-- throws Exception
function GDRectanglePath:step(layer, millis)
        if rawequal(self, GDRectanglePath.EMPTY) then
            return
        end
        local dx = (((layer:getXP() - self.previousX_pGDRectanglePath) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local dy = (((layer:getYP() - self.previousY_pGDRectanglePath) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        self.left_pGDRectanglePath = self.left_pGDRectanglePath + (dx)
        self.right_pGDRectanglePath = self.right_pGDRectanglePath + (dx)
        self.top_pGDRectanglePath = self.top_pGDRectanglePath + (dy)
        self.bottom_pGDRectanglePath = self.bottom_pGDRectanglePath + (dy)
        local time = self:duration() * self.progress_pGDRectanglePath
        local edge = self:edge()
        local x = self.left_pGDRectanglePath
        local y = self.top_pGDRectanglePath
        local width = self.right_pGDRectanglePath - self.left_pGDRectanglePath
        local height = self.bottom_pGDRectanglePath - self.top_pGDRectanglePath
        do
            local switch_value = edge
            if switch_value == 0 then
                x = x + (width * self:ease(time / self.horizontal_pGDRectanglePath))
                
            elseif switch_value == 1 then
                x = self.right_pGDRectanglePath
                y = y + (height * self:ease((time - self.horizontal_pGDRectanglePath) / self.vertical_pGDRectanglePath))
                
            elseif switch_value == 2 then
                y = self.bottom_pGDRectanglePath
                x = self.right_pGDRectanglePath - width * self:ease((time - self.horizontal_pGDRectanglePath - self.vertical_pGDRectanglePath) / self.horizontal_pGDRectanglePath)
                
            elseif switch_value == 3 then
                y = self.bottom_pGDRectanglePath - height * self:ease((time - 2.0 * self.horizontal_pGDRectanglePath - self.vertical_pGDRectanglePath) / self.vertical_pGDRectanglePath)
                
            else
                error(require("java.lang.IllegalStateException").new(), 0)
            end
            ::switch_N70472::
        end
        self.previousX_pGDRectanglePath = (((java_round_l(x)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        self.previousY_pGDRectanglePath = (((java_round_l(y)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        layer.gdObject:setX(self.previousX_pGDRectanglePath)
        layer.gdObject:setY(self.previousY_pGDRectanglePath)
        layer:updatePosition()
        self.progress_pGDRectanglePath = self.progress_pGDRectanglePath + ((((function() if self.clockwise_pGDRectanglePath then return 1 else return -(1) end end)()) * millis + 0.0) / (1000.0 * self:duration()))
        self.progress_pGDRectanglePath = self.progress_pGDRectanglePath - (math.floor(self.progress_pGDRectanglePath))
end

GDRectanglePath.EMPTY = GDRectanglePath.new()

return GDRectanglePath

