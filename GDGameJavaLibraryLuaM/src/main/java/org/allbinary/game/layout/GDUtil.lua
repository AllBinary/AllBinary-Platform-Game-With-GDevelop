-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2026 AllBinary 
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

local GDUtil = {}
package.loaded["org.allbinary.game.layout.GDUtil"] = GDUtil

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

local GameGlobalsFactory = java_lazy("org.allbinary.canvas.GameGlobalsFactory")
local GDStructure = java_lazy("org.allbinary.game.configuration.persistance.GDStructure")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth > 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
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

-- class table GDUtil is declared before the requires
GDUtil.__index = GDUtil
GDUtil.className = "GDUtil"
GDUtil.javaClassName = "org.allbinary.game.layout.GDUtil"

function GDUtil:_init_fields()
    self.commonSeps_pGDUtil = CommonSeps.getInstance()
    self.smallIntegerSingletonFactory_pGDUtil = SmallIntegerSingletonFactory.getInstance()
    self.randomFactory_pGDUtil = MyRandomFactory.getInstance()
    self.gameGlobalsFactory_pGDUtil = GameGlobalsFactory.getInstance()
    self.gameTickDisplayInfoSingleton_pGDUtil = GameTickDisplayInfoSingleton.getInstance()
    self.globalsGameTickTimeDelayHelper = GameTickTimeDelayHelper.new(require("java.lang.System").currentTimeMillis())
    self.fStringMaker_pGDUtil = StringMaker.new()
end

function GDUtil._jinit(self)
    GDUtil._init_fields(self)
    return self
end

function GDUtil.new()
    return GDUtil._jinit(setmetatable({}, GDUtil))
end


function GDUtil.getInstance()
        return GDUtil.instance_f
end


function GDUtil:TimeDelta()
        return self.globalsGameTickTimeDelayHelper.timeDelta * .001
end


function GDUtil:SceneWindowWidth()
        return self.gameTickDisplayInfoSingleton_pGDUtil:getLastWidth()
end


function GDUtil:SceneWindowHeight()
        return self.gameTickDisplayInfoSingleton_pGDUtil:getLastHeight()
end


function GDUtil:Random_j1_1(range)
        return self.randomFactory_pGDUtil:getAbsoluteNextInt(range + 1)
end


function GDUtil:Random_j1_2(range)
        return ((self.randomFactory_pGDUtil:getAbsoluteNextInt(java_int((range * 1000.0))) + 0.0)) / 1000.0
end
function GDUtil:Random(...)
    local count = select("#", ...)
    if count == 1 then return self:Random_j1(...) end
    error("No method Random takes " .. count .. " arguments")
end
GDUtil.Random__jdispatcher = GDUtil.Random
function GDUtil:Random_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDUtil.Random_j1_1(self, ...) end
    return GDUtil.Random_j1_2(self, ...)
end


function GDUtil:RandomFloatInRange_j2_1(min, max)
        local next = (max - min)
        local nextF = next * 1000.0
        local nextI = math.floor(nextF + 0.5)
        local random = self.randomFactory_pGDUtil:getAbsoluteNextInt(nextI)
        local randomF = (random + 0.0)
        local result = min + (randomF / 1000.0)
        return result
end


function GDUtil:RandomFloatInRange_j2_2(min, max)
        local nextF = (max - min) * 1000.0
        local nextI = math.floor(nextF + 0.5)
        local random = self.randomFactory_pGDUtil:getAbsoluteNextInt(nextI)
        local randomF = (random + 0.0)
        local result = min + (randomF / 1000.0)
        return result
end
function GDUtil:RandomFloatInRange(...)
    local count = select("#", ...)
    if count == 2 then return self:RandomFloatInRange_j2(...) end
    error("No method RandomFloatInRange takes " .. count .. " arguments")
end
GDUtil.RandomFloatInRange__jdispatcher = GDUtil.RandomFloatInRange
function GDUtil:RandomFloatInRange_j2(...)
    local java_a1, java_a2 = ...
    if true and type(java_a1) == "number" and type(java_a2) == "number" then return GDUtil.RandomFloatInRange_j2_1(self, ...) end
    return GDUtil.RandomFloatInRange_j2_2(self, ...)
end


function GDUtil:Variable_j1_1(value)
        return value
end


function GDUtil:Variable_j1_2(value)
        return value
end


