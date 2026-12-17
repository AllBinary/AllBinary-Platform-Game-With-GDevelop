-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata

local GDInstructionMetadata = {}
package.loaded["org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata"] = GDInstructionMetadata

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

local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local GDExtraInformation = java_lazy("org.allbinary.gdevelop.extensions.builtin.metadata.GDExtraInformation")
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

-- class table GDInstructionMetadata is declared before the requires
GDInstructionMetadata.__index = GDInstructionMetadata
GDInstructionMetadata.className = "GDInstructionMetadata"
GDInstructionMetadata.javaClassName = "org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata"

function GDInstructionMetadata:_init_fields()
    self.parameterFactory_pGDInstructionMetadata = GDParameterFactory.getInstance()
    self.commonSeps_pGDInstructionMetadata = CommonSeps.getInstance()
    self.stringUtil_pGDInstructionMetadata = StringUtil.getInstance()
    if self.name_f == nil then self.name_f = nil end
    if self.fullname == nil then self.fullname = nil end
    if self.description == nil then self.description = nil end
    if self.sentence == nil then self.sentence = nil end
    if self.group == nil then self.group = nil end
    if self.icon == nil then self.icon = nil end
    if self.smallIcon == nil then self.smallIcon = nil end
    if self.extensionNamespace == nil then self.extensionNamespace = nil end
    if self.helpPath == nil then self.helpPath = nil end
    if self.canHaveSubInstructions == nil then self.canHaveSubInstructions = false end
    if self.isPrivate == nil then self.isPrivate = false end
    if self.objectInstruction == nil then self.objectInstruction = false end
    if self.behaviorInstruction == nil then self.behaviorInstruction = false end
    self.codeExtraInformation = GDExtraInformation.new()
    self.parameterList = BasicArrayListD.new()
    if self.hidden == nil then self.hidden = false end
    self.usageComplexity = 5
end


function GDInstructionMetadata._jinit(self, extensionNamespace, name, fullname, description, sentence, group, icon, smallIcon)
    GDInstructionMetadata._init_fields(self)
        self.extensionNamespace = extensionNamespace
        self.name_f = name
        self.fullname = fullname
        self.description = description
        self.sentence = sentence
        self.group = group
        self.icon = icon
        self.smallIcon = smallIcon
        self.helpPath = self.stringUtil_pGDInstructionMetadata.EMPTY_STRING
        self.canHaveSubInstructions = false
        self.hidden = false
        self.isPrivate = false
        self.objectInstruction = false
        self.behaviorInstruction = false
    return self
end

function GDInstructionMetadata.new(...)
    local self = setmetatable({}, GDInstructionMetadata)
    GDInstructionMetadata._jinit(self, ...)
    return self
end


