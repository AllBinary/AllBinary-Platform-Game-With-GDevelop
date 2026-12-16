<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">Julia desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
<xsl:text>#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.level
# java-import java.io.ByteArrayInputStream
# java-import java.io.InputStream
# java-import java.util.Arrays
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.game.TiledLayer
# java-import org.allbinary.J2MEUtil
# java-import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory
# java-import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
# java-import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GDObjectsFactory
# java-import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationResources
# java-import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationGlobals
# java-import org.allbinary.game.canvas.GDGameGlobals
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.AllBinaryJ2METiledLayer
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.game.layer.GDCustomGameLayer
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.special.TempMapMovementBehavior
# java-import org.allbinary.game.layer.special.TempNoMapMovementBehavior
# java-import org.allbinary.game.layer.special.TempMovementBehaviorFactory
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.game.map.GDGeographicMap
# java-import org.allbinary.game.rand.MyRandomFactory
# java-import org.allbinary.game.gd.resource.GDResources
# java-import org.allbinary.game.gd.resource.GDLazyResources
# java-import org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
# java-import org.allbinary.graphics.displayable.event.DisplayChangeEvent
# java-import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
# java-import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
# java-import org.allbinary.image.ImageCache
# java-import org.allbinary.image.ImageCacheFactory
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.LayerInterfaceFactory
# java-import org.allbinary.layer.LayerInterfaceVisitor
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.system.PlatformAssetManager
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
# java-import org.allbinary.media.graphics.geography.map.GeographicMapInterface
# java-import org.allbinary.media.graphics.geography.map.platform.TileSetToGeographicMapUtil
# java-import org.allbinary.util.ArrayUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.mapeditor.loader.TiledMapLoaderFromJSONFactory
# java-import org.mapeditor.core.TileLayer
# java-import org.mapeditor.core.TileSet
# java-import org.mapeditor.core.TiledMap
# java-import org.mapeditor.io.GDJSONMapReader
# java-import org.mapeditor.io.TiledJSONUtil
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.AndroidUtil
# java-import org.allbinary.game.layout.GDConfig
# java-interfaces GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder LayerInterfaceVisitor

mutable struct GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder &lt;: JObject
    logUtil::Any
    commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder::Any
    commonSeps_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder::Any
    COLORS_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder::Any
    gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder::Any
    layerManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder::Any
    generatedWidth_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder::Int32
    generatedHeight_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder::Int32
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder() = new(nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0))
end


function initFieldsGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = AllBinary.getInstance(CommonStrings)
    this.commonSeps_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = AllBinary.getInstance(CommonSeps)
    this.COLORS_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = Any[AllBinary.getInstance(BasicColorFactory).RED, AllBinary.getInstance(BasicColorFactory).GREEN]
    this.gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = AllBinary.getInstance(GDResources)
    
    
    
    nothing
end


function initGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder, layerManager::jOverloadType(:AllBinaryGameLayerManager))
        initFieldsGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder(this)
        this.layerManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = layerManager
        nothing
end

function newGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder(layerManager::jOverloadType(:AllBinaryGameLayerManager))
    initializeJavaClass(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder)
    this = GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder()
    initGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder(this, layerManager)
    this
end


function init(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder)
        local scale::Float32 = AllBinary.getInstance(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil).scale
        local scaleLayout::Int32 = (</xsl:text><xsl:value-of select="1 + number(contains(name, 'Scaled'))"/><xsl:text> % Int32)
        local scaleTouchButtons::Float32 = </xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>AllBinary.getGameScale(AllBinary.getInstance(GDConfig), </xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>f0, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>f0, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>f0)</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>1.0f0</xsl:text></xsl:if>
<xsl:text>
        local layerInterfaceFactory = AllBinary.getInstance(LayerInterfaceFactory)
        AllBinary.init(layerInterfaceFactory)
        AllBinary.getInstance(TempMovementBehaviorFactory).movementBehavior = AllBinary.getInstance(TempNoMapMovementBehavior)
        local artificialIntelligenceInterfaceFactoryInterfaceFactory = AllBinary.getInstance(ArtificialIntelligenceInterfaceFactoryInterfaceFactory)
        AllBinary.clear(artificialIntelligenceInterfaceFactoryInterfaceFactory)
        nothing
end


function build(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder)
        AllBinary.init(this)
        nothing
end


function visit(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder, layerInterface::jOverloadType(:AllBinaryLayer))
        AllBinary.setVisible(layerInterface, true)
        AllBinary.append(this.layerManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder, layerInterface)
        nothing
end

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