function GDUtil:Variable_j1_3(value)
        return value
end


function GDUtil:Variable_j1_4(value)
        return value
end
function GDUtil:Variable(...)
    local count = select("#", ...)
    if count == 1 then return self:Variable_j1(...) end
    error("No method Variable takes " .. count .. " arguments")
end
GDUtil.Variable__jdispatcher = GDUtil.Variable
function GDUtil:Variable_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDUtil.Variable_j1_1(self, ...) end
    if true and (java_a1 == nil or type(java_a1) == "string") then return GDUtil.Variable_j1_4(self, ...) end
    if true and type(java_a1) == "number" then return GDUtil.Variable_j1_2(self, ...) end
    return GDUtil.Variable_j1_3(self, ...)
end


function GDUtil:VariableString_j1_1(string_)
        return string_
end


function GDUtil:VariableString_j1_2(anyType)
        return tostring(anyType)
end


function GDUtil:VariableString_j1_3(value)
        return value
end
function GDUtil:VariableString(...)
    local count = select("#", ...)
    if count == 1 then return self:VariableString_j1(...) end
    error("No method VariableString takes " .. count .. " arguments")
end
GDUtil.VariableString__jdispatcher = GDUtil.VariableString
function GDUtil:VariableString_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or type(java_a1) == "string") then return GDUtil.VariableString_j1_1(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.VariableString_j1_3(self, ...) end
    return GDUtil.VariableString_j1_2(self, ...)
end


function GDUtil:VariableChildCount_j1_1(array)
        return (array.n or #array)
end


function GDUtil:VariableChildCount_j1_2(array)
        return (array.n or #array)
end
function GDUtil:VariableChildCount(...)
    local count = select("#", ...)
    if count == 1 then return self:VariableChildCount_j1(...) end
    error("No method VariableChildCount takes " .. count .. " arguments")
end
GDUtil.VariableChildCount__jdispatcher = GDUtil.VariableChildCount
function GDUtil:VariableChildCount_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "string"))) then return GDUtil.VariableChildCount_j1_1(self, ...) end
    return GDUtil.VariableChildCount_j1_2(self, ...)
end


function GDUtil:GlobalVariable_j1_1(value)
        return value
end


function GDUtil:GlobalVariable_j1_2(value)
        return value
end


function GDUtil:GlobalVariable_j1_3(value)
        return value
end


function GDUtil:GlobalVariable_j1_4(value)
        return value
end
function GDUtil:GlobalVariable(...)
    local count = select("#", ...)
    if count == 1 then return self:GlobalVariable_j1(...) end
    error("No method GlobalVariable takes " .. count .. " arguments")
end
GDUtil.GlobalVariable__jdispatcher = GDUtil.GlobalVariable
function GDUtil:GlobalVariable_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or type(java_a1) == "string") then return GDUtil.GlobalVariable_j1_1(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.GlobalVariable_j1_3(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.GlobalVariable_j1_4(self, ...) end
    return GDUtil.GlobalVariable_j1_2(self, ...)
end


function GDUtil:GlobalVariableString(value)
        return value
end


function GDUtil:GlobalVariableChildCount_j1_1(array)
        return (array.n or #array)
end


function GDUtil:GlobalVariableChildCount_j1_2(array)
        return (array.n or #array)
end


function GDUtil:GlobalVariableChildCount_j1_3(array)
        return (array.n or #array)
end
function GDUtil:GlobalVariableChildCount(...)
    local count = select("#", ...)
    if count == 1 then return self:GlobalVariableChildCount_j1(...) end
    error("No method GlobalVariableChildCount takes " .. count .. " arguments")
end
GDUtil.GlobalVariableChildCount__jdispatcher = GDUtil.GlobalVariableChildCount
function GDUtil:GlobalVariableChildCount_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "string"))) then return GDUtil.GlobalVariableChildCount_j1_1(self, ...) end
    if true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == "I") and (java_a1[1] == nil or math.type(java_a1[1]) == "integer"))) then return GDUtil.GlobalVariableChildCount_j1_2(self, ...) end
    return GDUtil.GlobalVariableChildCount_j1_3(self, ...)
end


function GDUtil:GlobalVarToJSON_j1_1(value)
        return value
end


function GDUtil:GlobalVarToJSON_j1_2(value)
        return tostring(value)
end


function GDUtil:GlobalVarToJSON_j1_3(value)
        return tostring(value)
