--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDRectanglePath = {}
JR.loaded["org.allbinary.game.layer.GDRectanglePath"] = GDRectanglePath

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local IllegalArgumentException = JR.java_lazy("java.lang.IllegalArgumentException")
local IllegalStateException = JR.java_lazy("java.lang.IllegalStateException")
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
        self.previousX_pGDRectanglePath = layer:getXP()
        self.previousY_pGDRectanglePath = layer:getYP()
        self.left_pGDRectanglePath = self.previousX_pGDRectanglePath - ((function() if (string.find(corner, "right", 1, true) ~= nil) then return width else return 0 end end)())
        self.top_pGDRectanglePath = self.previousY_pGDRectanglePath - ((function() if (string.sub(corner, 1, #"Bottom") == "Bottom") then return height else return 0 end end)())
        self.right_pGDRectanglePath = self.left_pGDRectanglePath + width
        self.bottom_pGDRectanglePath = self.top_pGDRectanglePath + height
        self.horizontal_pGDRectanglePath = math.max(0.001, horizontal)
        self.vertical_pGDRectanglePath = math.max(0.001, vertical)
        self.clockwise_pGDRectanglePath = clockwise
        self.easing_pGDRectanglePath = easing
        self:corner(corner)
    return self
end


function GDRectanglePath:duration()
        return 2.0 * (self.horizontal_pGDRectanglePath + self.vertical_pGDRectanglePath)
end


function GDRectanglePath:nearestCorner(x, y)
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
        local moving = (math.fmod(((((edge + ((function() if self.clockwise_pGDRectanglePath then return 0 else return 2 end end)())) + 2147483648) % 4294967296 - 2147483648)), 4) + 0)
        do
            local switch_value = condition
            if switch_value == "IsMovingClockwise" then
                return self.clockwise_pGDRectanglePath
            elseif switch_value == "IsMovingRight" then
                return moving == 0
            elseif switch_value == "IsMovingDown" then
                return moving == 1
            elseif switch_value == "IsMovingLeft" then
                return moving == 2
            elseif switch_value == "IsMovingUp" then
                return moving == 3
            elseif switch_value == "IsOnTop" then
                return edge == 0
            elseif switch_value == "IsOnRight" then
                return edge == 1
            elseif switch_value == "IsOnBottom" then
                return edge == 2
            elseif switch_value == "IsOnLeft" then
                return edge == 3
            else
                error(require("java.lang.IllegalArgumentException").new(condition), 0)
            end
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
        end
end


function GDRectanglePath:toggle()
        self.clockwise_pGDRectanglePath = not (self.clockwise_pGDRectanglePath)
end


function GDRectanglePath:set(property, value)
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
                self.horizontal_pGDRectanglePath = math.max(0.001, value)
                
            elseif switch_value == "SetVerticalEdgeDuration" then
                self.vertical_pGDRectanglePath = math.max(0.001, value)
                
            else
                error(require("java.lang.IllegalArgumentException").new(property), 0)
            end
        end
end


function GDRectanglePath:ease(t)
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
        local dx = (((layer:getXP() - self.previousX_pGDRectanglePath) + 2147483648) % 4294967296 - 2147483648)
        local dy = (((layer:getYP() - self.previousY_pGDRectanglePath) + 2147483648) % 4294967296 - 2147483648)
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
        end
        self.previousX_pGDRectanglePath = JR.toint(math.floor(x + 0.5))
        self.previousY_pGDRectanglePath = JR.toint(math.floor(y + 0.5))
        layer.gdObject:setX(self.previousX_pGDRectanglePath)
        layer.gdObject:setY(self.previousY_pGDRectanglePath)
        layer:updatePosition()
        self.progress_pGDRectanglePath = self.progress_pGDRectanglePath + ((((function() if self.clockwise_pGDRectanglePath then return 1 else return -(1) end end)()) * millis + 0.0) / (1000.0 * self:duration()))
        self.progress_pGDRectanglePath = self.progress_pGDRectanglePath - (math.floor(self.progress_pGDRectanglePath))
end

GDRectanglePath.EMPTY = GDRectanglePath.new()

return GDRectanglePath

