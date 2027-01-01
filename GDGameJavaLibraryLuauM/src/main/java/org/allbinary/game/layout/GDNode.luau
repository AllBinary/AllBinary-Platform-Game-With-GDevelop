--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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

local GDNode = {}
JR.loaded["org.allbinary.game.layout.GDNode"] = GDNode

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Runnable = JR.java_lazy("java.lang.Runnable")
local Integer = JR.java_lazy("java.lang.Integer")
local Exception = JR.java_lazy("java.lang.Exception")
local RuntimeException = JR.java_lazy("java.lang.RuntimeException")
local GameKeyEvent = java_lazy("org.allbinary.game.input.event.GameKeyEvent")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local NullRunnable = java_lazy("org.allbinary.thread.NullRunnable")
local BaseGDNodeStats = java_lazy("org.allbinary.game.layout.BaseGDNodeStats")
local GDNodeStatsFactory = java_lazy("org.allbinary.game.layout.GDNodeStatsFactory")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")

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

-- class table GDNode is declared before the requires
GDNode.__index = GDNode
GDNode.className = "GDNode"
GDNode.javaClassName = "org.allbinary.game.layout.GDNode"

function GDNode:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.commonStrings = CommonStrings.getInstance()
    self.nodeStatsFactory_pGDNode = GDNodeStatsFactory.getInstance()
    self.currentRunnable = NullRunnable.getInstance()
    if self.matchedForElse == nil then self.matchedForElse = false end
    if self.name_f_pGDNode == nil then self.name_f_pGDNode = 0 end
end


function GDNode._jinit(self, name)
    GDNode._init_fields(self)
        self.name_f_pGDNode = name
        self:init()
    return self
end

function GDNode.new(...)
    local self = setmetatable({}, GDNode)
    GDNode._jinit(self, ...)
    return self
end


function GDNode:init()
end


function GDNode:reset()
        self.currentRunnable = NullRunnable.getInstance()
end


-- throws Exception
function GDNode:process()
        return true
end


function GDNode:processExtensionParams(objecArray, intArray, longArray, floatArray)
        return true
end


function GDNode:processStats()
        self.nodeStatsFactory_pGDNode:push(2, self.name_f_pGDNode)
end


function GDNode:processStatsE()
        self.nodeStatsFactory_pGDNode:push(3, self.name_f_pGDNode)
end


-- throws Exception
function GDNode:processReleased_j0()
        self:processReleasedStats()
        return true
end


function GDNode:processReleasedStats_j0()
        self.nodeStatsFactory_pGDNode:push(4, self.name_f_pGDNode)
end


-- throws Exception
function GDNode:processGameKey(gameKeyEvent)
        return false
end


-- throws Exception
function GDNode:processReleased_j1_1(gameKeyEvent)
        return false
end


-- throws Exception
function GDNode:processKeyAsInteger(keyAsInteger)
        return false
end


-- throws Exception
function GDNode:processReleased_j1_2(keyAsInteger)
        return false
end
function GDNode:processReleased(...)
    local count = select("#", ...)
    if count == 0 then return self:processReleased_j0(...) end
    if count == 1 then return self:processReleased_j1(...) end
    error("No method processReleased takes " .. count .. " arguments")
end
GDNode.processReleased__jdispatcher = GDNode.processReleased
function GDNode:processReleased_j1(...)
    local java_a1 = ...
    if true and (java_a1 == nil or java_is(java_a1, "GameKeyEvent")) then return GDNode.processReleased_j1_1(self, ...) end
    return GDNode.processReleased_j1_2(self, ...)
end


-- throws Exception
function GDNode:processMotion(motionGestureEvent, lastMotionGestureInput)
        return false
end


-- throws Exception
function GDNode:processScrolling(motionGestureEvent, lastMotionGestureInput)
        return false
end


function GDNode:processMotionStats(motionGestureEvent)
        self.nodeStatsFactory_pGDNode:push(5, self.name_f_pGDNode)
end


-- throws Exception
function GDNode:processIndex(index)
        return false
end


-- throws Exception
function GDNode:processIndexStats(index)
        self.nodeStatsFactory_pGDNode:push(6, self.name_f_pGDNode)
end


-- throws Exception
function GDNode:processEnd()
end


-- throws Exception
function GDNode:processIndexEnd(index, createIndex)
end


-- throws Exception
function GDNode:processEndStats()
        self.nodeStatsFactory_pGDNode:push(7, self.name_f_pGDNode)
end


-- throws Exception
function GDNode:processCreate()
        if true then
            error(require("java.lang.RuntimeException").new(), 0)
        end
        return true
end


-- throws Exception
function GDNode:processCreateWithGDObject(gdObject)
        if true then
            error(require("java.lang.RuntimeException").new(), 0)
        end
        return true
end


-- throws Exception
function GDNode:processCreateByName(gdObject, createString, createIndex)
        if true then
            error(require("java.lang.RuntimeException").new(), 0)
        end
        return true
end


-- throws Exception
function GDNode:processCreateGD(gameLayerArray)
        if true then
            error(require("java.lang.RuntimeException").new(), 0)
        end
        return true
end


function GDNode:processCreateStats(gdObject)
        self.nodeStatsFactory_pGDNode:push(10, self.name_f_pGDNode)
end


function GDNode:processReleasedStats_j1(gdObject)
        self.nodeStatsFactory_pGDNode:push(11, self.name_f_pGDNode)
end
function GDNode:processReleasedStats(...)
    local count = select("#", ...)
    if count == 0 then return self:processReleasedStats_j0(...) end
    if count == 1 then return self:processReleasedStats_j1(...) end
    error("No method processReleasedStats takes " .. count .. " arguments")
end
GDNode.processReleasedStats__jdispatcher = GDNode.processReleasedStats


-- throws Exception
function GDNode:processGD(gameLayerArray)
        self:processGDStats(gameLayerArray)
        return false
end


function GDNode:processGDStats(gameLayerArray)
        self.nodeStatsFactory_pGDNode:push(14, self.name_f_pGDNode)
end


function GDNode:processGDGameLayer(gameLayer, x, y)
        error(require("java.lang.RuntimeException").new(), 0)
end


function GDNode:processGDObject(gdObject, x, y)
        error(require("java.lang.RuntimeException").new(), 0)
end


-- throws Exception
function GDNode:processSub()
        error(require("java.lang.RuntimeException").new(), 0)
end


-- throws Exception
function GDNode:processMotionSub(motionGestureEvent, lastMotionGestureInput)
        error(require("java.lang.RuntimeException").new(), 0)
end


-- throws Exception
function GDNode:processArraySub(gameLayerArray)
        error(require("java.lang.RuntimeException").new(), 0)
end


-- throws Exception
function GDNode:processC()
        error(require("java.lang.RuntimeException").new(), 0)
end


function GDNode:getReturnValue()
        return NullUtil.getInstance().NULL_OBJECT
end


function GDNode:getName()
        return self.name_f_pGDNode
end

return GDNode

