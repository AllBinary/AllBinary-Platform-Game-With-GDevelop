-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata

local GDBehaviorMetadata = {}
package.loaded["org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata"] = GDBehaviorMetadata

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

local GDPlatformExtension = java_lazy("org.allbinary.gdevelop.extensions.GDPlatformExtension")
local GDProjectBehavior = java_lazy("org.allbinary.gdevelop.project.GDProjectBehavior")
local GDProjectBehaviorsSharedData = java_lazy("org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local ABHashMap = java_lazy("org.allbinary.util.ABHashMap")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local GDExpressionMetadata = java_lazy("org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata")
local GDInstructionMetadata = java_lazy("org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata")
local GDMultipleInstructionMetadata = java_lazy("org.allbinary.gdevelop.extensions.builtin.metadata.GDMultipleInstructionMetadata")
local GDParameterFactory = java_lazy("org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory")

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

-- class table GDBehaviorMetadata is declared before the requires
GDBehaviorMetadata.__index = GDBehaviorMetadata
GDBehaviorMetadata.className = "GDBehaviorMetadata"
GDBehaviorMetadata.javaClassName = "org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata"

function GDBehaviorMetadata:_init_fields()
    self.commonSeps_pGDBehaviorMetadata = CommonSeps.getInstance()
    self.parameterFactory_pGDBehaviorMetadata = GDParameterFactory.getInstance()
    if self.extensionNamespace == nil then self.extensionNamespace = nil end
    if self.aname == nil then self.aname = nil end
    if self.fullname == nil then self.fullname = nil end
    if self.defaultName == nil then self.defaultName = nil end
    if self.description == nil then self.description = nil end
    if self.group == nil then self.group = nil end
    if self.icon24x24 == nil then self.icon24x24 = nil end
    if self.className == nil then self.className = nil end
    if self.behavior == nil then self.behavior = nil end
    if self.behaviorsSharedData == nil then self.behaviorsSharedData = nil end
    self.conditionInstructionMetadataList = BasicArrayListD.new()
    self.actionInstructionMetadataList = BasicArrayListD.new()
    self.nameToConditionInstructionMetadataMap_pGDBehaviorMetadata = ABHashMap.new()
    self.nameToActionInstructionMetadataMap_pGDBehaviorMetadata = ABHashMap.new()
    self.nameToExpressionMetadataMap_pGDBehaviorMetadata = ABHashMap.new()
    self.nameToStrExpressionMetadataMap_pGDBehaviorMetadata = ABHashMap.new()
end


function GDBehaviorMetadata._jinit(self, extensionNamespace, name, fullname, defaultName, description, group, icon24x24, className, behavior, behaviorsSharedData)
    GDBehaviorMetadata._init_fields(self)
        self.extensionNamespace = extensionNamespace
        self.aname = name
        self.fullname = fullname
        self.defaultName = defaultName
        self.description = description
        self.group = group
        self.icon24x24 = icon24x24
        self.className = className
        self.behavior = behavior
        self.behaviorsSharedData = behaviorsSharedData
    return self
end

function GDBehaviorMetadata.new(...)
    local self = setmetatable({}, GDBehaviorMetadata)
    GDBehaviorMetadata._jinit(self, ...)
    return self
end


function GDBehaviorMetadata:addCondition(name, fullname, description, sentence, group, icon, smallicon)
        local nameWithNamespace = (function() if (#self.extensionNamespace == 0) then return name else return require("allbinary_java").to_string(self.extensionNamespace) .. require("allbinary_java").to_string(name) end end)()
        local instructionMetadata = GDInstructionMetadata.new(self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        self.conditionInstructionMetadataList:add(instructionMetadata)
        return instructionMetadata
end


function GDBehaviorMetadata:addAction(name, fullname, description, sentence, group, icon, smallicon)
        local nameWithNamespace = (function() if (#self.extensionNamespace == 0) then return name else return require("allbinary_java").to_string(self.extensionNamespace) .. require("allbinary_java").to_string(name) end end)()
        local instructionMetadata = GDInstructionMetadata.new(self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        self.actionInstructionMetadataList:add(instructionMetadata)
        return instructionMetadata
end


function GDBehaviorMetadata:addScopedCondition(name, fullname, description, sentence, group, icon, smallicon)
        local nameWithNamespace = tostring(require("java.lang.StringBuilder").new():append(self:getName()):append(GDPlatformExtension.getInstance().NAMESPACE_SEP):append(name))
        local instructionMetadata = GDInstructionMetadata.new(self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        self.nameToConditionInstructionMetadataMap_pGDBehaviorMetadata:put(nameWithNamespace, instructionMetadata)
        return instructionMetadata
end


function GDBehaviorMetadata:addScopedAction(name, fullname, description, sentence, group, icon, smallicon)
        local nameWithNamespace = tostring(require("java.lang.StringBuilder").new():append(self:getName()):append(GDPlatformExtension.getInstance().NAMESPACE_SEP):append(name))
        local instructionMetadata = GDInstructionMetadata.new(self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        self.nameToActionInstructionMetadataMap_pGDBehaviorMetadata:put(nameWithNamespace, instructionMetadata)
        return instructionMetadata
end


function GDBehaviorMetadata:addExpression(name, fullname, description, group, smallicon)
        local expressionMetadata = GDExpressionMetadata.new(self.parameterFactory_pGDBehaviorMetadata.NUMBER, self.extensionNamespace, name, fullname, description, group, smallicon)
        self.nameToExpressionMetadataMap_pGDBehaviorMetadata:put(name, expressionMetadata)
        return expressionMetadata
end


function GDBehaviorMetadata:addStrExpression(name, fullname, description, group, smallicon)
        local expressionMetadata = GDExpressionMetadata.new(self.parameterFactory_pGDBehaviorMetadata.STRING, self.extensionNamespace, name, fullname, description, group, smallicon)
        self.nameToStrExpressionMetadataMap_pGDBehaviorMetadata:put(name, expressionMetadata)
        return expressionMetadata
end


function GDBehaviorMetadata:addExpressionAndConditionAndAction(type, name, fullname, descriptionSubject, sentenceName, group, icon)
        local expression = (function() if (rawequal(type, self.parameterFactory_pGDBehaviorMetadata.NUMBER)) then return self:addExpression(name, fullname, tostring(require("java.lang.StringBuilder").new():append(GDBehaviorMetadata.RETURN_):append(descriptionSubject):append(self.commonSeps_pGDBehaviorMetadata.PERIOD)), group, icon) else return self:addStrExpression(name, fullname, tostring(require("java.lang.StringBuilder").new():append(GDBehaviorMetadata.RETURN_):append(descriptionSubject):append(self.commonSeps_pGDBehaviorMetadata.PERIOD)), group, icon) end end)()
        local conditionInstructionMetadata = self:addScopedCondition(name, fullname, tostring(require("java.lang.StringBuilder").new():append(GDBehaviorMetadata.COMPARE_):append(descriptionSubject):append(self.commonSeps_pGDBehaviorMetadata.PERIOD)), sentenceName, group, icon, icon)
        local actionInstructionMetadata = self:addScopedAction(require("allbinary_java").to_string("Set") .. require("allbinary_java").to_string(name), fullname, tostring(require("java.lang.StringBuilder").new():append(GDBehaviorMetadata.COMPARE_):append(descriptionSubject):append(self.commonSeps_pGDBehaviorMetadata.PERIOD)), sentenceName, group, icon, icon)
        return GDMultipleInstructionMetadata.new(expression, conditionInstructionMetadata, actionInstructionMetadata)
end


function GDBehaviorMetadata:getName()
        return self.behavior.type
end

GDBehaviorMetadata.RETURN_ = "Return "
GDBehaviorMetadata.COMPARE_ = "Compare "

return GDBehaviorMetadata

