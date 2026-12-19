<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/><xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/><xsl:output method="text"/>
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
<xsl:variable name="used" select="$scene//events/actions[type/value='PlayMusic' or type/value='PlayMusicCanal']/parameters[2]"/>
<xsl:text>--game
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio

local </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory = {}
package.loaded["org.allbinary.media.audio.</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory"] = </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory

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
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local LogFactory = java_lazy("org.allbinary.logic.communication.log.LogFactory")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
  <xsl:variable name="fileName">
    <xsl:call-template name="after-lastIndexOf">
      <xsl:with-param name="string" select="file"/>
      <xsl:with-param name="char" select="'/'"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="camel">
    <xsl:call-template name="camelcase">
      <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
  <xsl:if test="$sound != 'Select' and $sound != 'Error'"><xsl:text>local GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound = java_lazy("org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound")
</xsl:text></xsl:if></xsl:for-each><xsl:text>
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

-- class table </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory is declared before the requires
</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory.__index = </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory
</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory.className = "</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory"
</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory.javaClassName = "org.allbinary.media.audio.</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory"

function </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory:_init_fields()
    self.logUtil_p</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory = LogUtil.getInstance()
    self.commonStrings_p</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory = CommonStrings.getInstance()
    self.soundList = BasicArrayListD.new()
end


function </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory.getInstance()
        return </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory.instance_f
end


function </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory._jinit(self)
    </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory._init_fields(self)
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil_p</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory:putF(self.commonStrings_p</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory.CONSTRUCTOR, self, self.commonStrings_p</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory.CONSTRUCTOR)
</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
  <xsl:variable name="fileName">
    <xsl:call-template name="after-lastIndexOf">
      <xsl:with-param name="string" select="file"/>
      <xsl:with-param name="char" select="'/'"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="camel">
    <xsl:call-template name="camelcase">
      <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
  <xsl:if test="$sound != 'Select' and $sound != 'Error'"><xsl:text>            if not self.soundList:contains(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.getInstance()) then
                self.soundList:add(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.getInstance())
            end
</xsl:text></xsl:if></xsl:for-each><xsl:text>        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil_p</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory:put(self.commonStrings_p</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory.EXCEPTION, self, self.commonStrings_p</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory.CONSTRUCTOR, e)
        end
    return self
end

function </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory.new(...)
    local self = setmetatable({}, </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory)
    </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory._jinit(self, ...)
    return self
end

</xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory.instance_f = </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory.new()

return </xsl:text><xsl:value-of select="$gd"/><xsl:text>GameMusicFactory

</xsl:text>
</xsl:template>
</xsl:stylesheet>
