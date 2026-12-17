-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata

local GDMultipleInstructionMetadata = {}
package.loaded["org.allbinary.gdevelop.extensions.builtin.metadata.GDMultipleInstructionMetadata"] = GDMultipleInstructionMetadata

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

local GDExpressionMetadata = java_lazy("org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata")
local GDInstructionMetadata = java_lazy("org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata")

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

-- class table GDMultipleInstructionMetadata is declared before the requires
GDMultipleInstructionMetadata.__index = GDMultipleInstructionMetadata
GDMultipleInstructionMetadata.className = "GDMultipleInstructionMetadata"
GDMultipleInstructionMetadata.javaClassName = "org.allbinary.gdevelop.extensions.builtin.metadata.GDMultipleInstructionMetadata"

function GDMultipleInstructionMetadata:_init_fields()
    if self.expression == nil then self.expression = nil end
    if self.conditionInstructionMetadata == nil then self.conditionInstructionMetadata = nil end
    if self.actionInstructionMetadata == nil then self.actionInstructionMetadata = nil end
end


function GDMultipleInstructionMetadata._jinit(self, expression, conditionInstructionMetadata, actionInstructionMetadata)
    GDMultipleInstructionMetadata._init_fields(self)
        self.expression = expression
        self.conditionInstructionMetadata = conditionInstructionMetadata
        self.actionInstructionMetadata = actionInstructionMetadata
    return self
end

function GDMultipleInstructionMetadata.new(...)
    local self = setmetatable({}, GDMultipleInstructionMetadata)
    GDMultipleInstructionMetadata._jinit(self, ...)
    return self
end


function GDMultipleInstructionMetadata:addParameter(type, label, optionalObjectType, parameterIsOptional)
        self.expression:addParameter(type, label, optionalObjectType, parameterIsOptional)
        self.conditionInstructionMetadata:addParameter(type, label, optionalObjectType, parameterIsOptional)
        self.actionInstructionMetadata:addParameter(type, label, optionalObjectType, parameterIsOptional)
        return self
end


function GDMultipleInstructionMetadata:useStandardParameters(type)
        self.conditionInstructionMetadata:useStandardRelationalOperatorParameters(type)
        self.actionInstructionMetadata:useStandardOperatorParameters(type)
        return self
end

return GDMultipleInstructionMetadata

