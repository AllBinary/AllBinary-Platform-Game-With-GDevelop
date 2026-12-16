<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">AngelScript desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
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
// package org.allbinary.game.level

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder : JObjectBase, LayerInterfaceVisitor
{
    LogUtil@ logUtil;
    CommonStrings@ commonStrings_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder;
    CommonSeps@ commonSeps_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder;
    BasicColor@[]@ COLORS_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder;
    GDResources@ gdResources_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder;
    AllBinaryGameLayerManager@ layerManager_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder;
    int generatedWidth_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder;
    int generatedHeight_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder;

    // Java field initializers run after the super constructor
    void jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonStrings_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = CommonStrings::getInstance();
    @this.commonSeps_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = CommonSeps::getInstance();
    @this.COLORS_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = array&lt;BasicColor@&gt; = {BasicColorFactory::getInstance().RED, BasicColorFactory::getInstance().GREEN};
    @this.gdResources_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = GDResources::getInstance();
    
    
    
    }
    

    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder@ jinit_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder(AllBinaryGameLayerManager@ layerManager)
    {
        this.jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder();
        @this.layerManager_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = layerManager;
        return this;
    }
    

    void init()
    {
        float scale = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil::getInstance().scale;
        int scaleLayout = </xsl:text><xsl:value-of select="1 + number(contains(name, 'Scaled'))"/><xsl:text>;
        float scaleTouchButtons = </xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>GDConfig::getInstance().getGameScale(</xsl:text><xsl:value-of select="/game/properties/scale/android"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/html"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/j2se"/><xsl:text>)</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>1.0f</xsl:text></xsl:if>
<xsl:text>;
        LayerInterfaceFactory@ layerInterfaceFactory = LayerInterfaceFactory::getInstance();
        layerInterfaceFactory.init();
        @TempMovementBehaviorFactory::getInstance().movementBehavior = TempNoMapMovementBehavior::getInstance();
        ArtificialIntelligenceInterfaceFactoryInterfaceFactory@ artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory::getInstance();
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear();
    }
    

    void build()
    {
        this.init();
    }
    

    void visit(AllBinaryLayer@ layerInterface)
    {
        layerInterface.setVisible(true);
        this.layerManager_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.append(layerInterface);
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
