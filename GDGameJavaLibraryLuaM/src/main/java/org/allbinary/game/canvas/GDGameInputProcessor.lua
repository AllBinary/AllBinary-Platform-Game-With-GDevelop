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

local GDGameInputProcessor = {}
package.loaded["org.allbinary.game.canvas.GDGameInputProcessor"] = GDGameInputProcessor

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

local Animation = java_lazy("org.allbinary.animation.Animation")
local SpecialAnimation = java_lazy("org.allbinary.animation.special.SpecialAnimation")
local GameInputStrings = java_lazy("org.allbinary.game.input.GameInputStrings")
local PlayerGameInput = java_lazy("org.allbinary.game.input.PlayerGameInput")
local PlayerInput = java_lazy("org.allbinary.game.input.PlayerInput")
local GameKeyEvent = java_lazy("org.allbinary.game.input.event.GameKeyEvent")
local AllBinaryLayerManager = java_lazy("org.allbinary.layer.AllBinaryLayerManager")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local GDSceneGlobals = java_lazy("org.allbinary.game.canvas.GDSceneGlobals")
local GDSpecialAnimation = java_lazy("org.allbinary.game.canvas.GDSpecialAnimation")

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

-- class table GDGameInputProcessor is declared before the requires
GDGameInputProcessor.__index = GDGameInputProcessor
GDGameInputProcessor.className = "GDGameInputProcessor"
GDGameInputProcessor.javaClassName = "org.allbinary.game.canvas.GDGameInputProcessor"

function GDGameInputProcessor:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.gameInputStrings_pGDGameInputProcessor = GameInputStrings.getInstance()
    self.gameKeyEventList_pGDGameInputProcessor = BasicArrayListD.new()
    self.removalGameKeyEventList_pGDGameInputProcessor = BasicArrayListD.new()
    self.keyEventList_pGDGameInputProcessor = BasicArrayListD.new()
    self.removalKeyEventList_pGDGameInputProcessor = BasicArrayListD.new()
    self.playerGameInput_pGDGameInputProcessor = PlayerInput.new(self.keyEventList_pGDGameInputProcessor, self.removalKeyEventList_pGDGameInputProcessor, self.gameKeyEventList_pGDGameInputProcessor, self.removalGameKeyEventList_pGDGameInputProcessor, 0)
end

function GDGameInputProcessor._jinit(self)
    GDGameInputProcessor._init_fields(self)
    return self
end

function GDGameInputProcessor.new()
    return GDGameInputProcessor._jinit(setmetatable({}, GDGameInputProcessor))
end


-- throws Exception
function GDGameInputProcessor:process(allbinaryLayerManager, specialAnimation)
        if rawequal(specialAnimation, SpecialAnimation.getInstance()) then
            return
        end
        local globals = (specialAnimation):getGlobals()
        local gameKeyEvent = nil
        local size = self.gameKeyEventList_pGDGameInputProcessor:size()
        for index = 0, size - 1 do
            gameKeyEvent = self.gameKeyEventList_pGDGameInputProcessor:get(index)
            globals.inputProcessorArray[gameKeyEvent:getKey() + 1]:processEvent(allbinaryLayerManager, gameKeyEvent)
        end
        local size2 = self.removalGameKeyEventList_pGDGameInputProcessor:size()
        for index = 0, size2 - 1 do
            gameKeyEvent = self.removalGameKeyEventList_pGDGameInputProcessor:get(index)
            globals.inputProcessorArray[gameKeyEvent:getKey() + 1]:processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
        end
        local keyAsInteger = nil
        local size3 = self.keyEventList_pGDGameInputProcessor:size()
        if size3 > 0 then
            keyAsInteger = self.keyEventList_pGDGameInputProcessor:get(0)
            globals.anyKeyProcessorArray[1]:process(allbinaryLayerManager, keyAsInteger)
        end
        for index = 0, size3 - 1 do
            keyAsInteger = self.keyEventList_pGDGameInputProcessor:get(index)
            globals.unmappedInputProcessorArray[require("allbinary_java").number_value(keyAsInteger, "intValue") + 1]:process(allbinaryLayerManager, keyAsInteger)
        end
        local size4 = self.removalKeyEventList_pGDGameInputProcessor:size()
        for index = 0, size4 - 1 do
            keyAsInteger = self.removalKeyEventList_pGDGameInputProcessor:get(index)
            globals.unmappedInputProcessorArray[require("allbinary_java").number_value(keyAsInteger, "intValue") + 1]:processReleased(allbinaryLayerManager, keyAsInteger)
        end
        self:processInput(allbinaryLayerManager)
end


-- throws Exception
function GDGameInputProcessor:processInput(allbinaryLayerManager)
        local try_ok, try_error, try_value = pcall(function()
            self.playerGameInput_pGDGameInputProcessor:update()
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            local commonStrings = CommonStrings.getInstance()
            self.logUtil:putF(commonStrings.EXCEPTION, self, self.gameInputStrings_pGDGameInputProcessor.PROCESS_INPUT)
        end
end


function GDGameInputProcessor:getPlayerGameInput()
        return self.playerGameInput_pGDGameInputProcessor
end


function GDGameInputProcessor:getGameKeyEventList()
        return self.gameKeyEventList_pGDGameInputProcessor
end

return GDGameInputProcessor

