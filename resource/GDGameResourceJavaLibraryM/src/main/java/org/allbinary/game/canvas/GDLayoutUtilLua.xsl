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
<xsl:for-each select="$scene"><xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil = {}
package.loaded["org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil"] = </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil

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

local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")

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

-- class table </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil is declared before the requires
</xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil.__index = </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil
</xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil.className = "</xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil"
</xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil.javaClassName = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil"

function </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil:_init_fields()
    self.scale = GDConfig.getInstance():getGameScale(1.0, 1.0, 1.0)
end


function </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil.getInstance()
        return </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil.instance_f
end


function </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil._jinit(self)
    </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil._init_fields(self)
    return self
end

function </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil.new(...)
    local self = setmetatable({}, </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil)
    </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil._jinit(self, ...)
    return self
end

</xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil.instance_f = </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil.new()

return </xsl:text><xsl:value-of select="$gd"/><xsl:text>LayoutUtil

</xsl:text></xsl:for-each>
<xsl:text></xsl:text>
</xsl:template>
</xsl:stylesheet>
