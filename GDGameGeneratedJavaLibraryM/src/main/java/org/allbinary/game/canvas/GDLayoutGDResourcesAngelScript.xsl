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
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonAngelScript.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectResourcesAngelScript.xsl" />
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:call-template name="gd-resources">
                <xsl:with-param name="index" select="$index" />
                <xsl:with-param name="class" select="concat('GD', $index, 'SpecialAnimationGDResources')" />
                <xsl:with-param name="factory" select="concat('GD', $index, 'GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory')" />
                <xsl:with-param name="resources" select="concat('GD', $index, 'SpecialAnimationResources')" />
            </xsl:call-template>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
