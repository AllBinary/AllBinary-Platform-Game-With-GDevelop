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
-- package org.allbinary.game.layer.form

local GDFormInput = {}
package.loaded["org.allbinary.game.layer.form.GDFormInput"] = GDFormInput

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

local KeyInterface = java_lazy("org.allbinary.game.input.KeyInterface")
local DownGameKeyEventListenerInterface = java_lazy("org.allbinary.game.input.event.DownGameKeyEventListenerInterface")
local DownKeyEventListenerInterface = java_lazy("org.allbinary.game.input.event.DownKeyEventListenerInterface")
local GameKeyEvent = java_lazy("org.allbinary.game.input.event.GameKeyEvent")
local GameKeyEventListenerInterface = java_lazy("org.allbinary.game.input.event.GameKeyEventListenerInterface")
local RawKeyEventListener = java_lazy("org.allbinary.game.input.event.RawKeyEventListener")
local UpGameKeyEventListenerInterface = java_lazy("org.allbinary.game.input.event.UpGameKeyEventListenerInterface")
local BaseMotionGestureEventListener = java_lazy("org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local AllBinaryEventObject = java_lazy("org.allbinary.logic.util.event.AllBinaryEventObject")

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

-- class table GDFormInput is declared before the requires
GDFormInput.__index = GDFormInput
GDFormInput.className = "GDFormInput"
GDFormInput.javaClassName = "org.allbinary.game.layer.form.GDFormInput"
GDFormInput.java_implements = " KeyInterface DownGameKeyEventListenerInterface BaseMotionGestureEventListener RawKeyEventListener DownKeyEventListenerInterface "
GDFormInput.java_interfaces = function() return {KeyInterface, DownGameKeyEventListenerInterface, BaseMotionGestureEventListener, RawKeyEventListener, DownKeyEventListenerInterface} end

function GDFormInput._jinit(self)
    return self
end

function GDFormInput.new()
    return GDFormInput._jinit(setmetatable({}, GDFormInput))
end


function GDFormInput:onEventRaw(keyCode, deviceId, repeated)
end


function GDFormInput:onEvent(eventObject)
end


function GDFormInput:onPressGameKeyEvent(gameKeyEvent)
end


function GDFormInput:onDownGameKeyEvent(gameKeyEvent)
end


-- throws Exception
function GDFormInput:onDownKeyEvent(keyInteger)
end


-- throws Exception
function GDFormInput:onDownKey(keyInteger)
end


function GDFormInput:onUpGameKeyEvent(gameKeyEvent)
end


function GDFormInput:onMotionGestureEvent(motionGestureEvent)
end


function GDFormInput:onScrolledMotionGestureEvent(motionGestureEvent)
end


function GDFormInput:keyPressed(keyCode)
end


function GDFormInput:keyReleased(keyCode)
end


function GDFormInput:keyPressedByDevice(keyCode, deviceId)
end


function GDFormInput:keyReleasedByDevice(keyCode, deviceId)
end


function GDFormInput:reset()
end

return GDFormInput

