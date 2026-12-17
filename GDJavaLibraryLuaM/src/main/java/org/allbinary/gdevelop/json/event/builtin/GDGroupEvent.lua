-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin

local GDGroupEvent = {}
package.loaded["org.allbinary.gdevelop.json.event.builtin.GDGroupEvent"] = GDGroupEvent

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

local GDProjectStrings = java_lazy("org.allbinary.gdevelop.json.GDProjectStrings")
local GDEvent = require("org.allbinary.gdevelop.json.event.GDEvent")
local GDExpression = java_lazy("org.allbinary.gdevelop.json.event.GDExpression")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local JSONArray = java_lazy("org.json.JSONArray")
local JSONObject = java_lazy("org.json.JSONObject")
local GDEventFactory = java_lazy("org.allbinary.gdevelop.json.event.builtin.GDEventFactory")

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

-- class table GDGroupEvent is declared before the requires
GDGroupEvent.__index = GDGroupEvent
GDGroupEvent.className = "GDGroupEvent"
GDGroupEvent.javaClassName = "org.allbinary.gdevelop.json.event.builtin.GDGroupEvent"
setmetatable(GDGroupEvent, {__index = GDEvent})

function GDGroupEvent:_init_fields()
    if self.name_f == nil then self.name_f = nil end
    if self.source == nil then self.source = nil end
    if self.creationTime == nil then self.creationTime = 0 end
    if self.colorR == nil then self.colorR = 0 end
    if self.colorG == nil then self.colorG = 0 end
    if self.colorB == nil then self.colorB = 0 end
    self.parametersExpressionList = BasicArrayListD.new()
    self.eventList = BasicArrayListD.new()
end


function GDGroupEvent._jinit(self, type, jsonObject)
    java_super_init(GDEvent, self, type, jsonObject)
    GDGroupEvent._init_fields(self)
        -- super(...) made self above
        local gdProjectStrings = GDProjectStrings.getInstance()
        local eventFactory = GDEventFactory.getInstance()
        self.name_f = jsonObject:getString(gdProjectStrings.NAME)
        self.source = jsonObject:getString(gdProjectStrings.SOURCE)
        self.creationTime = jsonObject:getInt(gdProjectStrings.CREATION_TIME)
        self.colorR = jsonObject:getInt(gdProjectStrings.COLOR_R)
        self.colorG = jsonObject:getInt(gdProjectStrings.COLOR_G)
        self.colorB = jsonObject:getInt(gdProjectStrings.COLOR_B)
        local expressionJSONArray = jsonObject:getJSONArray(gdProjectStrings.PARAMETERS)
        local size = expressionJSONArray:length()
        local nextJSONObject = nil
        for index = 0, size - 1 do
            self.parametersExpressionList:add(GDExpression.new(expressionJSONArray:getString(index)))
        end
        local eventJSONArray = jsonObject:getJSONArray(gdProjectStrings.EVENTS)
        size = eventJSONArray:length()
        for index = 0, size - 1 do
            nextJSONObject = eventJSONArray:getJSONObject(index)
            self.eventList:add(eventFactory:create(nextJSONObject))
        end
    return self
end

function GDGroupEvent.new(...)
    local self = setmetatable({}, GDGroupEvent)
    GDGroupEvent._jinit(self, ...)
    return self
end

return GDGroupEvent

