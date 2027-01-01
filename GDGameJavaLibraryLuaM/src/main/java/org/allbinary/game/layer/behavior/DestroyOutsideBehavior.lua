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
-- package org.allbinary.game.layer.behavior

local DestroyOutsideBehavior = {}
package.loaded["org.allbinary.game.layer.behavior.DestroyOutsideBehavior"] = DestroyOutsideBehavior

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

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local GDBehavior = require("org.allbinary.game.layer.behavior.GDBehavior")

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

-- class table DestroyOutsideBehavior is declared before the requires
DestroyOutsideBehavior.__index = DestroyOutsideBehavior
DestroyOutsideBehavior.className = "DestroyOutsideBehavior"
DestroyOutsideBehavior.javaClassName = "org.allbinary.game.layer.behavior.DestroyOutsideBehavior"
setmetatable(DestroyOutsideBehavior, {__index = GDBehavior})

function DestroyOutsideBehavior:_init_fields()
    self.gdUtil_pDestroyOutsideBehavior = GDUtil.getInstance()
end

function DestroyOutsideBehavior._jinit(self)
    java_super_init(GDBehavior, self)
    DestroyOutsideBehavior._init_fields(self)
    return self
end

function DestroyOutsideBehavior.new()
    return DestroyOutsideBehavior._jinit(setmetatable({}, DestroyOutsideBehavior))
end


function DestroyOutsideBehavior:process_j3(gameLayerList, index, graphics)
        return self:process(gameLayerList, index, graphics, 0)
end


function DestroyOutsideBehavior:process_j4(gameLayerList, index, graphics, border)
        border = border + 0.0
        return self:process(gameLayerList, index, graphics, border, self:SceneWindowWidth(), self:SceneWindowHeight())
end


function DestroyOutsideBehavior:process_j6(gameLayerList, index, graphics, border, sceneWidth, sceneHeight)
        border = border + 0.0
        local gameLayer = gameLayerList:get(index)
        local gdObject = gameLayer.gdObject
        if rawequal(gdObject, nil) then
            return false
        end
        if (gdObject.xP + 0.0) > ((((sceneWidth + gdObject:Width(graphics)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) + border then
            return true
        end
        if (gdObject.yP + 0.0) > ((((sceneHeight + gdObject:Height(graphics)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) + border then
            return true
        end
        if ((((gdObject.yP + gdObject:Height(graphics)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) < -(border) then
            return true
        end
        if ((((gdObject.xP + gdObject:Width(graphics)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) < -(border) then
            return true
        end
        return false
end
function DestroyOutsideBehavior:process(...)
    local count = select("#", ...)
    if count == 3 then return self:process_j3(...) end
    if count == 4 then return self:process_j4(...) end
    if count == 6 then return self:process_j6(...) end
    local parent = getmetatable(DestroyOutsideBehavior).__index
    if parent.process then return parent.process(self, ...) end
    error("No method process takes " .. count .. " arguments")
end
DestroyOutsideBehavior.process__jdispatcher = DestroyOutsideBehavior.process


function DestroyOutsideBehavior:SceneWindowWidth()
        return self.gdUtil_pDestroyOutsideBehavior:SceneWindowWidth()
end
java_overload(DestroyOutsideBehavior, "SceneWindowWidth", 0, nil, "")


function DestroyOutsideBehavior:SceneWindowHeight()
        return self.gdUtil_pDestroyOutsideBehavior:SceneWindowHeight()
end
java_overload(DestroyOutsideBehavior, "SceneWindowHeight", 0, nil, "")

return DestroyOutsideBehavior

