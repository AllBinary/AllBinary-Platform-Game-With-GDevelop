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
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneAnimationAngelScript.xsl" />
    <xsl:template match="/game">
        <xsl:text>// Generated Code Do Not Modify
class GDGlobalsSpecialAnimation : GDSpecialAnimation
{
    NullUtil@ nullUtil;
    GDGameGlobals@ gameGlobals;

    GDGlobalsSpecialAnimation@ jinit_GDGlobalsSpecialAnimation()
    {
        this.jinit_GDSpecialAnimation();
        @this.nullUtil = NullUtil::getInstance();
        @this.gameGlobals = GDGameGlobals::getInstance();
        return this;
    }

    void process(int64 timeDelta)
    {
</xsl:text>
        <xsl:call-template name="animation-objects"><xsl:with-param name="state" select="'gameGlobals'" /></xsl:call-template>
        <xsl:text>    }

    void paint(Graphics@ graphics, int x, int y)
    {
</xsl:text>
        <xsl:call-template name="animation-color" />
        <xsl:text>    }
}
</xsl:text>
        <xsl:call-template name="as-singleton">
            <xsl:with-param name="class" select="'GDGlobalsSpecialAnimation'" />
            <xsl:with-param name="eager" select="true()" />
        </xsl:call-template>
    </xsl:template>
</xsl:stylesheet>
