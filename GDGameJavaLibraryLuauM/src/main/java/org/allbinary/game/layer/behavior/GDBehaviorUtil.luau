--!nonstrict
local JR = require(("../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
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
-- package org.allbinary.game.layer.behavior

local GDBehaviorUtil = {}
JR.loaded["org.allbinary.game.layer.behavior.GDBehaviorUtil"] = GDBehaviorUtil

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local RuntimeException = JR.java_lazy("java.lang.RuntimeException")
local DraggableBehavior = java_lazy("org.allbinary.game.layer.behavior.DraggableBehavior")
local GDBehavior = java_lazy("org.allbinary.game.layer.behavior.GDBehavior")
local PathFindingBehavior = java_lazy("org.allbinary.game.layer.behavior.PathFindingBehavior")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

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

-- class table GDBehaviorUtil is declared before the requires
GDBehaviorUtil.__index = GDBehaviorUtil
GDBehaviorUtil.className = "GDBehaviorUtil"
GDBehaviorUtil.javaClassName = "org.allbinary.game.layer.behavior.GDBehaviorUtil"

function GDBehaviorUtil:_init_fields()
    self.PATHFINDING_BEHAVIOR_INDEX = 0
    self.DRAGGABLE_BEHAVIOR_INDEX = 1
    self.PHYSICS2_BEHAVIOR_INDEX = 2
    self.TOPDOWNMOVEMENT_BEHAVIOR_INDEX = (((self.PHYSICS2_BEHAVIOR_INDEX + 1) + 2147483648) % 4294967296 - 2147483648)
    self.SPRITEPROJECTION_BEHAVIOR_INDEX = (((self.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1) + 2147483648) % 4294967296 - 2147483648)
    self.MAX = (((self.SPRITEPROJECTION_BEHAVIOR_INDEX + 1) + 2147483648) % 4294967296 - 2147483648)
end

function GDBehaviorUtil._jinit(self)
    GDBehaviorUtil._init_fields(self)
    return self
end

function GDBehaviorUtil.new()
    return GDBehaviorUtil._jinit(setmetatable({}, GDBehaviorUtil))
end


function GDBehaviorUtil.getInstance()
        return GDBehaviorUtil.instance_f
end
GDBehaviorUtil.getInstance__static = GDBehaviorUtil.getInstance


function GDBehaviorUtil:getInstance(index)
        if index == self.PATHFINDING_BEHAVIOR_INDEX then
            return PathFindingBehavior.getInstance()
        elseif index == self.DRAGGABLE_BEHAVIOR_INDEX then
            return DraggableBehavior.getInstance()
        else
            error(require("java.lang.RuntimeException").new(), 0)
        end
end
GDBehaviorUtil.getInstance__instance = GDBehaviorUtil.getInstance
function GDBehaviorUtil.getInstance(...)
                
    if select("#", ...) == 0 then return GDBehaviorUtil.getInstance__static() end
                
    return GDBehaviorUtil.getInstance__instance(...)
                
end

GDBehaviorUtil.instance_f = GDBehaviorUtil.new()

return GDBehaviorUtil

