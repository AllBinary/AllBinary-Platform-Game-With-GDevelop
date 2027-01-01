-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDPrimitiveDrawingAnimationFactory = {}
package.loaded["org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory"] = GDPrimitiveDrawingAnimationFactory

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

local Animation = java_lazy("org.allbinary.animation.Animation")
local AnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterface")
local ProceduralAnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface")
local ScaleProperties = java_lazy("org.allbinary.media.ScaleProperties")
local GDPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawing")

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

-- class table GDPrimitiveDrawingAnimationFactory is declared before the requires
GDPrimitiveDrawingAnimationFactory.__index = GDPrimitiveDrawingAnimationFactory
GDPrimitiveDrawingAnimationFactory.className = "GDPrimitiveDrawingAnimationFactory"
GDPrimitiveDrawingAnimationFactory.javaClassName = "org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory"
GDPrimitiveDrawingAnimationFactory.java_implements = " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface "
GDPrimitiveDrawingAnimationFactory.java_interfaces = function() return {AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface} end

function GDPrimitiveDrawingAnimationFactory:_init_fields()
    if self.clearBetweenFrames_pGDPrimitiveDrawingAnimationFactory == nil then self.clearBetweenFrames_pGDPrimitiveDrawingAnimationFactory = false end
    if self.absolute_pGDPrimitiveDrawingAnimationFactory == nil then self.absolute_pGDPrimitiveDrawingAnimationFactory = false end
    if self.filled_pGDPrimitiveDrawingAnimationFactory == nil then self.filled_pGDPrimitiveDrawingAnimationFactory = false end
    if self.outlineSize_pGDPrimitiveDrawingAnimationFactory == nil then self.outlineSize_pGDPrimitiveDrawingAnimationFactory = 0 end
    if self.outlineColor_pGDPrimitiveDrawingAnimationFactory == nil then self.outlineColor_pGDPrimitiveDrawingAnimationFactory = 0 end
    if self.fillColor_pGDPrimitiveDrawingAnimationFactory == nil then self.fillColor_pGDPrimitiveDrawingAnimationFactory = 0 end
end

function GDPrimitiveDrawingAnimationFactory._jinit(self, ...)
    local count = select("#", ...)
    if count == 0 then return GDPrimitiveDrawingAnimationFactory._new0(self, ...)
    elseif count == 5 then return GDPrimitiveDrawingAnimationFactory._new5(self, ...)
    elseif count == 6 then return GDPrimitiveDrawingAnimationFactory._new6(self, ...)
    end
    error("No constructor of GDPrimitiveDrawingAnimationFactory takes " .. count .. " arguments")
end

function GDPrimitiveDrawingAnimationFactory.new(...)
    local self = setmetatable({}, GDPrimitiveDrawingAnimationFactory)
    GDPrimitiveDrawingAnimationFactory._jinit(self, ...)
    return self
end


function GDPrimitiveDrawingAnimationFactory._new0(self)
    GDPrimitiveDrawingAnimationFactory._jinit(self, false, true, 1, 0, 0xffffff)
        -- this(...) made self above
    return self
end


function GDPrimitiveDrawingAnimationFactory._new5(self, absolute, filled, outlineSize, outlineColor, fillColor)
    GDPrimitiveDrawingAnimationFactory._jinit(self, absolute, filled, outlineSize, outlineColor, fillColor, true)
        -- this(...) made self above
    return self
end


function GDPrimitiveDrawingAnimationFactory._new6(self, absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames)
    GDPrimitiveDrawingAnimationFactory._init_fields(self)
        self.clearBetweenFrames_pGDPrimitiveDrawingAnimationFactory = clearBetweenFrames
        self.absolute_pGDPrimitiveDrawingAnimationFactory = absolute
        self.filled_pGDPrimitiveDrawingAnimationFactory = filled
        self.outlineSize_pGDPrimitiveDrawingAnimationFactory = math.max(0, outlineSize)
        self.outlineColor_pGDPrimitiveDrawingAnimationFactory = outlineColor
        self.fillColor_pGDPrimitiveDrawingAnimationFactory = fillColor
    return self
end


function GDPrimitiveDrawingAnimationFactory:drawing()
        local drawing = GDPrimitiveDrawing.new()
        drawing.clearBetweenFrames = self.clearBetweenFrames_pGDPrimitiveDrawingAnimationFactory
        drawing.absolute = self.absolute_pGDPrimitiveDrawingAnimationFactory
        drawing.filled = self.filled_pGDPrimitiveDrawingAnimationFactory
        drawing.outlineSize = self.outlineSize_pGDPrimitiveDrawingAnimationFactory
        drawing:color(false, self.outlineColor_pGDPrimitiveDrawingAnimationFactory)
        drawing:color(true, self.fillColor_pGDPrimitiveDrawingAnimationFactory)
        return drawing
end


-- throws Exception
function GDPrimitiveDrawingAnimationFactory:getInstance(instanceId)
        return self:drawing()
end


-- throws Exception
function GDPrimitiveDrawingAnimationFactory:getInstanceAnimation(animationInterface)
        return self:drawing()
end


function GDPrimitiveDrawingAnimationFactory:setInitialScale(scaleProperties)
end

return GDPrimitiveDrawingAnimationFactory