function GDInstructionMetadata:addParameter(type, description, optionalObjectType, parameterIsOptional)
        local supplementaryInformation = (function() if (self.parameterFactory_pGDInstructionMetadata:isObject(type) or self.parameterFactory_pGDInstructionMetadata:isBehavior(type)) then return ((function() if (#optionalObjectType == 0) then return self.stringUtil_pGDInstructionMetadata.EMPTY_STRING else return require("allbinary_java").to_string(self.extensionNamespace) .. require("allbinary_java").to_string(optionalObjectType) end end)()) else return optionalObjectType end end)()
        local parameterMetadata = GDParameterMetadata.new(type, supplementaryInformation, parameterIsOptional, description, false)
        self.parameterList:add(parameterMetadata)
        return self
end


function GDInstructionMetadata:addCodeOnlyParameter(type, supplementaryInformation)
        local parameterMetadata = GDParameterMetadata.new(type, supplementaryInformation, false, self.stringUtil_pGDInstructionMetadata.EMPTY_STRING, false)
        self.parameterList:add(parameterMetadata)
        return self
end


function GDInstructionMetadata:useStandardRelationalOperatorParameters(type)
        self.codeExtraInformation:setManipulatedType(type)
        self:addParameter(self.parameterFactory_pGDInstructionMetadata.RELATIONAL_OPERATOR, "Sign of the test", StringUtil.getInstance().NULL_STRING, false)
        self:addParameter((function() if rawequal(type, self.parameterFactory_pGDInstructionMetadata.NUMBER) then return self.parameterFactory_pGDInstructionMetadata.EXPRESSION else return type end end)(), "Value to compare", StringUtil.getInstance().NULL_STRING, false)
        local operatorParamIndex = self.parameterList:size() - 2
        local valueParamIndex = self.parameterList:size() - 1
        if self.objectInstruction or self.behaviorInstruction then
            local stringBuilder = require("java.lang.StringBuilder").new()
            stringBuilder:append(self.sentence)
            stringBuilder:append(GDInstructionMetadata._OF_PARAM0_)
            stringBuilder:append(GDInstructionMetadata._PARAM)
            stringBuilder:append(operatorParamIndex)
            stringBuilder:append(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            stringBuilder:append(self.commonSeps_pGDInstructionMetadata.SPACE)
            stringBuilder:append(GDInstructionMetadata._PARAM)
            stringBuilder:append(valueParamIndex)
            stringBuilder:append(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            self.sentence = tostring(stringBuilder)
        else
            local stringBuilder = require("java.lang.StringBuilder").new()
            stringBuilder:append(self.sentence)
            stringBuilder:append(self.commonSeps_pGDInstructionMetadata.SPACE)
            stringBuilder:append(GDInstructionMetadata._PARAM)
            stringBuilder:append(operatorParamIndex)
            stringBuilder:append(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            stringBuilder:append(self.commonSeps_pGDInstructionMetadata.SPACE)
            stringBuilder:append(GDInstructionMetadata._PARAM)
            stringBuilder:append(valueParamIndex)
            stringBuilder:append(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            self.sentence = tostring(stringBuilder)
        end
        return self
end


function GDInstructionMetadata:setParameterLongDescription(longDescription)
        if self.parameterList:size() > 0 then
            local gdParameterMetadata = self.parameterList:get(self.parameterList:size() - 1)
            gdParameterMetadata:setLongDescription(longDescription)
        end
        return self
end


function GDInstructionMetadata:setDefaultValue(defaultValue)
        if self.parameterList:size() > 0 then
            local gdParameterMetadata = self.parameterList:get(self.parameterList:size() - 1)
            gdParameterMetadata:setDefaultValue(defaultValue)
        end
        return self
end


function GDInstructionMetadata:setHidden()
        self.hidden = true
        return self
end


function GDInstructionMetadata:useStandardOperatorParameters(type)
        self.codeExtraInformation:setManipulatedType(type)
        self:addParameter(self.parameterFactory_pGDInstructionMetadata.OPERATOR, "Modification's sign", StringUtil.getInstance().NULL_STRING, false)
        self:addParameter((function() if rawequal(type, self.parameterFactory_pGDInstructionMetadata.NUMBER) then return self.parameterFactory_pGDInstructionMetadata.EXPRESSION else return type end end)(), "Value", StringUtil.getInstance().NULL_STRING, false)
        local operatorParamIndex = self.parameterList:size() - 2
        local valueParamIndex = self.parameterList:size() - 1
        if self.objectInstruction or self.behaviorInstruction then
            local stringBuilder = require("java.lang.StringBuilder").new()
            stringBuilder:append("Change ")
            stringBuilder:append(self.sentence)
            stringBuilder:append(" of _PARAM0_: ")
            stringBuilder:append(GDInstructionMetadata._PARAM)
            stringBuilder:append(operatorParamIndex)
            stringBuilder:append(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            stringBuilder:append(self.commonSeps_pGDInstructionMetadata.SPACE)
            stringBuilder:append(GDInstructionMetadata._PARAM)
            stringBuilder:append(valueParamIndex)
            stringBuilder:append(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            self.sentence = tostring(stringBuilder)
        else
            local stringBuilder = require("java.lang.StringBuilder").new()
            stringBuilder:append("Change ")
            stringBuilder:append(self.sentence)
            stringBuilder:append(": ")
            stringBuilder:append(GDInstructionMetadata._PARAM)
            stringBuilder:append(operatorParamIndex)
            stringBuilder:append(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            stringBuilder:append(self.commonSeps_pGDInstructionMetadata.SPACE)
            stringBuilder:append(GDInstructionMetadata._PARAM)
            stringBuilder:append(valueParamIndex)
            stringBuilder:append(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            self.sentence = tostring(stringBuilder)
        end
        return self
end


function GDInstructionMetadata:markAsSimple()
        self.usageComplexity = 2
        return self
end


function GDInstructionMetadata:markAsAdvanced()
        self.usageComplexity = 7
        return self
end


function GDInstructionMetadata:markAsComplex()
        self.usageComplexity = 9
        return self
end

GDInstructionMetadata._PARAM = "_PARAM"
GDInstructionMetadata._OF_PARAM0_ = " of _PARAM0_ "

return GDInstructionMetadata

