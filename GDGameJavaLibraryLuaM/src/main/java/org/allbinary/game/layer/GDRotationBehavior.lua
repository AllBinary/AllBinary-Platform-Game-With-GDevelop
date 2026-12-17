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

local GDRotationBehavior = {}
package.loaded["org.allbinary.game.layer.GDRotationBehavior"] = GDRotationBehavior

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

local AnimationInterfaceFactoryInterface = java_lazy("org.allbinary.animation.AnimationInterfaceFactoryInterface")
local IndexedAnimation = java_lazy("org.allbinary.animation.IndexedAnimation")
local NullRotationAnimationFactory = java_lazy("org.allbinary.animation.NullRotationAnimationFactory")
local RotationAnimation = java_lazy("org.allbinary.animation.RotationAnimation")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GraphicsStrings = java_lazy("org.allbinary.graphics.GraphicsStrings")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local FrameUtil = java_lazy("org.allbinary.math.FrameUtil")
local GDAnimationBehaviorBase = require("org.allbinary.game.layer.GDAnimationBehaviorBase")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")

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

local function java_super_init(base, self, ...)
    local proxy = getmetatable(base)
    if type(proxy) == "table" and rawget(proxy, "__jmodule") then base = require(proxy.__jmodule) end
    local init = rawget(base, "_jinit")
    if init ~= nil then return init(self, ...) end
    if base.new ~= nil then
        local object = base.new(...)
        if type(object) == "table" then
            for key, value in pairs(object) do if rawget(self, key) == nil then self[key] = value end end
        end
    end
end

local function java_overload(class, name, count, test, signature)
    local parent = getmetatable(class)
    local base = parent and parent.__index
    if type(base) ~= "table" or base == class then return end
    local override = rawget(class, name)
    local mangled = name .. "_j" .. count
    local signatureKey = mangled .. "__jsignature"
    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
    local resolved = nil
    local function resolve()
        local inherited = base[mangled]
        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
        if inherited == nil or inherited == override then return false end
        if signature ~= nil then
            local current = base
            while type(current) == "table" do
                if rawget(current, mangled) ~= nil then
                    if rawget(current, signatureKey) == signature then return false end
                    break
                end
                local up = getmetatable(current)
                up = up and up.__index
                if up == current then up = nil end
                current = up
            end
        end
        return inherited
    end
    local typed = function(self, ...)
        if resolved == nil then resolved = resolve() end
        if resolved == false or test == nil or test(...) then return override(self, ...) end
        return resolved(self, ...)
    end
    class[mangled] = typed
    if signature ~= nil then class[signatureKey] = signature end
    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
    local dispatcher = function(self, ...)
        if select("#", ...) == count then return typed(self, ...) end
        local inherited = base[name]
        if inherited == nil then return override(self, ...) end
        return inherited(self, ...)
    end
    class[name] = dispatcher
    class[name .. "__jdispatcher"] = dispatcher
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

-- class table GDRotationBehavior is declared before the requires
GDRotationBehavior.__index = GDRotationBehavior
GDRotationBehavior.className = "GDRotationBehavior"
GDRotationBehavior.javaClassName = "org.allbinary.game.layer.GDRotationBehavior"
setmetatable(GDRotationBehavior, {__index = GDAnimationBehaviorBase})

function GDRotationBehavior:_init_fields()
    self.frameUtil = FrameUtil.getInstance()
    self.rotationAnimationInterfaceArrayP = NullRotationAnimationFactory.getFactoryInstance().NULL_ROTATION_ANIMATION_ARRAY
end

function GDRotationBehavior._jinit(self)
    java_super_init(GDAnimationBehaviorBase, self)
    GDRotationBehavior._init_fields(self)
    return self
end

function GDRotationBehavior.new()
    return GDRotationBehavior._jinit(setmetatable({}, GDRotationBehavior))
end


function GDRotationBehavior:init(gdObject, animationInterfaceFactoryInterfaceArray)
        local size = (animationInterfaceFactoryInterfaceArray.n or #animationInterfaceFactoryInterfaceArray)
        local initIndexedAnimationInterfaceArray = java_new_array(nil, size)
        for index = 0, size - 1 do
            local try_ok, try_error, try_value = pcall(function()
                initIndexedAnimationInterfaceArray[index + 1] = animationInterfaceFactoryInterfaceArray[index + 1]:getInstance(0)
            end)
            if not try_ok then
                local e = try_error
                if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                local commonStrings = CommonStrings.getInstance()
                self.logUtil:put(tostring(StringMaker.new():append(tostring(animationInterfaceFactoryInterfaceArray[index + 1])):append(" index: "):appendint(index)), self, commonStrings.CONSTRUCTOR, e)
                self.logUtil:put(tostring(gdObject), self, commonStrings.CONSTRUCTOR, e)
            end
        end
        self.rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray
        return initIndexedAnimationInterfaceArray
end
java_overload(GDRotationBehavior, "init", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) end, "ClassOrInterfaceType:GDObject,ArrayType:[ClassOrInterfaceType:AnimationInterfaceFactoryInterface")


function GDRotationBehavior:setAnimationArray(rotationAnimationInterfaceArray)
        self.rotationAnimationInterfaceArrayP = rotationAnimationInterfaceArray
end
java_overload(GDRotationBehavior, "setAnimationArray", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:IndexedAnimation")


function GDRotationBehavior:getRotationAnimationInterfaceArray()
        return self.rotationAnimationInterfaceArrayP
end
java_overload(GDRotationBehavior, "getRotationAnimationInterfaceArray", 0, nil, "")


-- throws Exception
function GDRotationBehavior:set(gameLayer, gdObject)
        local size = (self.rotationAnimationInterfaceArrayP.n or #self.rotationAnimationInterfaceArrayP)
        for index = 0, size - 1 do
            self.rotationAnimationInterfaceArrayP[index + 1]:setFrame(self.frameUtil:getFrameForAngle(((java_int(0) + 0x8000 & 0xFFFF) - 0x8000), 1))
        end
end
java_overload(GDRotationBehavior, "set", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and (java_a2 == nil or java_is(java_a2, "GDObject")) end, "ClassOrInterfaceType:GDGameLayer,ClassOrInterfaceType:GDObject")


function GDRotationBehavior:setRotation(gameLayer, angleAdjustment)
        local gdObject = gameLayer.gdObject
        local rotationAnimation = nil
        rotationAnimation = self.rotationAnimationInterfaceArrayP[gdObject.animation + 1]
        if angleAdjustment > 0 then
            local value = angleAdjustment
            while value > 0 do
                rotationAnimation:nextRotation()
                value = value - 1
            end
        else
            local value = angleAdjustment
            while value < 0 do
                rotationAnimation:previousRotation()
                value = value + 1
            end
        end
end
java_overload(GDRotationBehavior, "setRotation", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and type(java_a2) == "number" end, "ClassOrInterfaceType:GDGameLayer,SHORT:")


function GDRotationBehavior:toString(gdObject, stringBuffer)
        local rotationAnimation = self.rotationAnimationInterfaceArrayP[gdObject.animation + 1]
        stringBuffer:append(GraphicsStrings.getInstance().ANGLE):appendint(java_int(rotationAnimation:getAngleInfoP():getAngle()))
end
java_overload(GDRotationBehavior, "toString", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and (java_a2 == nil or java_is(java_a2, "StringMaker")) end, "ClassOrInterfaceType:GDObject,ClassOrInterfaceType:StringMaker")

return GDRotationBehavior

