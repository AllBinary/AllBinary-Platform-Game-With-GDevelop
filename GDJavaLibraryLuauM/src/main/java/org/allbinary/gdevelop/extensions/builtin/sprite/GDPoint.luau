--!nonstrict
local JR = require(("../../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite

local GDPoint = {}
JR.loaded["org.allbinary.gdevelop.extensions.builtin.sprite.GDPoint"] = GDPoint

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local GDProjectStrings = java_lazy("org.allbinary.gdevelop.json.GDProjectStrings")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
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

-- class table GDPoint is declared before the requires
GDPoint.__index = GDPoint
GDPoint.className = "GDPoint"
GDPoint.javaClassName = "org.allbinary.gdevelop.extensions.builtin.sprite.GDPoint"

function GDPoint:_init_fields()
    self.logUtil = LogUtil.getInstance()
    if self.name_f == nil then self.name_f = nil end
    if self.automatic == nil then self.automatic = false end
    if self.x == nil then self.x = 0 end
    if self.y == nil then self.y = 0 end
end


function GDPoint._jinit(self, jsonObject)
    GDPoint._init_fields(self)
        local projectStrings = GDProjectStrings.getInstance()
        self.name_f = jsonObject:getString(projectStrings.NAME)
        local automatic = false
        if jsonObject:has(projectStrings.AUTOMATIC) then
            automatic = jsonObject:getBoolean(projectStrings.AUTOMATIC)
        end
        self.automatic = automatic
        self.x = jsonObject:getInt(projectStrings.X)
        self.y = jsonObject:getInt(projectStrings.Y)
    return self
end

function GDPoint.new(...)
    local self = setmetatable({}, GDPoint)
    GDPoint._jinit(self, ...)
    return self
end

return GDPoint

