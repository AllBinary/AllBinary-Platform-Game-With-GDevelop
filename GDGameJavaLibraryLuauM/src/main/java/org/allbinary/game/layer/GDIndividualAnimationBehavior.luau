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

local GDIndividualAnimationBehavior = {}
JR.loaded["org.allbinary.game.layer.GDIndividualAnimationBehavior"] = GDIndividualAnimationBehavior

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Long = JR.java_lazy("java.lang.Long")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local IndexedAnimation = java_lazy("org.allbinary.animation.IndexedAnimation")
local IndexedAnimationBehavior = java_lazy("org.allbinary.animation.IndexedAnimationBehavior")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local GDAnimationBehaviorBase = require("org.allbinary.game.layer.GDAnimationBehaviorBase")

local function java_instanceof_interface(interface, wanted, depth)
    interface = java_real(interface)
    if interface == wanted then return true end
    if type(interface) ~= "table" or depth > 32 then return false end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_instanceof_interface(each, wanted, depth + 1) then return true end end
    end
    return false
end

local function java_instanceof(object, class)
    class = java_real(class)
    local metatable = getmetatable(object)
    while metatable do
        if metatable == class then return true end
        local interfaces = rawget(metatable, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_instanceof_interface(each, class, 0) then return true end end
        end
        local parent = getmetatable(metatable)
        metatable = parent and java_real(parent.__index)
    end
    return false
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

local luau_idiv, luau_ldiv, luau_irem, luau_imul = JR.idiv, JR.ldiv, JR.irem, JR.imul

-- class table GDIndividualAnimationBehavior is declared before the requires
GDIndividualAnimationBehavior.__index = GDIndividualAnimationBehavior
GDIndividualAnimationBehavior.className = "GDIndividualAnimationBehavior"
GDIndividualAnimationBehavior.javaClassName = "org.allbinary.game.layer.GDIndividualAnimationBehavior"
setmetatable(GDIndividualAnimationBehavior, {__index = GDAnimationBehaviorBase})

function GDIndividualAnimationBehavior._jinit(self)
    java_super_init(GDAnimationBehaviorBase, self)
    return self
end

function GDIndividualAnimationBehavior.new()
    return GDIndividualAnimationBehavior._jinit(setmetatable({}, GDIndividualAnimationBehavior))
end


function GDIndividualAnimationBehavior.getInstance()
        return GDIndividualAnimationBehavior.instance_f
end


function GDIndividualAnimationBehavior.hasAnimationEnded(current)
        if not (current:isLastFrame()) or not (java_instanceof(current:getAnimationBehavior(), IndexedAnimationBehavior)) then
            return false
        end
        local behavior = current:getAnimationBehavior()
        return behavior.loopTotal >= 0 and behavior.elapsedTime >= behavior.frameDelayTime
end


function GDIndividualAnimationBehavior:animate(gdObject, initIndexedAnimationInterfaceArray, timeDelta)
        local try_ok, try_error, try_value = pcall(function()
            if timeDelta <= 0 or gdObject.timeScale == 0.0 then
                do return "__jreturn" end
            end
            local indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation + 1]
            local expected = gdObject:animationFrameCount()
            if expected > 0 and expected ~= indexedAnimation:getSize() then
                do return "__jreturn" end
            end
            local timing = indexedAnimation:getAnimationBehavior()
            local forward = gdObject.timeScale > 0.0
            local looping = timing.loopTotal < 0
            local delay = timing.frameDelayTime
            local scaledDelta = math.floor(timeDelta * math.abs(gdObject.timeScale) + 0.5)
            local elapsed = JR.add(math.min(timing.elapsedTime, require("java.lang.Long").MAX_VALUE - scaledDelta), scaledDelta)
            local steps = (function() if delay > 0 then return luau_ldiv(elapsed, delay) else return 1 end end)()
            timing.elapsedTime = (function() if delay > 0 then return luau_irem(elapsed, delay) else return 0 end end)()
            local size = indexedAnimation:getSize()
            if looping and size > 0 then
                steps = luau_irem(steps, (size))
            else
                steps = math.min(steps, math.max(1, size))
            end
            while steps > 0 do
                if not (looping) and forward and indexedAnimation:isLastFrame() then
                    timing.elapsedTime = delay
                    break
                end
                if forward then
                    indexedAnimation:nextFrame()
                else
                    indexedAnimation:previousFrame()
                end
                steps = steps - (1)
            end
        end)
        if not try_ok then
            try_error = JR.throwable(try_error)
            if JR.catches(try_error, "Exception") then
                try_ok = true
                local e = try_error
            local commonStrings = CommonStrings.getInstance()
            self.logUtil:put(commonStrings.EXCEPTION, self, "animate", e)
            end
        end
        if not try_ok then error(try_error, 0) end
        if try_ok and try_error == "__jreturn" then return try_value end
end
java_overload(GDIndividualAnimationBehavior, "animate", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) and type(java_a3) == "number" end, "ClassOrInterfaceType:GDObject,ArrayType:[ClassOrInterfaceType:IndexedAnimation,LONG:")

GDIndividualAnimationBehavior.instance_f = GDIndividualAnimationBehavior.new()

return GDIndividualAnimationBehavior

