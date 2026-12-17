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
-- package org.allbinary.input.motion.gesture.observer

local GDGameMotionGestureListener = {}
package.loaded["org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener"] = GDGameMotionGestureListener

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

local ABToGBUtil = java_lazy("org.allbinary.game.canvas.ABToGBUtil")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local CollidableDestroyableDamageableLayer = java_lazy("org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer")
local GPoint = java_lazy("org.allbinary.graphics.GPoint")
local MotionGestureInput = java_lazy("org.allbinary.input.motion.gesture.MotionGestureInput")
local TouchMotionGestureFactory = java_lazy("org.allbinary.input.motion.gesture.TouchMotionGestureFactory")
local ForcedLogUtil = java_lazy("org.allbinary.logic.communication.log.ForcedLogUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local AllBinaryEventObject = java_lazy("org.allbinary.logic.util.event.AllBinaryEventObject")
local RectangleCollisionUtil = java_lazy("org.allbinary.math.RectangleCollisionUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local MotionGestureEventListener = require("org.allbinary.input.motion.gesture.observer.MotionGestureEventListener")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")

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

-- class table GDGameMotionGestureListener is declared before the requires
GDGameMotionGestureListener.__index = GDGameMotionGestureListener
GDGameMotionGestureListener.className = "GDGameMotionGestureListener"
GDGameMotionGestureListener.javaClassName = "org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener"
GDGameMotionGestureListener.java_implements = " MotionGestureEventListener "
GDGameMotionGestureListener.java_interfaces = function() return {MotionGestureEventListener} end

function GDGameMotionGestureListener:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.commonStrings_pGDGameMotionGestureListener = CommonStrings.getInstance()
    self.rectangleCollisionUtil_pGDGameMotionGestureListener = RectangleCollisionUtil.getInstance()
    self.gameLayerDraggedList_pGDGameMotionGestureListener = BasicArrayListD.new()
end


function GDGameMotionGestureListener._jinit(self)
    GDGameMotionGestureListener._init_fields(self)
        self.logUtil:putF(self.commonStrings_pGDGameMotionGestureListener.START, self, self.commonStrings_pGDGameMotionGestureListener.CONSTRUCTOR)
    return self
end

function GDGameMotionGestureListener.new(...)
    local self = setmetatable({}, GDGameMotionGestureListener)
    GDGameMotionGestureListener._jinit(self, ...)
    return self
end


function GDGameMotionGestureListener:onEvent(eventObject)
        ForcedLogUtil.log(self.commonStrings_pGDGameMotionGestureListener.NOT_IMPLEMENTED, self)
end


function GDGameMotionGestureListener:onUpMotionGestureEvent(ev)
        self:onMotionGestureEvent(ev)
end


function GDGameMotionGestureListener:onDownMotionGestureEvent(ev)
        self:onMotionGestureEvent(ev)
end


function GDGameMotionGestureListener:onLeftMotionGestureEvent(ev)
        self:onMotionGestureEvent(ev)
end


function GDGameMotionGestureListener:onRightMotionGestureEvent(ev)
        self:onMotionGestureEvent(ev)
end


function GDGameMotionGestureListener:onDiagonalDownRightMotionGestureEvent(ev)
        self:onMotionGestureEvent(ev)
end


function GDGameMotionGestureListener:onDiagonalDownLeftMotionGestureEvent(ev)
        self:onMotionGestureEvent(ev)
end


function GDGameMotionGestureListener:onDiagonalUpRightMotionGestureEvent(ev)
        self:onMotionGestureEvent(ev)
end


function GDGameMotionGestureListener:onDiagonalUpLeftMotionGestureEvent(ev)
        self:onMotionGestureEvent(ev)
end


function GDGameMotionGestureListener:onScrolledMotionGestureEvent(motionGestureEvent)
end


function GDGameMotionGestureListener:onPressedMotionGestureEvent(ev)
        local abToGBUtil = ABToGBUtil.getInstance()
        local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        local point = ev:getCurrentPoint()
        local size = allBinaryGameLayerManager:getSize()
        local draggableGameLayer = nil
        for index = 0, size - 1 do
            draggableGameLayer = allBinaryGameLayerManager:getLayerAt(index)
            if rawequal(self.gameLayerDraggedList_pGDGameMotionGestureListener:size(), 0) then
                if draggableGameLayer.isDraggable then
                    if self.rectangleCollisionUtil_pGDGameMotionGestureListener:isInside(draggableGameLayer:getXP(), draggableGameLayer:getYP(), draggableGameLayer:getX2(), draggableGameLayer:getY2(), point:getX(), point:getY()) then
                        draggableGameLayer.isDropped = false
                        draggableGameLayer.isDragged = true
                        self.gameLayerDraggedList_pGDGameMotionGestureListener:add(draggableGameLayer)
                    end
                end
            end
        end
end


function GDGameMotionGestureListener:released(ev)
        local try_ok, try_error, try_value = pcall(function()
            local size = self.gameLayerDraggedList_pGDGameMotionGestureListener:size()
            local draggableGameLayer = nil
            for index = 0, size - 1 do
                draggableGameLayer = self.gameLayerDraggedList_pGDGameMotionGestureListener:get(index)
                draggableGameLayer.isDragged = false
                draggableGameLayer.isDropped = true
            end
            self.gameLayerDraggedList_pGDGameMotionGestureListener:clear()
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            local stringBuffer = StringMaker.new()
            stringBuffer:append(self.commonStrings_pGDGameMotionGestureListener.EXCEPTION_LABEL)
            stringBuffer:append(StringUtil.getInstance():toString(ev:getMotionGesture()))
            self.logUtil:put(tostring(stringBuffer), self, "release", e)
        end
end


function GDGameMotionGestureListener:onMotionGestureEvent(ev)
        local try_ok, try_error, try_value = pcall(function()
            local motionGestureInput = ev:getMotionGesture()
            if rawequal(motionGestureInput, TouchMotionGestureFactory.getInstance().PRESSED) then
                self:onPressedMotionGestureEvent(ev)
            elseif rawequal(motionGestureInput, TouchMotionGestureFactory.getInstance().RELEASED) then
                self:released(ev)
            end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            local stringBuffer = StringMaker.new()
            stringBuffer:append(self.commonStrings_pGDGameMotionGestureListener.EXCEPTION_LABEL)
            stringBuffer:append(StringUtil.getInstance():toString(ev:getMotionGesture()))
            self.logUtil:put(tostring(stringBuffer), self, "onMotionGestureEvent", e)
        end
end

return GDGameMotionGestureListener

