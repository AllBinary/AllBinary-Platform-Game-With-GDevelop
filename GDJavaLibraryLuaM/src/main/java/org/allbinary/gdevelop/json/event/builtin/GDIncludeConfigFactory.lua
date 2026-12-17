-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin

local GDIncludeConfigFactory = {}
package.loaded["org.allbinary.gdevelop.json.event.builtin.GDIncludeConfigFactory"] = GDIncludeConfigFactory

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

-- class table GDIncludeConfigFactory is declared before the requires
GDIncludeConfigFactory.__index = GDIncludeConfigFactory
GDIncludeConfigFactory.className = "GDIncludeConfigFactory"
GDIncludeConfigFactory.javaClassName = "org.allbinary.gdevelop.json.event.builtin.GDIncludeConfigFactory"

function GDIncludeConfigFactory:_init_fields()
    self.INCLUDE_ALL = 0
    self.INCLUDE_EVENTS_GROUP = 1
end

function GDIncludeConfigFactory._jinit(self)
    GDIncludeConfigFactory._init_fields(self)
    return self
end

function GDIncludeConfigFactory.new()
    return GDIncludeConfigFactory._jinit(setmetatable({}, GDIncludeConfigFactory))
end


function GDIncludeConfigFactory.getInstance()
        return GDIncludeConfigFactory.instance_f
end

GDIncludeConfigFactory.instance_f = GDIncludeConfigFactory.new()

return GDIncludeConfigFactory

