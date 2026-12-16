<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">D desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
<xsl:text>/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
module org_allbinary_game_level_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder;

import jall;
static import org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterfaceFactory;
static import org_allbinary_game_canvas_GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_special_TempNoMapMovementBehavior;
static import org_allbinary_game_layer_special_TempMovementBehaviorFactory;
static import org_allbinary_game_gd_resource_GDResources;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_LayerInterfaceFactory;
static import org_allbinary_layer_LayerInterfaceVisitor;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;</xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>
static import org_allbinary_game_layout_GDConfig;</xsl:text></xsl:if>
<xsl:text>

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder : JObjectBase, org_allbinary_layer_LayerInterfaceVisitor.LayerInterfaceVisitor
{
    alias ArtificialIntelligenceInterfaceFactoryInterfaceFactory = org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterfaceFactory.ArtificialIntelligenceInterfaceFactoryInterfaceFactory;
    alias GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil = org_allbinary_game_canvas_GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias TempNoMapMovementBehavior = org_allbinary_game_layer_special_TempNoMapMovementBehavior.TempNoMapMovementBehavior;
    alias TempMovementBehaviorFactory = org_allbinary_game_layer_special_TempMovementBehaviorFactory.TempMovementBehaviorFactory;
    alias GDResources = org_allbinary_game_gd_resource_GDResources.GDResources;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias LayerInterfaceFactory = org_allbinary_layer_LayerInterfaceFactory.LayerInterfaceFactory;
    alias LayerInterfaceVisitor = org_allbinary_layer_LayerInterfaceVisitor.LayerInterfaceVisitor;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;</xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>
    alias GDConfig = org_allbinary_game_layout_GDConfig.GDConfig;</xsl:text></xsl:if>
<xsl:text>
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private CommonSeps commonSeps;
    private BasicColor[] COLORS;
    private GDResources gdResources;
    private AllBinaryGameLayerManager layerManager;
    private int generatedWidth;
    private int generatedHeight;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.COLORS = jtyped(cast(BasicColor[])[BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().GREEN]);
    this.gdResources = GDResources.getInstance();
}
    

    this(AllBinaryGameLayerManager layerManager)
    {
        this.jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder();
        this.layerManager = layerManager;
    }
    

    void init_()
    {
        float scale = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.getInstance().scale;
        int scaleLayout = </xsl:text><xsl:value-of select="1 + number(contains(name, 'Scaled'))"/><xsl:text>;
        float scaleTouchButtons = </xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="/game/properties/scale/android"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/html"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/j2se"/><xsl:text>)</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>1.0f</xsl:text></xsl:if>
<xsl:text>;
        LayerInterfaceFactory layerInterfaceFactory = LayerInterfaceFactory.getInstance();
        layerInterfaceFactory.init_();
        TempMovementBehaviorFactory.getInstance().movementBehavior = TempNoMapMovementBehavior.getInstance();
        ArtificialIntelligenceInterfaceFactoryInterfaceFactory artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance();
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear();
    }
    

    void build()
    {
        this.init_();
    }
    

    void visit(AllBinaryLayer layerInterface)
    {
        layerInterface.setVisible(true);
        this.layerManager.append(layerInterface);
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
