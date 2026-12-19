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
<xsl:variable name="shortName">
  <xsl:choose>
  <xsl:when test="properties/shortName"><xsl:value-of select="properties/shortName"/></xsl:when>
  <xsl:otherwise><xsl:call-template name="after-lastIndexOf">
  <xsl:with-param name="string" select="properties/packageName"/><xsl:with-param name="char" select="'.'"/>
  </xsl:call-template></xsl:otherwise></xsl:choose>
</xsl:variable>
<xsl:if test="string-length($shortName)=0 or string-length($shortName)&gt;8"><xsl:message terminate="yes">Invalid short name</xsl:message></xsl:if>

<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDGameSoftwareInfo = {}
package.loaded["org.allbinary.game.canvas.GDGameSoftwareInfo"] = GDGameSoftwareInfo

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

local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local SoftwareInformation = java_lazy("org.allbinary.logic.system.SoftwareInformation")
local ClientInformation = java_lazy("org.allbinary.logic.system.security.licensing.ClientInformation")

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

-- class table GDGameSoftwareInfo is declared before the requires
GDGameSoftwareInfo.__index = GDGameSoftwareInfo
GDGameSoftwareInfo.className = "GDGameSoftwareInfo"
GDGameSoftwareInfo.javaClassName = "org.allbinary.game.canvas.GDGameSoftwareInfo"

function GDGameSoftwareInfo._jinit(self)
    return self
end

function GDGameSoftwareInfo.new()
    return GDGameSoftwareInfo._jinit(setmetatable({}, GDGameSoftwareInfo))
end


function GDGameSoftwareInfo.setTempClientInformation(clientInformation)
        GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION = clientInformation
end


function GDGameSoftwareInfo.getInstance()
        return GDGameSoftwareInfo.SINGLETON
end

GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION = NullUtil.getInstance().NULL_OBJECT
GDGameSoftwareInfo.SINGLETON = SoftwareInformation.new("</xsl:text><xsl:value-of select="properties/packageName"/><xsl:text>.GDGame", "1.2.0", "</xsl:text><xsl:value-of select="$shortName"/><xsl:text>")

return GDGameSoftwareInfo

</xsl:text>
</xsl:template>
</xsl:stylesheet>
