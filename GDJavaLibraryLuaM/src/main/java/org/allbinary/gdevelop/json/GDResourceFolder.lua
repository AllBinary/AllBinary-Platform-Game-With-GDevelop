-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDResourceFolder = {}
package.loaded["org.allbinary.gdevelop.json.GDResourceFolder"] = GDResourceFolder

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

-- class table GDResourceFolder is declared before the requires
GDResourceFolder.__index = GDResourceFolder
GDResourceFolder.className = "GDResourceFolder"
GDResourceFolder.javaClassName = "org.allbinary.gdevelop.json.GDResourceFolder"

function GDResourceFolder:_init_fields()
    self.logUtil = LogUtil.getInstance()
    if self.name_f == nil then self.name_f = nil end
    self.resourceList = BasicArrayListD.new()
end


function GDResourceFolder._jinit(self, jsonObject)
    GDResourceFolder._init_fields(self)
        local gdProjectStrings = GDProjectStrings.getInstance()
        self.name_f = jsonObject:getString(gdProjectStrings.NAME)
        local jsonArray = jsonObject:getJSONArray(gdProjectStrings.RESOURCES)
        local size = jsonArray:length()
        local nextJSONObject = nil
        for index = 0, size - 1 do
            nextJSONObject = jsonArray:getJSONObject(index)
            self.resourceList:add(nextJSONObject:getString(gdProjectStrings.NAME))
        end
        local commonStrings = CommonStrings.getInstance()
        self.logUtil:putF(GDResourceFolder.RESOURCES + self.resourceList:size(), self, commonStrings.CONSTRUCTOR)
    return self
end

function GDResourceFolder.new(...)
    local self = setmetatable({}, GDResourceFolder)
    GDResourceFolder._jinit(self, ...)
    return self
end

GDResourceFolder.RESOURCES = "Resources: "

return GDResourceFolder

