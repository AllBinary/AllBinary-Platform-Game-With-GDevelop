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
<xsl:template name="as-singleton">
        <xsl:param name="class" />
        <xsl:param name="eager" select="false()" />
        <xsl:text>namespace </xsl:text><xsl:value-of select="$class" /><xsl:text>
{
    </xsl:text><xsl:value-of select="$class" /><xsl:text>@ instance;
    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) return;
        jclinitDone = true;
</xsl:text>
        <xsl:if test="$eager">
        <xsl:text>        @instance = </xsl:text><xsl:value-of select="$class" /><xsl:text>().jinit_</xsl:text><xsl:value-of select="$class" /><xsl:text>();
</xsl:text>
        </xsl:if>
        <xsl:text>    }
    </xsl:text><xsl:value-of select="$class" /><xsl:text>@ getInstance()
    {
        jclinit();
        return instance;
    }
</xsl:text>
        <xsl:if test="not($eager)">
        <xsl:text>    </xsl:text><xsl:value-of select="$class" /><xsl:text>@ getInstanceOrCreate()
    {
        jclinit();
        if (instance is null) @instance = </xsl:text><xsl:value-of select="$class" /><xsl:text>().jinit_</xsl:text><xsl:value-of select="$class" /><xsl:text>();
        return instance;
    }
</xsl:text>
        </xsl:if>
        <xsl:text>}
</xsl:text>
    </xsl:template>
    <xsl:variable name="as-lower" select="'abcdefghijklmnopqrstuvwxyz'" />
    <xsl:variable name="as-upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'" />
    <xsl:output method="text" />
    <xsl:template name="as-variable-type">
        <xsl:choose>
            <xsl:when test="type = 'boolean'">bool</xsl:when>
            <xsl:when test="type = 'string' and (contains(name, 'String') or not(number(value) = value))">string</xsl:when>
            <xsl:when test="contains(name, 'Float')">float</xsl:when>
            <xsl:when test="contains(name, 'time') or contains(name, 'Long') or contains(name, 'Time') or contains(name, 'Delay') or contains(name, 'score')">int64</xsl:when>
            <xsl:otherwise>int</xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    <xsl:template name="as-variables">
        <xsl:param name="declare" select="false()" />
        <xsl:for-each select="variables[type = 'number' or type = 'boolean' or type = 'string']">
            <xsl:variable name="type"><xsl:call-template name="as-variable-type" /></xsl:variable>
            <xsl:choose>
                <xsl:when test="$declare">
        <xsl:text>    </xsl:text><xsl:value-of select="$type" /><xsl:text> </xsl:text><xsl:value-of select="name" /><xsl:text>;
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:text>    this.</xsl:text><xsl:value-of select="name" /><xsl:text> = </xsl:text>
                    <xsl:choose>
                        <xsl:when test="$type = 'string' and not(string(value))">StringUtil::getInstance().EMPTY_STRING</xsl:when>
                        <xsl:when test="$type = 'string'"><xsl:text>"</xsl:text><xsl:call-template name="as-string"><xsl:with-param name="text" select="value" /></xsl:call-template><xsl:text>"</xsl:text></xsl:when>
                        <xsl:otherwise><xsl:value-of select="value" /></xsl:otherwise>
                    </xsl:choose>
        <xsl:text>;
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="as-string">
        <xsl:param name="text" />
        <xsl:if test="string-length($text)">
            <xsl:variable name="first" select="substring($text, 1, 1)" />
            <xsl:choose>
                <xsl:when test="$first = '&quot;' or $first = '\'">\<xsl:value-of select="$first" /></xsl:when>
                <xsl:when test="$first = '&#10;'">\n</xsl:when>
                <xsl:when test="$first = '&#13;'">\r</xsl:when>
                <xsl:otherwise><xsl:value-of select="$first" /></xsl:otherwise>
            </xsl:choose>
            <xsl:call-template name="as-string"><xsl:with-param name="text" select="substring($text, 2)" /></xsl:call-template>
        </xsl:if>
    </xsl:template>
    <xsl:template name="as-motion-field">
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
