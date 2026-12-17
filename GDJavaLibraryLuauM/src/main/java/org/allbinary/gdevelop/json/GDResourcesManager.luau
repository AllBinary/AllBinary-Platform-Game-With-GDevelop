--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDResourcesManager = {}
JR.loaded["org.allbinary.gdevelop.json.GDResourcesManager"] = GDResourcesManager

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local GDResourceFactory = java_lazy("org.allbinary.gdevelop.json.resource.GDResourceFactory")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local JSONArray = java_lazy("org.json.JSONArray")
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

-- class table GDResourcesManager is declared before the requires
GDResourcesManager.__index = GDResourcesManager
GDResourcesManager.className = "GDResourcesManager"
GDResourcesManager.javaClassName = "org.allbinary.gdevelop.json.GDResourcesManager"

function GDResourcesManager:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.RESOURCES_pGDResourcesManager = "GDResources: "
    self.resourceList = BasicArrayListD.new()
end


function GDResourcesManager._jinit(self, jsonObject)
    GDResourcesManager._init_fields(self)
        if jsonObject == JSONObject.NULL_JSONOBJECT then
        else
            local commonStrings = CommonStrings.getInstance()
            local gdProjectStrings = GDProjectStrings.getInstance()
            local resourceFactory = GDResourceFactory.getInstance()
            local conditionJSONArray = jsonObject:getJSONArray(gdProjectStrings.RESOURCES)
            local size = conditionJSONArray:length()
            local nextJSONObject = nil
            for index = 0, size - 1 do
                nextJSONObject = conditionJSONArray:getJSONObject(index)
                self.resourceList:add(resourceFactory:create(nextJSONObject))
            end
            self.logUtil:putF(self.RESOURCES_pGDResourcesManager .. tostring(self.resourceList:size()), self, commonStrings.CONSTRUCTOR)
        end
    return self
end

function GDResourcesManager.new(...)
    local self = setmetatable({}, GDResourcesManager)
    GDResourcesManager._jinit(self, ...)
    return self
end

GDResourcesManager.NULL_GDRESOURCEMANAGER = GDResourcesManager.new(JSONObject.NULL_JSONOBJECT)

return GDResourcesManager

