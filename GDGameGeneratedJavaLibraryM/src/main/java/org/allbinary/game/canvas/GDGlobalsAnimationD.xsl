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
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonD.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneAnimationD.xsl" />
    <xsl:template match="/game">
        <xsl:text>// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDGlobalsSpecialAnimation;
import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_BasicColorSetUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_canvas_GDGameGlobals;
static import org_allbinary_game_layout_GDUtil;

class GDGlobalsSpecialAnimation : GDSpecialAnimation {
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BasicColorSetUtil = org_allbinary_graphics_color_BasicColorSetUtil.BasicColorSetUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDGameGlobals = org_allbinary_game_canvas_GDGameGlobals.GDGameGlobals;
    alias GDUtil = org_allbinary_game_layout_GDUtil.GDUtil;

</xsl:text>
        <xsl:call-template name="d-singleton">
            <xsl:with-param name="class" select="'GDGlobalsSpecialAnimation'" />
            <xsl:with-param name="eager" select="true()" />
        </xsl:call-template>
        <xsl:text>    private NullUtil nullUtil;
    private GDGameGlobals gameGlobals;

    this() {
        super();
        this.nullUtil = NullUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
    }

    alias process = GDSpecialAnimation.process;
    void process(long timeDelta) {
        try {
</xsl:text>
        <xsl:call-template name="animation-objects"><xsl:with-param name="state" select="'gameGlobals'" /></xsl:call-template>
        <xsl:text>        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
    }

</xsl:text>
        <xsl:call-template name="animation-layer-methods"><xsl:with-param name="state" select="'gameGlobals'" /></xsl:call-template>
        <xsl:text>    void paint(Graphics graphics, int x, int y) {
</xsl:text>
        <xsl:call-template name="animation-color" />
        <xsl:text>    }
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
