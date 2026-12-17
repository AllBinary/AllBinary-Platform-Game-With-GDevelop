-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
-- package org.allbinary.game.layout

local GDStrings = {}
package.loaded["org.allbinary.game.layout.GDStrings"] = GDStrings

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

-- class table GDStrings is declared before the requires
GDStrings.__index = GDStrings
GDStrings.className = "GDStrings"
GDStrings.javaClassName = "org.allbinary.game.layout.GDStrings"

function GDStrings:_init_fields()
    self.CANVAS_NEW = "Canvas is to new to process this action: "
    self.SCENE_NEW = "Scene is to new to process this action: "
    self.LONG_RUNNING_WHILE_LOOP = " Long Running While Loop: "
end

function GDStrings._jinit(self)
    GDStrings._init_fields(self)
    return self
end

function GDStrings.new()
    return GDStrings._jinit(setmetatable({}, GDStrings))
end


function GDStrings.getInstance()
        return GDStrings.instance_f
end

GDStrings.instance_f = GDStrings.new()

return GDStrings

