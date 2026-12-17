-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDGlobals = {}
package.loaded["org.allbinary.game.canvas.GDGlobals"] = GDGlobals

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

local GroupFactory = java_lazy("org.allbinary.game.identification.GroupFactory")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")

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

-- class table GDGlobals is declared before the requires
GDGlobals.__index = GDGlobals
GDGlobals.className = "GDGlobals"
GDGlobals.javaClassName = "org.allbinary.game.canvas.GDGlobals"

function GDGlobals:_init_fields()
    self.nullUtil = NullUtil.getInstance()
    self.arrayUtil = ArrayUtil.getInstance()
    self.groupFactory = GroupFactory.getInstance()
    self.commonStrings = CommonStrings.getInstance()
end

function GDGlobals._jinit(self)
    GDGlobals._init_fields(self)
    return self
end

function GDGlobals.new()
    return GDGlobals._jinit(setmetatable({}, GDGlobals))
end

return GDGlobals

