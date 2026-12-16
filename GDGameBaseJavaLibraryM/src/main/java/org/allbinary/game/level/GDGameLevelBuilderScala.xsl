<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">Scala desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
<xsl:text>/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.level

import _root_.java.io.ByteArrayInputStream
import _root_.java.io.InputStream
import _root_.java.util.Arrays
import _root_.javax.microedition.lcdui.Image
import _root_.javax.microedition.lcdui.game.TiledLayer
import _root_.org.allbinary.J2MEUtil
import _root_.org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory
import _root_.org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
import _root_.org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GDObjectsFactory
import _root_.org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationResources
import _root_.org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationGlobals
import _root_.org.allbinary.game.canvas.GDGameGlobals
import _root_.org.allbinary.game.configuration.feature.Features
import _root_.org.allbinary.game.layer.AllBinaryGameLayerManager
import _root_.org.allbinary.game.layer.AllBinaryJ2METiledLayer
import _root_.org.allbinary.game.layer.AllBinaryTiledLayer
import _root_.org.allbinary.game.layer.GDCustomGameLayer
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layer.special.TempMapMovementBehavior
import _root_.org.allbinary.game.layer.special.TempNoMapMovementBehavior
import _root_.org.allbinary.game.layer.special.TempMovementBehaviorFactory
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.game.map.GDGeographicMap
import _root_.org.allbinary.game.rand.MyRandomFactory
import _root_.org.allbinary.game.gd.resource.GDResources
import _root_.org.allbinary.game.gd.resource.GDLazyResources
import _root_.org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition
import _root_.org.allbinary.graphics.color.BasicColor
import _root_.org.allbinary.graphics.color.BasicColorFactory
import _root_.org.allbinary.graphics.displayable.DisplayInfoSingleton
import _root_.org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import _root_.org.allbinary.graphics.displayable.event.DisplayChangeEvent
import _root_.org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
import _root_.org.allbinary.graphics.displayable.event.DisplayChangeEventListener
import _root_.org.allbinary.image.ImageCache
import _root_.org.allbinary.image.ImageCacheFactory
import _root_.org.allbinary.layer.AllBinaryLayer
import _root_.org.allbinary.layer.LayerInterfaceFactory
import _root_.org.allbinary.layer.LayerInterfaceVisitor
import _root_.org.allbinary.string.CommonSeps
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.logic.util.event.AllBinaryEventObject
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.system.PlatformAssetManager
import _root_.org.allbinary.media.graphics.geography.map.BasicGeographicMap
import _root_.org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
import _root_.org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapInterface
import _root_.org.allbinary.media.graphics.geography.map.platform.TileSetToGeographicMapUtil
import _root_.org.allbinary.util.ArrayUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.mapeditor.loader.TiledMapLoaderFromJSONFactory
import _root_.org.mapeditor.core.TileLayer
import _root_.org.mapeditor.core.TileSet
import _root_.org.mapeditor.core.TiledMap
import _root_.org.mapeditor.io.GDJSONMapReader
import _root_.org.mapeditor.io.TiledJSONUtil
import _root_.org.allbinary.util.ABHashtable
import _root_.org.allbinary.AndroidUtil
import _root_.org.allbinary.game.layout.GDConfig

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder(param_layerManager : AllBinaryGameLayerManager) extends LayerInterfaceVisitor {

    val logUtil : LogUtil = LogUtil.getInstance()

    private val commonStrings : CommonStrings = CommonStrings.getInstance()

    private val commonSeps : CommonSeps = CommonSeps.getInstance()

    private val COLORS : Array[BasicColor] = Array[BasicColor](BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().GREEN)

    private val gdResources : GDResources = GDResources.getInstance()

    //private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    private var layerManager : AllBinaryGameLayerManager = scala.compiletime.uninitialized

    private var generatedWidth : Int = scala.compiletime.uninitialized

    private var generatedHeight : Int = scala.compiletime.uninitialized

    //Constructor
    {
        val layerManager : AllBinaryGameLayerManager = param_layerManager
        this.layerManager = layerManager
    }

    def init() : Unit = {
        //final int scale = scale2;
        val scale : Float = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.getInstance().scale
        //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
        val scaleLayout : Int = </xsl:text><xsl:value-of select="1 + number(contains(name, 'Scaled'))"/><xsl:text>
        val scaleTouchButtons : Float = </xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="/game/properties/scale/android"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/html"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/j2se"/><xsl:text>)</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>1.0f</xsl:text></xsl:if>
<xsl:text>
        //this.logUtil.putF(new StringMaker().append("scaleTouchButtons - scale: ").appendfloat(scaleTouchButtons).toString(), this, this.commonStrings.CONSTRUCTOR);            
        val layerInterfaceFactory : LayerInterfaceFactory = LayerInterfaceFactory.getInstance()
        layerInterfaceFactory.init()
        TempMovementBehaviorFactory.getInstance().movementBehavior = TempNoMapMovementBehavior.getInstance()
        // layerInterfaceFactory.add(new RussianInfantryLayerFactory());
        val artificialIntelligenceInterfaceFactoryInterfaceFactory : ArtificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance()
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear()
    }

    //  new BoundBounceAIFactory();
    def build() : Unit = {
        this.init()
    }

    override def visit(layerInterface : AllBinaryLayer) : Unit = {
        layerInterface.setVisible(true)
        this.layerManager.append(layerInterface)
    }

}

object GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder {
}


</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
