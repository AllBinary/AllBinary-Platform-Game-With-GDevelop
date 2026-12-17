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
-- package org.allbinary.game.layout

local GDNodes = {}
package.loaded["org.allbinary.game.layout.GDNodes"] = GDNodes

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

local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local NullRunnable = java_lazy("org.allbinary.thread.NullRunnable")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")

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

-- class table GDNodes is declared before the requires
GDNodes.__index = GDNodes
GDNodes.className = "GDNodes"
GDNodes.javaClassName = "org.allbinary.game.layout.GDNodes"

function GDNodes:_init_fields()
    self.runnableList = BasicArrayListD.new()
end

function GDNodes._jinit(self)
    GDNodes._init_fields(self)
    return self
end

function GDNodes.new()
    return GDNodes._jinit(setmetatable({}, GDNodes))
end


function GDNodes:process()
        local gdNode = nil
        local size2 = self.runnableList:size()
        for index = 0, size2 - 1 do
            gdNode = self.runnableList:get(index)
            gdNode.currentRunnable:run()
        end
end


function GDNodes:clear()
        local gdNode = nil
        local size2 = self.runnableList:size()
        for index = 0, size2 - 1 do
            gdNode = self.runnableList:get(index)
            gdNode.currentRunnable = NullRunnable.getInstance()
        end
end

return GDNodes

