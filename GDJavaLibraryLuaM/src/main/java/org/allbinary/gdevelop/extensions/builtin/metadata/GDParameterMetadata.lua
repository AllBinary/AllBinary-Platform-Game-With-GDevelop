-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata

local GDParameterMetadata = {}
package.loaded["org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata"] = GDParameterMetadata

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

-- class table GDParameterMetadata is declared before the requires
GDParameterMetadata.__index = GDParameterMetadata
GDParameterMetadata.className = "GDParameterMetadata"
GDParameterMetadata.javaClassName = "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata"

function GDParameterMetadata:_init_fields()
    if self.type == nil then self.type = nil end
    if self.supplementaryInformation == nil then self.supplementaryInformation = nil end
    if self.optional == nil then self.optional = false end
    if self.description == nil then self.description = nil end
    if self.codeOnly == nil then self.codeOnly = false end
    self.longDescription_pGDParameterMetadata = StringUtil.getInstance().EMPTY_STRING
    self.defaultValue_pGDParameterMetadata = StringUtil.getInstance().EMPTY_STRING
    self.name_f_pGDParameterMetadata = StringUtil.getInstance().EMPTY_STRING
end


function GDParameterMetadata._jinit(self, type, supplementaryInformation, optional, description, codeOnly)
    GDParameterMetadata._init_fields(self)
        self.type = type
        self.supplementaryInformation = supplementaryInformation
        self.optional = optional
        self.description = description
        self.codeOnly = codeOnly
    return self
end

function GDParameterMetadata.new(...)
    local self = setmetatable({}, GDParameterMetadata)
    GDParameterMetadata._jinit(self, ...)
    return self
end


function GDParameterMetadata:setLongDescription(longDescription)
        self.longDescription_pGDParameterMetadata = longDescription
        return self
end


function GDParameterMetadata:setDefaultValue(defaultValue)
        self.defaultValue_pGDParameterMetadata = defaultValue
        return self
end

return GDParameterMetadata

