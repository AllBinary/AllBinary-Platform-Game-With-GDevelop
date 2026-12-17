-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata

local GDExpressionMetadata = {}
package.loaded["org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata"] = GDExpressionMetadata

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
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local GDParameterFactory = java_lazy("org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory")
local GDParameterMetadata = java_lazy("org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata")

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

-- class table GDExpressionMetadata is declared before the requires
GDExpressionMetadata.__index = GDExpressionMetadata
GDExpressionMetadata.className = "GDExpressionMetadata"
GDExpressionMetadata.javaClassName = "org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata"

function GDExpressionMetadata:_init_fields()
    self.stringUtil_pGDExpressionMetadata = StringUtil.getInstance()
    self.parameterFactory_pGDExpressionMetadata = GDParameterFactory.getInstance()
    if self.returnType == nil then self.returnType = nil end
    if self.fullname == nil then self.fullname = nil end
    if self.description == nil then self.description = nil end
    if self.group == nil then self.group = nil end
    if self.smallIconFilename == nil then self.smallIconFilename = nil end
    if self.extensionNamespace == nil then self.extensionNamespace = nil end
    if self.isPrivate == nil then self.isPrivate = false end
    self.parameterMetadataList = BasicArrayListD.new()
    if self.shown == nil then self.shown = false end
    self.helpPath = StringUtil.getInstance().EMPTY_STRING
end


function GDExpressionMetadata._jinit(self, returnType, extensionNamespace, name, fullname, description, group, smallicon)
    GDExpressionMetadata._init_fields(self)
        self.returnType = returnType
        self.extensionNamespace = extensionNamespace
        self.fullname = fullname
        self.description = description
        self.group = group
        self.shown = true
        self.smallIconFilename = smallicon
        self.isPrivate = false
    return self
end

function GDExpressionMetadata.new(...)
    local self = setmetatable({}, GDExpressionMetadata)
    GDExpressionMetadata._jinit(self, ...)
    return self
end


function GDExpressionMetadata:addParameter(type, description, optionalObjectType, parameterIsOptional)
        local supplementaryInformation = (function() if (self.parameterFactory_pGDExpressionMetadata:isObject(type) or self.parameterFactory_pGDExpressionMetadata:isBehavior(type)) then return ((function() if (#optionalObjectType == 0) then return self.stringUtil_pGDExpressionMetadata.EMPTY_STRING else return require("allbinary_java").to_string(self.extensionNamespace) .. require("allbinary_java").to_string(optionalObjectType) end end)()) else return optionalObjectType end end)()
        local parameterMetadata = GDParameterMetadata.new(type, supplementaryInformation, parameterIsOptional, description, false)
        self.parameterMetadataList:add(parameterMetadata)
        return self
end


function GDExpressionMetadata:addCodeOnlyParameter(type, supplementaryInformation)
        local parameterMetadata = GDParameterMetadata.new(type, supplementaryInformation, false, self.stringUtil_pGDExpressionMetadata.EMPTY_STRING, true)
        self.parameterMetadataList:add(parameterMetadata)
        return self
end


function GDExpressionMetadata:setHidden()
        self.shown = false
        return self
end

return GDExpressionMetadata

