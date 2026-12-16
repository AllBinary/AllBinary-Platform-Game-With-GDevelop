<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template name="jl-singleton">
        <xsl:param name="class" />
        <xsl:param name="eager" select="false()" />
        <xsl:text>const </xsl:text><xsl:value-of select="$class" /><xsl:text>_instanceValue = Ref{Any}(nothing)
function staticGet_instance(::Type{</xsl:text><xsl:value-of select="$class" /><xsl:text>})
    </xsl:text><xsl:value-of select="$class" /><xsl:text>_instanceValue[]
end
function staticSet_instance(::Type{</xsl:text><xsl:value-of select="$class" /><xsl:text>}, value)
    </xsl:text><xsl:value-of select="$class" /><xsl:text>_instanceValue[] = value
end

function new</xsl:text><xsl:value-of select="$class" /><xsl:text>()
    initializeJavaClass(</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    this = </xsl:text><xsl:value-of select="$class" /><xsl:text>()
    init</xsl:text><xsl:value-of select="$class" /><xsl:text>(this)
    this
end

function getInstanceOrCreate(::Type{</xsl:text><xsl:value-of select="$class" /><xsl:text>})
    if staticGet_instance(</xsl:text><xsl:value-of select="$class" /><xsl:text>) === nothing
        staticSet_instance(</xsl:text><xsl:value-of select="$class" /><xsl:text>, new</xsl:text><xsl:value-of select="$class" /><xsl:text>())
    end
    staticGet_instance(</xsl:text><xsl:value-of select="$class" /><xsl:text>)
end
function getInstance(::Type{</xsl:text><xsl:value-of select="$class" /><xsl:text>})
</xsl:text>
        <xsl:choose>
            <xsl:when test="$eager">
        <xsl:text>    AllBinary.getInstanceOrCreate(</xsl:text><xsl:value-of select="$class" /><xsl:text>)
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
        <xsl:text>    staticGet_instance(</xsl:text><xsl:value-of select="$class" /><xsl:text>)
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:text>end
</xsl:text>
    </xsl:template>
    <xsl:variable name="jl-lower" select="'abcdefghijklmnopqrstuvwxyz'" />
    <xsl:variable name="jl-upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'" />
    <xsl:output method="text" />
    <xsl:template name="jl-variable-type">
        <xsl:choose>
            <xsl:when test="type = 'boolean'">Bool</xsl:when>
            <xsl:when test="type = 'string' and (contains(name, 'String') or not(number(value) = value))">Any</xsl:when>
            <xsl:when test="contains(name, 'Float')">Float32</xsl:when>
            <xsl:when test="contains(name, 'time') or contains(name, 'Long') or contains(name, 'Time') or contains(name, 'Delay') or contains(name, 'score')">Int64</xsl:when>
            <xsl:otherwise>Int32</xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    <xsl:template name="jl-variables">
        <xsl:param name="declare" select="false()" />
        <xsl:for-each select="variables[type = 'number' or type = 'boolean' or type = 'string']">
            <xsl:variable name="type"><xsl:call-template name="jl-variable-type" /></xsl:variable>
            <xsl:choose>
                <xsl:when test="$declare">
        <xsl:text>    </xsl:text><xsl:value-of select="name" /><xsl:text>::</xsl:text><xsl:value-of select="$type" /><xsl:text>
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:text>    this.</xsl:text><xsl:value-of select="name" /><xsl:text> = </xsl:text>
                    <xsl:choose>
                        <xsl:when test="$type = 'Any' and not(string(value))">""</xsl:when>
                        <xsl:when test="$type = 'Any'"><xsl:text>"</xsl:text><xsl:call-template name="jl-string"><xsl:with-param name="text" select="value" /></xsl:call-template><xsl:text>"</xsl:text></xsl:when>
                        <xsl:when test="$type = 'Bool'"><xsl:value-of select="value" /></xsl:when>
                        <xsl:otherwise><xsl:value-of select="$type" />(<xsl:value-of select="value" />)</xsl:otherwise>
                    </xsl:choose>
                    <xsl:text>&#10;</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="jl-string">
        <xsl:param name="text" />
        <xsl:if test="string-length($text)">
            <xsl:variable name="first" select="substring($text, 1, 1)" />
            <xsl:choose>
                <xsl:when test="$first = '&quot;' or $first = '$' or $first = '\'">\<xsl:value-of select="$first" /></xsl:when>
                <xsl:when test="$first = '&#10;'">\n</xsl:when>
                <xsl:when test="$first = '&#13;'">\r</xsl:when>
                <xsl:otherwise><xsl:value-of select="$first" /></xsl:otherwise>
            </xsl:choose>
            <xsl:call-template name="jl-string"><xsl:with-param name="text" select="substring($text, 2)" /></xsl:call-template>
        </xsl:if>
    </xsl:template>
    <xsl:template name="jl-motion-field">
        <xsl:variable name="type" select="type/value" />
        <xsl:variable name="prefix">
            <xsl:choose>
                <xsl:when test="$type = 'SourisBouton'">mouseButton</xsl:when>
                <xsl:when test="starts-with($type, 'MouseButton')"><xsl:value-of select="concat('m', substring($type, 2))" /></xsl:when>
                <xsl:when test="starts-with($type, 'IsMouseWheelScrolling')"><xsl:value-of select="concat('m', substring($type, 4))" /></xsl:when>
                <xsl:when test="$type = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed'">spriteMultitouchJoystick</xsl:when>
            </xsl:choose>
        </xsl:variable>
        <xsl:value-of select="$prefix" />
    </xsl:template>
</xsl:stylesheet>
