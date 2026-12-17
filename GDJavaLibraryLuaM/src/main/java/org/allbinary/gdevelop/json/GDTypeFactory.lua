-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDTypeFactory = {}
package.loaded["org.allbinary.gdevelop.json.GDTypeFactory"] = GDTypeFactory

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

local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")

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

-- class table GDTypeFactory is declared before the requires
GDTypeFactory.__index = GDTypeFactory
GDTypeFactory.className = "GDTypeFactory"
GDTypeFactory.javaClassName = "org.allbinary.gdevelop.json.GDTypeFactory"

function GDTypeFactory:_init_fields()
    self.STRING = "String"
    self.NUMBER = "Number"
    self.BOOLEAN = "Boolean"
    self.STRUCTURE = "Structure"
    self.ARRAY = "Array"
end

function GDTypeFactory._jinit(self)
    GDTypeFactory._init_fields(self)
    return self
end

function GDTypeFactory.new()
    return GDTypeFactory._jinit(setmetatable({}, GDTypeFactory))
end


function GDTypeFactory.getInstance()
        return GDTypeFactory.instance_f
end


function GDTypeFactory:get(type)
        if rawequal(((self.STRING < type and -1) or (self.STRING > type and 1) or 0), 0) then
            return self.STRING
        elseif rawequal(((self.NUMBER < type and -1) or (self.NUMBER > type and 1) or 0), 0) then
            return self.NUMBER
        elseif rawequal(((self.BOOLEAN < type and -1) or (self.BOOLEAN > type and 1) or 0), 0) then
            return self.BOOLEAN
        elseif rawequal(((self.STRUCTURE < type and -1) or (self.STRUCTURE > type and 1) or 0), 0) then
            return self.STRUCTURE
        elseif rawequal(((self.ARRAY < type and -1) or (self.ARRAY > type and 1) or 0), 0) then
            return self.ARRAY
        end
        return StringUtil.getInstance().NULL_STRING
end


function GDTypeFactory:isPrimitive(type)
        if rawequal(self.STRING, type) then
            return true
        elseif rawequal(self.NUMBER, type) then
            return true
        elseif rawequal(self.BOOLEAN, type) then
            return true
        end
        return false
end

GDTypeFactory.instance_f = GDTypeFactory.new()

return GDTypeFactory

