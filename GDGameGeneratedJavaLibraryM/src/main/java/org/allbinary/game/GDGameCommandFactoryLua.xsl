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

<xsl:text>--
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

local GDGameCommandFactory = {}
package.loaded["org.allbinary.game.GDGameCommandFactory"] = GDGameCommandFactory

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

local Command = java_lazy("javax.microedition.lcdui.Command")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")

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

-- class table GDGameCommandFactory is declared before the requires
GDGameCommandFactory.__index = GDGameCommandFactory
GDGameCommandFactory.className = "GDGameCommandFactory"
GDGameCommandFactory.javaClassName = "org.allbinary.game.GDGameCommandFactory"

function GDGameCommandFactory:_init_fields()
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    self.</xsl:text><xsl:value-of select="translate(name,$lower,$upper)"/><xsl:text>_GD_LAYOUT = Command.new("</xsl:text><xsl:value-of select="translate(name,' _','')"/><xsl:text>", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
</xsl:text></xsl:for-each>
<xsl:text>end

function GDGameCommandFactory._jinit(self)
    GDGameCommandFactory._init_fields(self)
    return self
end

function GDGameCommandFactory.new()
    return GDGameCommandFactory._jinit(setmetatable({}, GDGameCommandFactory))
end


function GDGameCommandFactory.getInstance()
        return GDGameCommandFactory.instance_f
end

GDGameCommandFactory.instance_f = GDGameCommandFactory.new()

return GDGameCommandFactory

</xsl:text>
</xsl:template>
</xsl:stylesheet>
