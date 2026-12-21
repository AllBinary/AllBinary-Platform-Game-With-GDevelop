<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:template match="/game">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="symbolBase" select="(//objects)[19]/name"/>
<xsl:variable name="symbolInstruction1" select="(//objects)[22]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.level;

import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.util.Arrays;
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

@groovy.transform.CompileStatic
public class GDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>LevelBuilder implements LayerInterfaceVisitor {
    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final CommonSeps commonSeps = CommonSeps.getInstance();

    private final BasicColor[] COLORS = new BasicColor[] {BasicColorFactory.getInstance().@RED, BasicColorFactory.getInstance().@GREEN};

    private final GDResources gdResources = GDResources.getInstance();

    //private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    private final AllBinaryGameLayerManager layerManager;

    private int generatedWidth;

    private int generatedHeight;

    public GDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>LevelBuilder(final AllBinaryGameLayerManager layerManager) throws Exception {
        this.@layerManager = layerManager;
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> as Sprite - //With tags  - //With variables  - //With effects 
    public void init() throws Exception {
        //final int scale = scale2;
        final float scale = GD0LayoutUtil.getInstance().@scale;
        //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
        final int scaleLayout = 1;
        final float scaleTouchButtons = 1.0f;
        //this.logUtil.putF(new StringMaker().append("scaleTouchButtons - scale: ").appendfloat(scaleTouchButtons).toString(), this, this.commonStrings.CONSTRUCTOR);            
        final LayerInterfaceFactory layerInterfaceFactory = LayerInterfaceFactory.getInstance();
        layerInterfaceFactory.init();
        TempMovementBehaviorFactory.getInstance().@movementBehavior = TempNoMapMovementBehavior.getInstance();
        // layerInterfaceFactory.add(new RussianInfantryLayerFactory());
        final ArtificialIntelligenceInterfaceFactoryInterfaceFactory artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance();
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear();
    }

    //  new BoundBounceAIFactory();
    public void build() throws Exception {
        this.init();
    }

    @Override
    public void visit(final AllBinaryLayer layerInterface) throws Exception {
        layerInterface.setVisible(true);
        this.layerManager.append(layerInterface);
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.level;

import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.util.Arrays;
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

@groovy.transform.CompileStatic
public class GDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>LevelBuilder implements LayerInterfaceVisitor {
    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final CommonSeps commonSeps = CommonSeps.getInstance();

    private final BasicColor[] COLORS = new BasicColor[] {BasicColorFactory.getInstance().@RED, BasicColorFactory.getInstance().@GREEN};

    private final GDResources gdResources = GDResources.getInstance();

    //private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    private final AllBinaryGameLayerManager layerManager;

    private int generatedWidth;

    private int generatedHeight;

    public GDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>LevelBuilder(final AllBinaryGameLayerManager layerManager) throws Exception {
        this.@layerManager = layerManager;
    }

    //Object name = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b as TextObject::Text - //With tags  - //With variables  - //With effects 
    public void init() throws Exception {
        //final int scale = scale2;
        final float scale = GD1LayoutUtil.getInstance().@scale;
        //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
        final int scaleLayout = 1;
        final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
        //this.logUtil.putF(new StringMaker().append("scaleTouchButtons - scale: ").appendfloat(scaleTouchButtons).toString(), this, this.commonStrings.CONSTRUCTOR);            
        final LayerInterfaceFactory layerInterfaceFactory = LayerInterfaceFactory.getInstance();
        layerInterfaceFactory.init();
        TempMovementBehaviorFactory.getInstance().@movementBehavior = TempNoMapMovementBehavior.getInstance();
        // layerInterfaceFactory.add(new RussianInfantryLayerFactory());
        final ArtificialIntelligenceInterfaceFactoryInterfaceFactory artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance();
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear();
    }

    //  new BoundBounceAIFactory();
    public void build() throws Exception {
        this.init();
    }

    @Override
    public void visit(final AllBinaryLayer layerInterface) throws Exception {
        layerInterface.setVisible(true);
        this.layerManager.append(layerInterface);
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDGameLevelBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
