--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDCamera = {}
JR.loaded["org.allbinary.gdevelop.json.GDCamera"] = GDCamera

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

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

-- class table GDCamera is declared before the requires
GDCamera.__index = GDCamera
GDCamera.className = "GDCamera"
GDCamera.javaClassName = "org.allbinary.gdevelop.json.GDCamera"

function GDCamera:_init_fields()
    if self.defaultSize == nil then self.defaultSize = false end
    if self.defaultViewport == nil then self.defaultViewport = false end
    if self.x1 == nil then self.x1 = 0.0 end
    if self.y1 == nil then self.y1 = 0.0 end
    if self.x2 == nil then self.x2 = 0.0 end
    if self.y2 == nil then self.y2 = 0.0 end
    if self.width == nil then self.width = 0.0 end
    if self.height == nil then self.height = 0.0 end
end


function GDCamera._jinit(self, jsonObject)
    GDCamera._init_fields(self)
        local gdProjectStrings = GDProjectStrings.getInstance()
        self.defaultSize = jsonObject:getBoolean(gdProjectStrings.DEFAULT_SIZE)
        self.defaultViewport = jsonObject:getBoolean(gdProjectStrings.DEFAULT_VIEWPORT)
        self.width = jsonObject:getDouble(gdProjectStrings.WIDTH)
        self.height = jsonObject:getDouble(gdProjectStrings.HEIGHT)
        self.x1 = jsonObject:getDouble(gdProjectStrings.VIEWPORT_LEFT)
        self.y1 = jsonObject:getDouble(gdProjectStrings.VIEWPORT_TOP)
        self.x2 = jsonObject:getDouble(gdProjectStrings.VIEWPORT_RIGHT)
        self.y2 = jsonObject:getDouble(gdProjectStrings.VIEWPORT_BOTTOM)
    return self
end

function GDCamera.new(...)
    local self = setmetatable({}, GDCamera)
    GDCamera._jinit(self, ...)
    return self
end

return GDCamera

