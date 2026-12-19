<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index + 1]"/>
<xsl:variable name="gd" select="concat('GD',$index)"/>
<xsl:variable name="prefix" select="concat($gd,'SpecialAnimation')"/>
<xsl:variable name="externals" select="/game/externalLayouts[associatedLayout=$scene/name]"/>
<xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
<xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>
<xsl:template match="/game">

<xsl:text></xsl:text>
<xsl:for-each select="$scene"><xsl:text>--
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
-- package org.allbinary.game.midlet

local GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable = {}
package.loaded["org.allbinary.game.midlet.GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable"] = GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable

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

local GDGameMIDlet = java_lazy("org.allbinary.game.GDGameMIDlet")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local ProgressCanvasFactory = java_lazy("org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory")
local MyCommandsFactory = java_lazy("org.allbinary.graphics.displayable.command.MyCommandsFactory")
local ABHashtable = java_lazy("org.allbinary.util.ABHashtable")
local Runnable = require("java.lang.Runnable")
local DemoGameMidlet = java_lazy("org.allbinary.game.midlet.DemoGameMidlet")
local DemoGameMidletEvent = java_lazy("org.allbinary.game.midlet.DemoGameMidletEvent")
local DemoGameMidletEventHandler = java_lazy("org.allbinary.game.midlet.DemoGameMidletEventHandler")
local DemoGameMidletStateFactory = java_lazy("org.allbinary.game.midlet.DemoGameMidletStateFactory")

local function java_idiv(a, b)
    local q = a / b
    if q &lt; 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q &lt; 0 and q * b ~= a then q = q + 1 end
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
    if value &lt; 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

-- class table GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable is declared before the requires
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable.__index = GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable.className = "GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable"
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable.javaClassName = "org.allbinary.game.midlet.GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable"
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable.java_implements = " Runnable "
GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable.java_interfaces = function() return {Runnable} end

function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.commonStrings_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable = CommonStrings.getInstance()
    if self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable == nil then self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable = nil end
    if self.hashtable_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable == nil then self.hashtable_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable = nil end
    if self.startGameMidletEvent_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable == nil then self.startGameMidletEvent_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable = nil end
end


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable._jinit(self, demoGameMidlet, hashtable)
    GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable._init_fields(self)
        self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable = demoGameMidlet
        self.hashtable_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable = hashtable
        self.startGameMidletEvent_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable = DemoGameMidletEvent.new(self, DemoGameMidletStateFactory.getInstance().START_GAME)
    return self
end

function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable.new(...)
    local self = setmetatable({}, GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable)
    GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable._jinit(self, ...)
    return self
end


function GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable:run()
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil:putF(self.commonStrings_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable.START_RUNNABLE, self, self.commonStrings_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable.RUN)
            self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable:commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, ProgressCanvasFactory.getInstance())
            self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable:stopGameCanvasRunnableInterface()
            self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable:setGameCanvasRunnableInterface(self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable:createGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnableInterface())
            self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable:getGameCanvasRunnableInterface():setLoadStateHashtable(self.hashtable_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable)
            self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable:startGameCanvasRunnableInterface()
            DemoGameMidletEventHandler.getInstance():fireEvent(self.startGameMidletEvent_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable)
            self.logUtil:putF(self.commonStrings_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable.END_RUNNABLE, self, self.commonStrings_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable.RUN)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable.EXCEPTION, self, self.commonStrings_pGDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable.RUN, e)
        end
end

return GDGame</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>CanvasRunnable

</xsl:text></xsl:for-each>
<xsl:text></xsl:text>
</xsl:template>
</xsl:stylesheet>
