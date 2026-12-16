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
<xsl:template name="scala-singleton">
        <xsl:param name="class" />
        <xsl:text>object </xsl:text><xsl:value-of select="$class" /><xsl:text> {
    private var instance: </xsl:text><xsl:value-of select="$class" /><xsl:text> = null
    def getInstanceOrCreate(): </xsl:text><xsl:value-of select="$class" /><xsl:text> = {
        if (instance == null) instance = new </xsl:text><xsl:value-of select="$class" /><xsl:text>()
        instance
    }
    def getInstance(): </xsl:text><xsl:value-of select="$class" /><xsl:text> = instance
}
</xsl:text>
    </xsl:template>
    <xsl:variable name="scala-lower" select="'abcdefghijklmnopqrstuvwxyz'" />
    <xsl:variable name="scala-upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'" />
    <xsl:output method="text" />
    <xsl:template name="scala-variable-type">
        <xsl:choose>
            <xsl:when test="type = 'boolean'">Boolean</xsl:when>
            <xsl:when test="type = 'string' and (contains(name, 'String') or not(number(value) = value))">String</xsl:when>
            <xsl:when test="contains(name, 'Float')">Float</xsl:when>
            <xsl:when test="contains(name, 'time') or contains(name, 'Long') or contains(name, 'Time') or contains(name, 'Delay') or contains(name, 'score')">Long</xsl:when>
            <xsl:otherwise>Int</xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    <xsl:template name="scala-variables">
        <xsl:param name="declare" select="false()" />
        <xsl:for-each select="variables[type = 'number' or type = 'boolean' or type = 'string']">
            <xsl:variable name="type"><xsl:call-template name="scala-variable-type" /></xsl:variable>
            <xsl:choose>
                <xsl:when test="$declare">
        <xsl:text>    var </xsl:text><xsl:value-of select="name" /><xsl:text>: </xsl:text><xsl:value-of select="$type" /><xsl:text> = scala.compiletime.uninitialized
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text> = </xsl:text>
                    <xsl:choose>
                        <xsl:when test="$type = 'String' and not(string(value))">""</xsl:when>
                        <xsl:when test="$type = 'String'"><xsl:text>"</xsl:text><xsl:call-template name="scala-string"><xsl:with-param name="text" select="value" /></xsl:call-template><xsl:text>"</xsl:text></xsl:when>
                        <xsl:when test="$type = 'Long'"><xsl:value-of select="value" />L</xsl:when>
                        <xsl:when test="$type = 'Float'"><xsl:value-of select="value" />f</xsl:when>
                        <xsl:otherwise><xsl:value-of select="value" /></xsl:otherwise>
                    </xsl:choose>
                    <xsl:text>&#10;</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="scala-string">
        <xsl:param name="text" />
        <xsl:if test="string-length($text)">
            <xsl:variable name="first" select="substring($text, 1, 1)" />
            <xsl:choose>
                <xsl:when test="$first = '&quot;' or $first = '\'">\<xsl:value-of select="$first" /></xsl:when>
                <xsl:when test="$first = '&#10;'">\n</xsl:when>
                <xsl:when test="$first = '&#13;'">\r</xsl:when>
                <xsl:otherwise><xsl:value-of select="$first" /></xsl:otherwise>
            </xsl:choose>
            <xsl:call-template name="scala-string"><xsl:with-param name="text" select="substring($text, 2)" /></xsl:call-template>
        </xsl:if>
    </xsl:template>
    <xsl:template name="scala-motion-field">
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
