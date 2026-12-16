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
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonJulia.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneAnimationJulia.xsl" />
    <xsl:template match="/game">
        <xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.special.SpecialAnimation
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.color.BasicColorSetUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.game.layout.GDUtil

# extends GDSpecialAnimation: fields supplied by JuliaDesktopClasses
mutable struct GDGlobalsSpecialAnimation &lt;: JObject
    sceneNullUtil::Any
    sceneGlobals::Any
    GDGlobalsSpecialAnimation() = new()
end
</xsl:text>
        <xsl:call-template name="jl-singleton">
            <xsl:with-param name="class" select="'GDGlobalsSpecialAnimation'" />
            <xsl:with-param name="eager" select="true()" />
        </xsl:call-template>
        <xsl:text>function initGDGlobalsSpecialAnimation(this::GDGlobalsSpecialAnimation)
    jInitBase(:GDSpecialAnimation, this)
    this.sceneNullUtil = AllBinary.getInstance(NullUtil)
    this.sceneGlobals = AllBinary.getInstance(GDGameGlobals)
    nothing
end

function process(this::GDGlobalsSpecialAnimation, timeDelta)
    globals = this.sceneGlobals
</xsl:text>
        <xsl:call-template name="animation-objects"><xsl:with-param name="state" select="'this.sceneGlobals'" /></xsl:call-template>
        <xsl:text>    nothing
end
</xsl:text>
        <xsl:call-template name="animation-layer-methods"><xsl:with-param name="class" select="'GDGlobalsSpecialAnimation'" /></xsl:call-template>
        <xsl:text>function paint(this::GDGlobalsSpecialAnimation, graphics::jOverloadType(:Graphics), x, y)
</xsl:text>
        <xsl:call-template name="animation-color" />
        <xsl:text>    nothing
end
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
