--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.animation.image

local GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = {}
package.loaded["org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"] = GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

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

local ResourceLoadingLevelFactory = java_lazy("org.allbinary.game.resource.ResourceLoadingLevelFactory")
local OpenGLFeatureFactory = java_lazy("org.allbinary.graphics.opengles.OpenGLFeatureFactory")
local BaseResourceAnimationInterfaceFactoryInterfaceFactory = require("org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory")
local Features = java_lazy("org.allbinary.game.configuration.feature.Features")
local GraphicsFeatureFactory = java_lazy("org.allbinary.game.configuration.feature.GraphicsFeatureFactory")
local ImageCache = java_lazy("org.allbinary.image.ImageCache")
local ImageCacheFactory = java_lazy("org.allbinary.image.ImageCacheFactory")
local StdUtil = java_lazy("org.allbinary.logic.StdUtil")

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

-- class table GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory is declared before the requires
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.__index = GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.className = "GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.javaClassName = "org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"
setmetatable(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, {__index = BaseResourceAnimationInterfaceFactoryInterfaceFactory})


function GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory._jinit(self, name)
    java_super_init(BaseResourceAnimationInterfaceFactoryInterfaceFactory, self, name, StdUtil.getInstance():createHashtable(), StdUtil.getInstance():createHashtable(), StdUtil.getInstance():createHashtable())
        -- super(...) made self above
    return self
end

function GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new(...)
    local self = setmetatable({}, GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory._jinit(self, ...)
    return self
end


-- throws Exception
function GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:init(level)
        self:initImageCache(ImageCacheFactory.getInstance(), level)
end
java_overload(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "init", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


-- throws Exception
function GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:initImageCache(imageCache, level)
        if self:isInitialized() then
            return
        end
        java_super(BaseResourceAnimationInterfaceFactoryInterfaceFactory, "init", 1)(self, level)
end
java_overload(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "initImageCache", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "ImageCache")) and type(java_a2) == "number" end, "ClassOrInterfaceType:ImageCache,INT:")


function GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:isFeature()
        local features = Features.getInstance()
        if features:isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) and features:isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) and not (features:isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) then
            return true
        else
            return false
        end
end
java_overload(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "isFeature", 0, nil, "")


function GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:isLoadingLevel(level)
        if rawequal(level, ResourceLoadingLevelFactory.getInstance().LOAD_EARLY:getLevel()) then
            return true
        else
            return java_super(BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel", 1)(self, level)
        end
end
java_overload(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


-- throws Exception
function GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory:addRectangles()
end
java_overload(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "addRectangles", 0, nil, "")

GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS = "Early Image Animations"

return GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

