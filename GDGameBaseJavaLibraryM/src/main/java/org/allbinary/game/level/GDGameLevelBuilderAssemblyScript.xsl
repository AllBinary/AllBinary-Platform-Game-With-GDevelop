<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameLevelBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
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
// import java.io.ByteArrayInputStream
// import java.io.InputStream
// import java.util.Arrays
// import javax.microedition.lcdui.Image
// import javax.microedition.lcdui.game.TiledLayer
// import org.allbinary.J2MEUtil
// import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory
// import org.allbinary.game.canvas.GD0LayoutUtil
// import org.allbinary.game.canvas.GD0GDObjectsFactory
// import org.allbinary.game.canvas.GD0SpecialAnimationResources
// import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
// import org.allbinary.game.canvas.GDGameGlobals
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.AllBinaryJ2METiledLayer
// import org.allbinary.game.layer.AllBinaryTiledLayer
// import org.allbinary.game.layer.GDCustomGameLayer
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.special.TempMapMovementBehavior
// import org.allbinary.game.layer.special.TempNoMapMovementBehavior
// import org.allbinary.game.layer.special.TempMovementBehaviorFactory
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.map.GDGeographicMap
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.game.gd.resource.GDResources
// import org.allbinary.game.gd.resource.GDLazyResources
// import org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.graphics.displayable.DisplayInfoSingleton
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.graphics.displayable.event.DisplayChangeEvent
// import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
// import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
// import org.allbinary.image.ImageCache
// import org.allbinary.image.ImageCacheFactory
// import org.allbinary.layer.AllBinaryLayer
// import org.allbinary.layer.LayerInterfaceFactory
// import org.allbinary.layer.LayerInterfaceVisitor
// import org.allbinary.string.CommonSeps
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.util.event.AllBinaryEventObject
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.system.PlatformAssetManager
// import org.allbinary.media.graphics.geography.map.BasicGeographicMap
// import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
// import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
// import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// import org.allbinary.media.graphics.geography.map.GeographicMapInterface
// import org.allbinary.media.graphics.geography.map.platform.TileSetToGeographicMapUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.mapeditor.loader.TiledMapLoaderFromJSONFactory
// import org.mapeditor.core.TileLayer
// import org.mapeditor.core.TileSet
// import org.mapeditor.core.TiledMap
// import org.mapeditor.io.GDJSONMapReader
// import org.mapeditor.io.TiledJSONUtil
// import org.allbinary.util.ABHashtable
// import org.allbinary.AndroidUtil
// import org.allbinary.game.layout.GDConfig

@global export class GDGamePhase1LevelBuilder extends JObject implements LayerInterfaceVisitor {

