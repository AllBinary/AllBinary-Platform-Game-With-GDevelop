--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.project

local GDProjectBehavior = {}
JR.loaded["org.allbinary.gdevelop.project.GDProjectBehavior"] = GDProjectBehavior

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")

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

-- class table GDProjectBehavior is declared before the requires
GDProjectBehavior.__index = GDProjectBehavior
GDProjectBehavior.className = "GDProjectBehavior"
GDProjectBehavior.javaClassName = "org.allbinary.gdevelop.project.GDProjectBehavior"

function GDProjectBehavior:_init_fields()
    if self.type == nil then self.type = nil end
end


function GDProjectBehavior._jinit(self, type)
    GDProjectBehavior._init_fields(self)
        self.type = type
    return self
end

function GDProjectBehavior.new(...)
    local self = setmetatable({}, GDProjectBehavior)
    GDProjectBehavior._jinit(self, ...)
    return self
end

GDProjectBehavior.NULL_GDBEHAVIOR = GDProjectBehavior.new(StringUtil.getInstance().NULL_STRING)

return GDProjectBehavior

