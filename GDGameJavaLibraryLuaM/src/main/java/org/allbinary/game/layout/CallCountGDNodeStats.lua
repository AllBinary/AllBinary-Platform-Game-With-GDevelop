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

local CallCountGDNodeStats = {}
package.loaded["org.allbinary.game.layout.CallCountGDNodeStats"] = CallCountGDNodeStats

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
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) > 0 then
        for index = 1, size do array[index] = java_new_array(default, ...) end
    else
        for index = 1, size do array[index] = default end
    end
    return array
end

-- JNI element code (I, J, S, B, F, D) of a primitive array for the overload type dispatch
local function java_typed_array(code, array)
    array.jt = code
    return array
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

-- class table CallCountGDNodeStats is declared before the requires
CallCountGDNodeStats.__index = CallCountGDNodeStats
CallCountGDNodeStats.className = "CallCountGDNodeStats"
CallCountGDNodeStats.javaClassName = "org.allbinary.game.layout.CallCountGDNodeStats"

function CallCountGDNodeStats:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.TOTAL_CALLS_pCallCountGDNodeStats = "total calls: "
    self.SIZE_pCallCountGDNodeStats = 16
    self.totalCalls_pCallCountGDNodeStats = java_new_array(0, self.SIZE_pCallCountGDNodeStats, 15000)
end

function CallCountGDNodeStats._jinit(self)
    CallCountGDNodeStats._init_fields(self)
    return self
end

function CallCountGDNodeStats.new()
    return CallCountGDNodeStats._jinit(setmetatable({}, CallCountGDNodeStats))
end


function CallCountGDNodeStats:reset()
        for index2 = 0, self.SIZE_pCallCountGDNodeStats - 1 do
            for index = 0, 15000 - 1 do
                self.totalCalls_pCallCountGDNodeStats[index2 + 1][index + 1] = 0
            end
        end
end


function CallCountGDNodeStats:push(index, name)
        self.totalCalls_pCallCountGDNodeStats[index + 1][name + 1] = self.totalCalls_pCallCountGDNodeStats[index + 1][name + 1] + 1
end


function CallCountGDNodeStats:log(stringBuilder)
        local commonStrings = CommonStrings.getInstance()
        local commonSeps = CommonSeps.getInstance()
        stringBuilder:delete(0, stringBuilder:length())
        stringBuilder:append(self.TOTAL_CALLS_pCallCountGDNodeStats)
        for index = 0, self.SIZE_pCallCountGDNodeStats - 1 do
            for index2 = 0, 15000 - 1 do
                if self.totalCalls_pCallCountGDNodeStats[index + 1][index2 + 1] > 20 then
                    stringBuilder:appendint(index)
                    stringBuilder:append(commonSeps.COLON)
                    stringBuilder:appendint(index2)
                    stringBuilder:append(commonSeps.COLON)
                    stringBuilder:appendlong(java_int(self.totalCalls_pCallCountGDNodeStats[index + 1][index2 + 1]))
                end
            end
        end
        stringBuilder:append(commonSeps.NEW_LINE)
        if stringBuilder:length() > #self.TOTAL_CALLS_pCallCountGDNodeStats + 1 then
            self.logUtil:putF(tostring(stringBuilder), self, commonStrings.PROCESS)
        end
end

return CallCountGDNodeStats

