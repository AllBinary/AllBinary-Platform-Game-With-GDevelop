--!nonstrict
local JR = require(("../../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata

local GDExpressionMetadata = {}
JR.loaded["org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata"] = GDExpressionMetadata

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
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
        local supplementaryInformation = (function() if (self.parameterFactory_pGDExpressionMetadata:isObject(type) or self.parameterFactory_pGDExpressionMetadata:isBehavior(type)) then return ((function() if (#optionalObjectType == 0) then return self.stringUtil_pGDExpressionMetadata.EMPTY_STRING else return self.extensionNamespace .. optionalObjectType end end)()) else return optionalObjectType end end)()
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

