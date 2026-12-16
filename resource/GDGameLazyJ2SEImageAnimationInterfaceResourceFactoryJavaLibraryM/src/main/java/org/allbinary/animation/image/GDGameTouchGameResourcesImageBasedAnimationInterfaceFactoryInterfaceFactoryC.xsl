<?xml version="1.0" encoding="UTF-8"?>
<!-- AllBinary Open License Version 1. Copyright (c) 2011 AllBinary. -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonC.xsl"/>
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/animation/GDObjectAnimationsJ2SEC.xsl"/>
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:call-template name="lazyJ2seFactory">
                <xsl:with-param name="layout" select="count(preceding-sibling::layouts)"/>
                <xsl:with-param name="touch" select="true()"/>
            </xsl:call-template>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
