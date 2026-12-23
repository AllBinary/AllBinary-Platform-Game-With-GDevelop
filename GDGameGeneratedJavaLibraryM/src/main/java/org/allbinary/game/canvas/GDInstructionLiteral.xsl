<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <!-- Keep expressions as data. In particular, a quoted GDevelop argument must not
         terminate a generated Java string literal. -->
    <xsl:template name="instructionLiteral">
        <xsl:param name="text"/>
        <xsl:choose>
            <xsl:when test="contains($text, '\')">
                <xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="substring-before($text, '\')"/></xsl:call-template>
                <xsl:text>\\</xsl:text>
                <xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="substring-after($text, '\')"/></xsl:call-template>
            </xsl:when>
            <xsl:when test="contains($text, '&#10;')">
                <xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="substring-before($text, '&#10;')"/></xsl:call-template>
                <xsl:text>\n</xsl:text>
                <xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="substring-after($text, '&#10;')"/></xsl:call-template>
            </xsl:when>
            <xsl:when test="contains($text, '&#13;')">
                <xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="substring-before($text, '&#13;')"/></xsl:call-template>
                <xsl:text>\r</xsl:text>
                <xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="substring-after($text, '&#13;')"/></xsl:call-template>
            </xsl:when>
            <xsl:when test="contains($text, '&quot;')">
                <xsl:value-of select="substring-before($text, '&quot;')" disable-output-escaping="yes"/>
                <xsl:text>\"</xsl:text>
                <xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="substring-after($text, '&quot;')"/></xsl:call-template>
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="$text" disable-output-escaping="yes"/></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
