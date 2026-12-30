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
package org.allbinary.game.level;

import jre.io.ByteArrayInputStream;
import jre.io.InputStream;
import jre.util.Arrays;
import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.game.TiledLayer;
import org.allbinary.J2MEUtil;
import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationResources;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.AllBinaryJ2METiledLayer;
import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.game.layer.GDCustomGameLayer;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.special.TempMapMovementBehavior;
import org.allbinary.game.layer.special.TempNoMapMovementBehavior;
import org.allbinary.game.layer.special.TempMovementBehaviorFactory;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.map.GDGeographicMap;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.game.gd.resource.GDLazyResources;
import org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.event.DisplayChangeEvent;
import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler;
import org.allbinary.graphics.displayable.event.DisplayChangeEventListener;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.LayerInterfaceFactory;
import org.allbinary.layer.LayerInterfaceVisitor;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.PlatformAssetManager;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil;
import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
import org.allbinary.media.graphics.geography.map.GeographicMapInterface;
import org.allbinary.media.graphics.geography.map.platform.TileSetToGeographicMapUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.mapeditor.loader.TiledMapLoaderFromJSONFactory;
import org.mapeditor.core.TileLayer;
import org.mapeditor.core.TileSet;
import org.mapeditor.core.TiledMap;
import org.mapeditor.io.GDJSONMapReader;
import org.mapeditor.io.TiledJSONUtil;
import org.allbinary.util.ABHashtable;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;

class GDGamePhase1LevelBuilder implements LayerInterfaceVisitor {
    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final commonSeps : CommonSeps = CommonSeps.getInstance();
    private final COLORS : haxe.ds.Vector&lt;BasicColor&gt; = haxe.ds.Vector.fromArrayCopy(([BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().GREEN] : Array&lt;BasicColor&gt;));
    private final gdResources : GDResources = GDResources.getInstance();
    private final layerManager : AllBinaryGameLayerManager;
    private var generatedWidth : Int = 0;
    private var generatedHeight : Int = 0;
    public function new(layerManager : AllBinaryGameLayerManager) {
        this.layerManager = layerManager;
    }

    // throws Exception
    public function init() : Void {
        final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
        final scaleLayout : Int = 1;
        final scaleTouchButtons : Float = 1.0;
        final layerInterfaceFactory : LayerInterfaceFactory = LayerInterfaceFactory.getInstance();
        layerInterfaceFactory.init();
        TempMovementBehaviorFactory.getInstance().movementBehavior = TempNoMapMovementBehavior.getInstance();
        final artificialIntelligenceInterfaceFactoryInterfaceFactory : ArtificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance();
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear();
    }

    // throws Exception
    public function build() : Void {
        this.init();
    }

    // throws Exception
    public function visit(layerInterface : AllBinaryLayer) : Void {
        layerInterface.setVisible(true);
        this.layerManager.append(layerInterface);
    }

}</xsl:text>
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
package org.allbinary.game.level;

import jre.io.ByteArrayInputStream;
import jre.io.InputStream;
import jre.util.Arrays;
import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.game.TiledLayer;
import org.allbinary.J2MEUtil;
import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1GDObjectsFactory;
import org.allbinary.game.canvas.GD1SpecialAnimationResources;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.AllBinaryJ2METiledLayer;
import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.game.layer.GDCustomGameLayer;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.special.TempMapMovementBehavior;
import org.allbinary.game.layer.special.TempNoMapMovementBehavior;
import org.allbinary.game.layer.special.TempMovementBehaviorFactory;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.map.GDGeographicMap;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.game.gd.resource.GDLazyResources;
import org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.event.DisplayChangeEvent;
import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler;
import org.allbinary.graphics.displayable.event.DisplayChangeEventListener;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.LayerInterfaceFactory;
import org.allbinary.layer.LayerInterfaceVisitor;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.PlatformAssetManager;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil;
import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
import org.allbinary.media.graphics.geography.map.GeographicMapInterface;
import org.allbinary.media.graphics.geography.map.platform.TileSetToGeographicMapUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.mapeditor.loader.TiledMapLoaderFromJSONFactory;
import org.mapeditor.core.TileLayer;
import org.mapeditor.core.TileSet;
import org.mapeditor.core.TiledMap;
import org.mapeditor.io.GDJSONMapReader;
import org.mapeditor.io.TiledJSONUtil;
import org.allbinary.util.ABHashtable;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;

class GDGameTitleLevelBuilder implements LayerInterfaceVisitor {
    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final commonSeps : CommonSeps = CommonSeps.getInstance();
    private final COLORS : haxe.ds.Vector&lt;BasicColor&gt; = haxe.ds.Vector.fromArrayCopy(([BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().GREEN] : Array&lt;BasicColor&gt;));
    private final gdResources : GDResources = GDResources.getInstance();
    private final layerManager : AllBinaryGameLayerManager;
    private var generatedWidth : Int = 0;
    private var generatedHeight : Int = 0;
    public function new(layerManager : AllBinaryGameLayerManager) {
        this.layerManager = layerManager;
    }

    // throws Exception
    public function init() : Void {
        final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
        final scaleLayout : Int = 1;
        final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
        final layerInterfaceFactory : LayerInterfaceFactory = LayerInterfaceFactory.getInstance();
        layerInterfaceFactory.init();
        TempMovementBehaviorFactory.getInstance().movementBehavior = TempNoMapMovementBehavior.getInstance();
        final artificialIntelligenceInterfaceFactoryInterfaceFactory : ArtificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance();
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear();
    }

    // throws Exception
    public function build() : Void {
        this.init();
    }

    // throws Exception
    public function visit(layerInterface : AllBinaryLayer) : Void {
        layerInterface.setVisible(true);
        this.layerManager.append(layerInterface);
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
