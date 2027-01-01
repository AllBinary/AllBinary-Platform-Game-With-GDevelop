-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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

local GDSoftJoystickAnimationBehavior = {}
package.loaded["org.allbinary.game.layer.GDSoftJoystickAnimationBehavior"] = GDSoftJoystickAnimationBehavior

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
local IndexedAnimation = java_lazy("org.allbinary.animation.IndexedAnimation")
local SimultaneousCompoundIndexedAnimation = java_lazy("org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimation")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local TouchMotionGestureFactory = java_lazy("org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
local GDAnimationBehaviorBase = require("org.allbinary.game.layer.GDAnimationBehaviorBase")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local SoftJoystickInterface = java_lazy("org.allbinary.game.layer.SoftJoystickInterface")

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

local java_super_found = setmetatable({}, {__mode = "k"})
local function java_super(class, name, count)
    local byName = java_super_found[class]
    local byCount = byName and byName[name]
    local found = byCount and byCount[count]
    if found ~= nil then return found end
    local mangled = name .. "_j" .. count
    local current = class
    while type(current) == "table" do
        local method = rawget(current, mangled)
        if method == nil then
            method = rawget(current, name)
            if method ~= nil and method == rawget(current, name .. "__jdispatcher") then method = nil end
        end
        if method ~= nil then found = method break end
        local parent = getmetatable(current)
        local index = parent and parent.__index
        if index == current then index = nil end
        current = index
    end
    if found == nil then return class[name] end
    if byName == nil then byName = {} java_super_found[class] = byName end
    if byCount == nil then byCount = {} byName[name] = byCount end
    byCount[count] = found
    return found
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

-- class table GDSoftJoystickAnimationBehavior is declared before the requires
GDSoftJoystickAnimationBehavior.__index = GDSoftJoystickAnimationBehavior
GDSoftJoystickAnimationBehavior.className = "GDSoftJoystickAnimationBehavior"
GDSoftJoystickAnimationBehavior.javaClassName = "org.allbinary.game.layer.GDSoftJoystickAnimationBehavior"
setmetatable(GDSoftJoystickAnimationBehavior, {__index = GDAnimationBehaviorBase})

function GDSoftJoystickAnimationBehavior:_init_fields()
    self.touchMotionGestureFactory_pGDSoftJoystickAnimationBehavior = TouchMotionGestureFactory.getInstance()
    if self.initialX_pGDSoftJoystickAnimationBehavior == nil then self.initialX_pGDSoftJoystickAnimationBehavior = 0 end
    if self.initialY_pGDSoftJoystickAnimationBehavior == nil then self.initialY_pGDSoftJoystickAnimationBehavior = 0 end
end

function GDSoftJoystickAnimationBehavior._jinit(self)
    java_super_init(GDAnimationBehaviorBase, self)
    GDSoftJoystickAnimationBehavior._init_fields(self)
    return self
end

function GDSoftJoystickAnimationBehavior.new()
    return GDSoftJoystickAnimationBehavior._jinit(setmetatable({}, GDSoftJoystickAnimationBehavior))
end


function GDSoftJoystickAnimationBehavior:init(gdObject, animationInterfaceFactoryInterfaceArray)
        local indexedAnimationArray = java_super(GDAnimationBehaviorBase, "init", 2)(self, gdObject, animationInterfaceFactoryInterfaceArray)
        local simultaneousCompoundIndexedAnimation = indexedAnimationArray[1]
        local animation = simultaneousCompoundIndexedAnimation:getAnimationInterfaceArray()[2]
        if GDConfig.getInstance():isFingerControls() then
            animation:setDx(((gdObject.width) // (1 << ((2) & 31))))
            animation:setDy(((gdObject.height) // (1 << ((2) & 31))))
        end
        self.initialX_pGDSoftJoystickAnimationBehavior = animation:getDx()
        self.initialY_pGDSoftJoystickAnimationBehavior = animation:getDy()
        return indexedAnimationArray
end
java_overload(GDSoftJoystickAnimationBehavior, "init", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDObject")) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == "table"))) end, "ClassOrInterfaceType:GDObject,ArrayType:[ClassOrInterfaceType:AnimationInterfaceFactoryInterface")


-- throws Exception
function GDSoftJoystickAnimationBehavior:set(gameLayer, gdObject)
        local simultaneousCompoundIndexedAnimation = gameLayer:getIndexedAnimationInterfaceArray()[1]
        local animation = simultaneousCompoundIndexedAnimation:getAnimationInterfaceArray()[2]
        local softJoystickInterface = gdObject
        local point = softJoystickInterface:getPoint()
        if rawequal(point, PointFactory.getInstance().ZERO_ZERO) then
            animation:setDx(self.initialX_pGDSoftJoystickAnimationBehavior)
            animation:setDy(self.initialY_pGDSoftJoystickAnimationBehavior)
        else
            animation:setDx((((point:getX() - gameLayer:getXP() - (((gameLayer:getWidth()) // (1 << ((2) & 31))))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            animation:setDy((((point:getY() - gameLayer:getYP() - (((gameLayer:getHeight()) // (1 << ((2) & 31))))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        end
end
java_overload(GDSoftJoystickAnimationBehavior, "set", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "GDGameLayer")) and (java_a2 == nil or java_is(java_a2, "GDObject")) end, "ClassOrInterfaceType:GDGameLayer,ClassOrInterfaceType:GDObject")

return GDSoftJoystickAnimationBehavior

