--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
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
JR.loaded["org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory"] = GDPrimitiveDrawingAnimationFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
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