end
function GDUtil:GlobalVarToJSON(...)
    local count = select("#", ...)
    if count == 1 then return self:GlobalVarToJSON_j1(...) end
    error("No method GlobalVarToJSON takes " .. count .. " arguments")
end
GDUtil.GlobalVarToJSON__jdispatcher = GDUtil.GlobalVarToJSON
function GDUtil:GlobalVarToJSON_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or type(java_a1) == "string") then return GDUtil.GlobalVarToJSON_j1_1(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.GlobalVarToJSON_j1_2(self, ...) end
    return GDUtil.GlobalVarToJSON_j1_3(self, ...)
end


function GDUtil:ToJSONType(value)
        return value:getJSONType()
end


function GDUtil:ToJSON_j1_1(value)
        return value:toJSONAsString()
end


function GDUtil:ToJSON_j1_2(value)
        return value
end


function GDUtil:ToJSON_j1_3(value)
        return tostring(value)
end


function GDUtil:ToJSON_j1_4(value)
        return tostring(value)
end
function GDUtil:ToJSON(...)
    local count = select("#", ...)
    if count == 1 then return self:ToJSON_j1(...) end
    error("No method ToJSON takes " .. count .. " arguments")
end
GDUtil.ToJSON__jdispatcher = GDUtil.ToJSON
function GDUtil:ToJSON_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or java_is(java_a1, "GDStructure")) then return GDUtil.ToJSON_j1_1(self, ...) end
    if true and (java_a1 == nil or type(java_a1) == "string") then return GDUtil.ToJSON_j1_2(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.ToJSON_j1_3(self, ...) end
    return GDUtil.ToJSON_j1_4(self, ...)
end


function GDUtil:SceneInstancesCount(size)
        return size
end


function GDUtil:MouseX_j0()
        return self.gameGlobalsFactory_pGDUtil.point:getX()
end


function GDUtil:MouseY_j0()
        return self.gameGlobalsFactory_pGDUtil.point:getY()
end


function GDUtil:MouseX_j2(string_, value)
        return self.gameGlobalsFactory_pGDUtil.point:getX()
end
function GDUtil:MouseX(...)
    local count = select("#", ...)
    if count == 0 then return self:MouseX_j0(...) end
    if count == 2 then return self:MouseX_j2(...) end
    error("No method MouseX takes " .. count .. " arguments")
end
GDUtil.MouseX__jdispatcher = GDUtil.MouseX


function GDUtil:MouseY_j2(string_, value)
        return self.gameGlobalsFactory_pGDUtil.point:getY()
end
function GDUtil:MouseY(...)
    local count = select("#", ...)
    if count == 0 then return self:MouseY_j0(...) end
    if count == 2 then return self:MouseY_j2(...) end
    error("No method MouseY takes " .. count .. " arguments")
end
GDUtil.MouseY__jdispatcher = GDUtil.MouseY


function GDUtil:CameraX(string_, value)
        return 0
end


function GDUtil:CameraY(string_, value)
        return 0
end


function GDUtil:CameraWidth(string_, value)
        return self.gameTickDisplayInfoSingleton_pGDUtil:getLastWidth()
end


function GDUtil:TimerElapsedTime(timeDelayHelper)
        return java_div(timeDelayHelper:getElapsed(self.globalsGameTickTimeDelayHelper.lastStartTime), 1000)
end


function GDUtil:floor_j1_1(value)
        return value
end


function GDUtil:floor_j1_2(value)
        return (value + 0.0)
end


function GDUtil:floor_j1_3(value)
        return (math.floor(value) + 0.0)
end
function GDUtil:floor(...)
    local count = select("#", ...)
    if count == 1 then return self:floor_j1(...) end
    error("No method floor takes " .. count .. " arguments")
end
GDUtil.floor__jdispatcher = GDUtil.floor
function GDUtil:floor_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDUtil.floor_j1_1(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.floor_j1_2(self, ...) end
    return GDUtil.floor_j1_3(self, ...)
end


function GDUtil:mod(value, mod)
        return math.fmod(value, mod)
end


function GDUtil:round_j1_1(value)
        return value
end


function GDUtil:round_j1_2(value)
        return value
end


function GDUtil:round_j1_3(value)
        return (math.floor(value + 0.5) + 0.0)
end
function GDUtil:round(...)
    local count = select("#", ...)
    if count == 1 then return self:round_j1(...) end
    error("No method round takes " .. count .. " arguments")
end
GDUtil.round__jdispatcher = GDUtil.round
function GDUtil:round_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDUtil.round_j1_1(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.round_j1_2(self, ...) end
    return GDUtil.round_j1_3(self, ...)
end


function GDUtil:abs_j1_1(value)
        return math.abs(value)
end


function GDUtil:abs_j1_2(value)
        return math.abs(value)
end
function GDUtil:abs(...)
    local count = select("#", ...)
    if count == 1 then return self:abs_j1(...) end
    error("No method abs takes " .. count .. " arguments")
end
GDUtil.abs__jdispatcher = GDUtil.abs
function GDUtil:abs_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDUtil.abs_j1_1(self, ...) end
    return GDUtil.abs_j1_2(self, ...)
end


function GDUtil:log2(value)
        return math.log((value + 0.0))
end


function GDUtil:sin(angle)
        return math.sin(angle)
end


function GDUtil:cos(angle)
        return math.cos(angle)
end


function GDUtil:min(min, max)
        return math.min(min, max)
end


function GDUtil:max(min, max)
        return math.max(min, max)
end


function GDUtil:ceil(value)
        return java_int(math.ceil(value))
end


function GDUtil:ToRad(angdeg)
        return angdeg
end


function GDUtil:TimeFromStart()
        return java_div(self.globalsGameTickTimeDelayHelper:getTimeFromStart(), 100)
end


function GDUtil:NewLine()
        return self.commonSeps_pGDUtil.NEW_LINE
end


function GDUtil:LastTouchId()
        return 0
end


function GDUtil:LastEndedTouchId()
        return 0
end


function GDUtil:TouchX(touchId, name, unknown)
        return 0
end


function GDUtil:TouchY(touchId, name, unknown)
        return 0
end


function GDUtil:ToNumber(string_)
        return tonumber(string_)
end


function GDUtil:StrLength(string_)
        return #string_
end


function GDUtil:StrFind(string_, key)
        return ((string.find(string_, key, 1, true) or 0) - 1)
end


function GDUtil:StrReplaceAll(string_, find, replace)
        return string_:replace(find, replace)
end


function GDUtil:SubStr(string_, startIndex, endIndex)
        return string.sub(string_, (startIndex) + 1, endIndex)
end


function GDUtil:ToString_j1_1(value)
        return value
end


function GDUtil:ToString_j1_2(value)
        if self:abs(value) > 499 then
            return tostring(value)
        else
            return self.smallIntegerSingletonFactory_pGDUtil:getString(value)
        end
end


function GDUtil:ToString_j1_3(value)
        return tostring(value)
end


function GDUtil:LargeNumberToString_j1_1(value)
        return tostring(value)
end


function GDUtil:LargeNumberToString_j1_2(value)
        return tostring(java_int(value))
end
function GDUtil:LargeNumberToString(...)
    local count = select("#", ...)
    if count == 1 then return self:LargeNumberToString_j1(...) end
    error("No method LargeNumberToString takes " .. count .. " arguments")
end
GDUtil.LargeNumberToString__jdispatcher = GDUtil.LargeNumberToString
function GDUtil:LargeNumberToString_j1(...)
    local java_a1 = ...
    if true and math.type(java_a1) == "integer" then return GDUtil.LargeNumberToString_j1_1(self, ...) end
    return GDUtil.LargeNumberToString_j1_2(self, ...)
end


function GDUtil:ToString_j1_4(value)
        self.fStringMaker_pGDUtil:delete(0, self.fStringMaker_pGDUtil:length())
        return tostring(self.fStringMaker_pGDUtil:appendfloat(value))
end
function GDUtil:ToString(...)
    local count = select("#", ...)
    if count == 1 then return self:ToString_j1(...) end
    error("No method ToString takes " .. count .. " arguments")
end
GDUtil.ToString__jdispatcher = GDUtil.ToString
function GDUtil:ToString_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or type(java_a1) == "string") then return GDUtil.ToString_j1_1(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.ToString_j1_2(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDUtil.ToString_j1_3(self, ...) end
    return GDUtil.ToString_j1_4(self, ...)
end


function GDUtil:ToNotString(value)
        return value
end

GDUtil.instance_f = GDUtil.new()

return GDUtil

