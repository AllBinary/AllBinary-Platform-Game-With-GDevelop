-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.resource

local GDResource = {}
package.loaded["org.allbinary.gdevelop.json.resource.GDResource"] = GDResource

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

local GDProjectStrings = java_lazy("org.allbinary.gdevelop.json.GDProjectStrings")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local JSONObject = java_lazy("org.json.JSONObject")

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

-- class table GDResource is declared before the requires
GDResource.__index = GDResource
GDResource.className = "GDResource"
GDResource.javaClassName = "org.allbinary.gdevelop.json.resource.GDResource"

function GDResource:_init_fields()
    if self.kind == nil then self.kind = nil end
    if self.name_f == nil then self.name_f = nil end
    if self.metadata == nil then self.metadata = nil end
    if self.originName == nil then self.originName = nil end
    if self.originIdentifier == nil then self.originIdentifier = nil end
    if self.userAdded == nil then self.userAdded = false end
    if self.fileAsString == nil then self.fileAsString = nil end
end


function GDResource._jinit(self, kind, jsonObject)
    GDResource._init_fields(self)
        local gdProjectStrings = GDProjectStrings.getInstance()
        self.kind = kind
        self.name_f = jsonObject:getString(gdProjectStrings.NAME)
        self.metadata = jsonObject:getString(gdProjectStrings.METADATA)
        self.userAdded = jsonObject:getBoolean(gdProjectStrings.USER_ADDED)
        if jsonObject:has(gdProjectStrings.ORIGIN) then
            local originJSONObject = jsonObject:getJSONObject(gdProjectStrings.ORIGIN)
            self.originName = originJSONObject:getString(gdProjectStrings.NAME)
            self.originIdentifier = originJSONObject:getString(gdProjectStrings.IDENTIFIER)
        else
            self.originName = StringUtil.getInstance().NULL_STRING
            self.originIdentifier = StringUtil.getInstance().NULL_STRING
        end
        self.fileAsString = jsonObject:getString(gdProjectStrings.FILE)
    return self
end

function GDResource.new(...)
    local self = setmetatable({}, GDResource)
    GDResource._jinit(self, ...)
    return self
end

return GDResource

