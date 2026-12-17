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
-- package org.allbinary.game

local StartRunnable = {}
package.loaded["org.allbinary.game.StartRunnable"] = StartRunnable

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

local DemoGameMidlet = java_lazy("org.allbinary.game.midlet.DemoGameMidlet")
local DemoGameMidletEvent = java_lazy("org.allbinary.game.midlet.DemoGameMidletEvent")
local DemoGameMidletEventHandler = java_lazy("org.allbinary.game.midlet.DemoGameMidletEventHandler")
local DemoGameMidletStateFactory = java_lazy("org.allbinary.game.midlet.DemoGameMidletStateFactory")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local ProgressCanvasFactory = java_lazy("org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory")
local MyCommandsFactory = java_lazy("org.allbinary.graphics.displayable.command.MyCommandsFactory")
local CommonLabels = java_lazy("org.allbinary.string.CommonLabels")
local Runnable = require("java.lang.Runnable")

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

--Similar to DemoRunnable
-- class table StartRunnable is declared before the requires
StartRunnable.__index = StartRunnable
StartRunnable.className = "StartRunnable"
StartRunnable.javaClassName = "org.allbinary.game.StartRunnable"
StartRunnable.java_implements = " Runnable "
StartRunnable.java_interfaces = function() return {Runnable} end

function StartRunnable:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.commonStrings_pStartRunnable = CommonStrings.getInstance()
    if self.demoGameMidlet_pStartRunnable == nil then self.demoGameMidlet_pStartRunnable = nil end
    if self.startDemoGameMidletEvent_pStartRunnable == nil then self.startDemoGameMidletEvent_pStartRunnable = nil end
end


function StartRunnable._jinit(self, demoGameMidlet)
    StartRunnable._init_fields(self)
        self.demoGameMidlet_pStartRunnable = demoGameMidlet
        self.startDemoGameMidletEvent_pStartRunnable = DemoGameMidletEvent.new(self.demoGameMidlet_pStartRunnable, DemoGameMidletStateFactory.getInstance().START_DEMO)
    return self
end

function StartRunnable.new(...)
    local self = setmetatable({}, StartRunnable)
    StartRunnable._jinit(self, ...)
    return self
end


function StartRunnable:run()
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil:putF(require("allbinary_java").to_string(CommonLabels.getInstance().START_LABEL) .. require("allbinary_java").to_string("GameCanvasRunnableInterface"), self, self.commonStrings_pStartRunnable.RUN)
            self.demoGameMidlet_pStartRunnable:commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, ProgressCanvasFactory.getInstance())
            self.demoGameMidlet_pStartRunnable:setGameCanvasRunnableInterface(self.demoGameMidlet_pStartRunnable:createDemoGameCanvasRunnableInterface())
            self.demoGameMidlet_pStartRunnable:demoSetup()
            DemoGameMidletEventHandler.getInstance():fireEvent(self.startDemoGameMidletEvent_pStartRunnable)
            self.demoGameMidlet_pStartRunnable:startGameCanvasRunnableInterface()
            self.demoGameMidlet_pStartRunnable:postDemoSetup()
            self.logUtil:putF(self.commonStrings_pStartRunnable.END_RUNNABLE, self, self.commonStrings_pStartRunnable.RUN)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings_pStartRunnable.EXCEPTION, self, self.commonStrings_pStartRunnable.RUN, e)
        end
end

return StartRunnable

