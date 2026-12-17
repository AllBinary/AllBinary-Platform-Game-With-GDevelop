-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDBehavior = {}
package.loaded["org.allbinary.gdevelop.json.GDBehavior"] = GDBehavior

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

local JSONObject = java_lazy("org.json.JSONObject")
local GDProjectStrings = java_lazy("org.allbinary.gdevelop.json.GDProjectStrings")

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

-- class table GDBehavior is declared before the requires
GDBehavior.__index = GDBehavior
GDBehavior.className = "GDBehavior"
GDBehavior.javaClassName = "org.allbinary.gdevelop.json.GDBehavior"

function GDBehavior:_init_fields()
    if self.name_f == nil then self.name_f = nil end
    if self.type == nil then self.type = nil end
    if self.jsonObject == nil then self.jsonObject = nil end
end


function GDBehavior._jinit(self, jsonObject)
    GDBehavior._init_fields(self)
        local gdProjectStrings = GDProjectStrings.getInstance()
        self.type = jsonObject:getString(gdProjectStrings.TYPE)
        self.name_f = jsonObject:getString(gdProjectStrings.NAME)
        self.jsonObject = jsonObject
    return self
end

function GDBehavior.new(...)
    local self = setmetatable({}, GDBehavior)
    GDBehavior._jinit(self, ...)
    return self
end

return GDBehavior