    jclassName(): string {
        return "org.allbinary.game.level.GDGamePhase1LevelBuilder";
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    commonSeps: CommonSeps | null = null;
    COLORS: StaticArray&lt;BasicColor | null&gt; | null = null;
    gdResources: GDResources | null = null;
    layerManager: AllBinaryGameLayerManager | null = null;
    generatedWidth: i32 = 0;
    generatedHeight: i32 = 0;

    jfields_GDGamePhase1LevelBuilder(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.COLORS = StaticArray.fromArray&lt;BasicColor | null&gt;([jnp(BasicColorFactory.getInstance()).RED, jnp(BasicColorFactory.getInstance()).GREEN]);
    this.gdResources = GDResources.getInstance();
    
    this.generatedWidth = 0;
    this.generatedHeight = 0;
    }
    

    jinit_GDGamePhase1LevelBuilder_1(layerManager: AllBinaryGameLayerManager | null): GDGamePhase1LevelBuilder {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDGamePhase1LevelBuilder();
        this.layerManager = layerManager;
        return this;
    }
    

    init(): void {
        if (JThrowable.pending !== null) return;
        let scale: f32 = jnp&lt;GD0LayoutUtil | null&gt;(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) return;
        let scaleLayout: i32 = 1;
        let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
        let layerInterfaceFactory: LayerInterfaceFactory | null = LayerInterfaceFactory.getInstance(); if (JThrowable.pending !== null) return;
        layerInterfaceFactory!.init(); if (JThrowable.pending !== null) return;
        { const jt = TempNoMapMovementBehavior.getInstance(); if (JThrowable.pending !== null) return; jnp&lt;TempMovementBehaviorFactory | null&gt;(TempMovementBehaviorFactory.getInstance()).movementBehavior = jt; }; if (JThrowable.pending !== null) return;
        let artificialIntelligenceInterfaceFactoryInterfaceFactory: ArtificialIntelligenceInterfaceFactoryInterfaceFactory | null = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance(); if (JThrowable.pending !== null) return;
        artificialIntelligenceInterfaceFactoryInterfaceFactory!.clear(); if (JThrowable.pending !== null) return;
    }
    

    build(): void {
        if (JThrowable.pending !== null) return;
        this.init(); if (JThrowable.pending !== null) return;
    }
    

    visit(layerInterface: AllBinaryLayer | null): void {
        if (JThrowable.pending !== null) return;
        layerInterface!.setVisible(true); if (JThrowable.pending !== null) return;
        this.layerManager!.append(layerInterface); if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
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
// import java.io.ByteArrayInputStream
// import java.io.InputStream
// import java.util.Arrays
// import javax.microedition.lcdui.Image
// import javax.microedition.lcdui.game.TiledLayer
// import org.allbinary.J2MEUtil
// import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory
// import org.allbinary.game.canvas.GD1LayoutUtil
// import org.allbinary.game.canvas.GD1GDObjectsFactory
// import org.allbinary.game.canvas.GD1SpecialAnimationResources
// import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
// import org.allbinary.game.canvas.GDGameGlobals
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.AllBinaryJ2METiledLayer
// import org.allbinary.game.layer.AllBinaryTiledLayer
// import org.allbinary.game.layer.GDCustomGameLayer
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.special.TempMapMovementBehavior
// import org.allbinary.game.layer.special.TempNoMapMovementBehavior
// import org.allbinary.game.layer.special.TempMovementBehaviorFactory
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.map.GDGeographicMap
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.game.gd.resource.GDResources
// import org.allbinary.game.gd.resource.GDLazyResources
// import org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.graphics.displayable.DisplayInfoSingleton
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.graphics.displayable.event.DisplayChangeEvent
// import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
// import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
// import org.allbinary.image.ImageCache
// import org.allbinary.image.ImageCacheFactory
// import org.allbinary.layer.AllBinaryLayer
// import org.allbinary.layer.LayerInterfaceFactory
// import org.allbinary.layer.LayerInterfaceVisitor
// import org.allbinary.string.CommonSeps
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.util.event.AllBinaryEventObject
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.system.PlatformAssetManager
// import org.allbinary.media.graphics.geography.map.BasicGeographicMap
// import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
// import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
// import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// import org.allbinary.media.graphics.geography.map.GeographicMapInterface
// import org.allbinary.media.graphics.geography.map.platform.TileSetToGeographicMapUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.mapeditor.loader.TiledMapLoaderFromJSONFactory
// import org.mapeditor.core.TileLayer
// import org.mapeditor.core.TileSet
// import org.mapeditor.core.TiledMap
// import org.mapeditor.io.GDJSONMapReader
// import org.mapeditor.io.TiledJSONUtil
// import org.allbinary.util.ABHashtable
// import org.allbinary.AndroidUtil
// import org.allbinary.game.layout.GDConfig

@global export class GDGameTitleLevelBuilder extends JObject implements LayerInterfaceVisitor {

    jclassName(): string {
        return "org.allbinary.game.level.GDGameTitleLevelBuilder";
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    commonSeps: CommonSeps | null = null;
    COLORS: StaticArray&lt;BasicColor | null&gt; | null = null;
    gdResources: GDResources | null = null;
    layerManager: AllBinaryGameLayerManager | null = null;
    generatedWidth: i32 = 0;
    generatedHeight: i32 = 0;

    jfields_GDGameTitleLevelBuilder(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.COLORS = StaticArray.fromArray&lt;BasicColor | null&gt;([jnp(BasicColorFactory.getInstance()).RED, jnp(BasicColorFactory.getInstance()).GREEN]);
    this.gdResources = GDResources.getInstance();
    
    this.generatedWidth = 0;
    this.generatedHeight = 0;
    }
    

    jinit_GDGameTitleLevelBuilder_1(layerManager: AllBinaryGameLayerManager | null): GDGameTitleLevelBuilder {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDGameTitleLevelBuilder();
        this.layerManager = layerManager;
        return this;
    }
    

    init(): void {
        if (JThrowable.pending !== null) return;
        let scale: f32 = jnp&lt;GD1LayoutUtil | null&gt;(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) return;
        let scaleLayout: i32 = 1;
        let scaleTouchButtons: f32 = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) return;
        let layerInterfaceFactory: LayerInterfaceFactory | null = LayerInterfaceFactory.getInstance(); if (JThrowable.pending !== null) return;
        layerInterfaceFactory!.init(); if (JThrowable.pending !== null) return;
        { const jt = TempNoMapMovementBehavior.getInstance(); if (JThrowable.pending !== null) return; jnp&lt;TempMovementBehaviorFactory | null&gt;(TempMovementBehaviorFactory.getInstance()).movementBehavior = jt; }; if (JThrowable.pending !== null) return;
        let artificialIntelligenceInterfaceFactoryInterfaceFactory: ArtificialIntelligenceInterfaceFactoryInterfaceFactory | null = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance(); if (JThrowable.pending !== null) return;
        artificialIntelligenceInterfaceFactoryInterfaceFactory!.clear(); if (JThrowable.pending !== null) return;
    }
    

    build(): void {
        if (JThrowable.pending !== null) return;
        this.init(); if (JThrowable.pending !== null) return;
    }
    

    visit(layerInterface: AllBinaryLayer | null): void {
        if (JThrowable.pending !== null) return;
        layerInterface!.setVisible(true); if (JThrowable.pending !== null) return;
        this.layerManager!.append(layerInterface); if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
