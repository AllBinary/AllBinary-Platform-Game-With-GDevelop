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
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonScala.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneAnimationScala.xsl" />
    <xsl:template match="/game">
        <xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.canvas

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.logic.NullUtil
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.graphics.color.{BasicColorFactory,BasicColorSetUtil}
import _root_.org.allbinary.util.BasicArrayList

class GDGlobalsSpecialAnimation() extends GDSpecialAnimation {
    private val nullUtil = NullUtil.getInstance()
    private val gameGlobals = GDGameGlobals.getInstance()

    def process(timeDelta: Long): Unit = {
        try {
</xsl:text>
        <xsl:call-template name="animation-objects"><xsl:with-param name="state" select="'gameGlobals'" /></xsl:call-template>
        <xsl:text>        } catch {
            case e: Exception => logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e)
        }
    }

</xsl:text>
        <xsl:call-template name="animation-layer-methods"><xsl:with-param name="state" select="'gameGlobals'" /></xsl:call-template>
        <xsl:text>    def paint(graphics: Graphics, x: Int, y: Int): Unit = {
</xsl:text>
        <xsl:call-template name="animation-color" />
        <xsl:text>    }
}

object GDGlobalsSpecialAnimation {
    private val instance = new GDGlobalsSpecialAnimation()
    def getInstance(): GDGlobalsSpecialAnimation = instance
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
