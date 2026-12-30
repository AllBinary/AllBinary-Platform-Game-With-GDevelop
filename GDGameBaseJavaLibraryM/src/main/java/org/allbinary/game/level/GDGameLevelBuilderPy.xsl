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
<xsl:text>#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.level

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.layer.LayerInterfaceVisitor import LayerInterfaceVisitor


class GDGamePhase1LevelBuilder(LayerInterfaceVisitor):

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.gd.resource.GDResources import GDResources
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.commonSeps: CommonSeps = CommonSeps.getInstance()
        self.COLORS: list[BasicColor] = [BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().GREEN]
        self.gdResources: GDResources = GDResources.getInstance()
        if "layerManager" not in vars(self): self.layerManager: AllBinaryGameLayerManager = None
        if "generatedWidth" not in vars(self): self.generatedWidth: int = 0
        if "generatedHeight" not in vars(self): self.generatedHeight: int = 0
    

    def __init__(self, layerManager: AllBinaryGameLayerManager) -&gt; None:
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        __class__._init_fields(self)
        self.layerManager = layerManager
    

    # throws Exception
    def init(self) -&gt; None:
        from org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory import ArtificialIntelligenceInterfaceFactoryInterfaceFactory
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.layer.special.TempNoMapMovementBehavior import TempNoMapMovementBehavior
        from org.allbinary.game.layer.special.TempMovementBehaviorFactory import TempMovementBehaviorFactory
        from org.allbinary.layer.LayerInterfaceFactory import LayerInterfaceFactory
        scale: float = GD0LayoutUtil.getInstance().scale
        scaleLayout: int = 1
        scaleTouchButtons: float = 1.0
        layerInterfaceFactory: LayerInterfaceFactory = LayerInterfaceFactory.getInstance()
        layerInterfaceFactory.init()
        setattr((_jt0 := TempMovementBehaviorFactory.getInstance()), "movementBehavior", TempNoMapMovementBehavior.getInstance())
        artificialIntelligenceInterfaceFactoryInterfaceFactory: ArtificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance()
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear()
    

    # throws Exception
    def build(self) -&gt; None:
        self.init()
    

    # throws Exception
    def visit(self, layerInterface: AllBinaryLayer) -&gt; None:
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        layerInterface.setVisible(True)
        self.layerManager.append(layerInterface)
# from java.io.ByteArrayInputStream import ByteArrayInputStream
# from java.io.InputStream import InputStream
# from java.util.Arrays import Arrays
# from javax.microedition.lcdui.Image import Image
# from javax.microedition.lcdui.game.TiledLayer import TiledLayer
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory import ArtificialIntelligenceInterfaceFactoryInterfaceFactory
# from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
# from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory
# from org.allbinary.game.canvas.GD0SpecialAnimationResources import GD0SpecialAnimationResources
# from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
# from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.AllBinaryJ2METiledLayer import AllBinaryJ2METiledLayer
# from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
# from org.allbinary.game.layer.GDCustomGameLayer import GDCustomGameLayer
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.special.TempMapMovementBehavior import TempMapMovementBehavior
# from org.allbinary.game.layer.special.TempNoMapMovementBehavior import TempNoMapMovementBehavior
# from org.allbinary.game.layer.special.TempMovementBehaviorFactory import TempMovementBehaviorFactory
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.map.GDGeographicMap import GDGeographicMap
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.game.gd.resource.GDResources import GDResources
# from org.allbinary.game.gd.resource.GDLazyResources import GDLazyResources
# from org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition import StaticTileLayerIntoPositionViewPosition
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent
# from org.allbinary.graphics.displayable.event.DisplayChangeEventHandler import DisplayChangeEventHandler
# from org.allbinary.graphics.displayable.event.DisplayChangeEventListener import DisplayChangeEventListener
# from org.allbinary.image.ImageCache import ImageCache
# from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
# from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
# from org.allbinary.layer.LayerInterfaceFactory import LayerInterfaceFactory
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.system.PlatformAssetManager import PlatformAssetManager
# from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
# from org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil import BasicGeographicMapUtil
# from org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory import BasicGeographicMapCellPositionFactory
# from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
# from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
# from org.allbinary.media.graphics.geography.map.GeographicMapInterface import GeographicMapInterface
# from org.allbinary.media.graphics.geography.map.platform.TileSetToGeographicMapUtil import TileSetToGeographicMapUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.mapeditor.loader.TiledMapLoaderFromJSONFactory import TiledMapLoaderFromJSONFactory
# from org.mapeditor.core.TileLayer import TileLayer
# from org.mapeditor.core.TileSet import TileSet
# from org.mapeditor.core.TiledMap import TiledMap
# from org.mapeditor.io.GDJSONMapReader import GDJSONMapReader
# from org.mapeditor.io.TiledJSONUtil import TiledJSONUtil
# from org.allbinary.util.ABHashtable import ABHashtable
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.game.layout.GDConfig import GDConfig


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.level

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.layer.LayerInterfaceVisitor import LayerInterfaceVisitor


class GDGameTitleLevelBuilder(LayerInterfaceVisitor):

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.gd.resource.GDResources import GDResources
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.commonSeps: CommonSeps = CommonSeps.getInstance()
        self.COLORS: list[BasicColor] = [BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().GREEN]
        self.gdResources: GDResources = GDResources.getInstance()
        if "layerManager" not in vars(self): self.layerManager: AllBinaryGameLayerManager = None
        if "generatedWidth" not in vars(self): self.generatedWidth: int = 0
        if "generatedHeight" not in vars(self): self.generatedHeight: int = 0
    

    def __init__(self, layerManager: AllBinaryGameLayerManager) -&gt; None:
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        __class__._init_fields(self)
        self.layerManager = layerManager
    

    # throws Exception
    def init(self) -&gt; None:
        from org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory import ArtificialIntelligenceInterfaceFactoryInterfaceFactory
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.layer.special.TempNoMapMovementBehavior import TempNoMapMovementBehavior
        from org.allbinary.game.layer.special.TempMovementBehaviorFactory import TempMovementBehaviorFactory
        from org.allbinary.layer.LayerInterfaceFactory import LayerInterfaceFactory
        from org.allbinary.game.layout.GDConfig import GDConfig
        scale: float = GD1LayoutUtil.getInstance().scale
        scaleLayout: int = 1
        scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        layerInterfaceFactory: LayerInterfaceFactory = LayerInterfaceFactory.getInstance()
        layerInterfaceFactory.init()
        setattr((_jt0 := TempMovementBehaviorFactory.getInstance()), "movementBehavior", TempNoMapMovementBehavior.getInstance())
        artificialIntelligenceInterfaceFactoryInterfaceFactory: ArtificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance()
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear()
    

    # throws Exception
    def build(self) -&gt; None:
        self.init()
    

    # throws Exception
    def visit(self, layerInterface: AllBinaryLayer) -&gt; None:
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        layerInterface.setVisible(True)
        self.layerManager.append(layerInterface)
# from java.io.ByteArrayInputStream import ByteArrayInputStream
# from java.io.InputStream import InputStream
# from java.util.Arrays import Arrays
# from javax.microedition.lcdui.Image import Image
# from javax.microedition.lcdui.game.TiledLayer import TiledLayer
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory import ArtificialIntelligenceInterfaceFactoryInterfaceFactory
# from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
# from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory
# from org.allbinary.game.canvas.GD1SpecialAnimationResources import GD1SpecialAnimationResources
# from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
# from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.AllBinaryJ2METiledLayer import AllBinaryJ2METiledLayer
# from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
# from org.allbinary.game.layer.GDCustomGameLayer import GDCustomGameLayer
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.special.TempMapMovementBehavior import TempMapMovementBehavior
# from org.allbinary.game.layer.special.TempNoMapMovementBehavior import TempNoMapMovementBehavior
# from org.allbinary.game.layer.special.TempMovementBehaviorFactory import TempMovementBehaviorFactory
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.map.GDGeographicMap import GDGeographicMap
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.game.gd.resource.GDResources import GDResources
# from org.allbinary.game.gd.resource.GDLazyResources import GDLazyResources
# from org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition import StaticTileLayerIntoPositionViewPosition
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent
# from org.allbinary.graphics.displayable.event.DisplayChangeEventHandler import DisplayChangeEventHandler
# from org.allbinary.graphics.displayable.event.DisplayChangeEventListener import DisplayChangeEventListener
# from org.allbinary.image.ImageCache import ImageCache
# from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
# from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
# from org.allbinary.layer.LayerInterfaceFactory import LayerInterfaceFactory
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.system.PlatformAssetManager import PlatformAssetManager
# from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
# from org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil import BasicGeographicMapUtil
# from org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory import BasicGeographicMapCellPositionFactory
# from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
# from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
# from org.allbinary.media.graphics.geography.map.GeographicMapInterface import GeographicMapInterface
# from org.allbinary.media.graphics.geography.map.platform.TileSetToGeographicMapUtil import TileSetToGeographicMapUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.mapeditor.loader.TiledMapLoaderFromJSONFactory import TiledMapLoaderFromJSONFactory
# from org.mapeditor.core.TileLayer import TileLayer
# from org.mapeditor.core.TileSet import TileSet
# from org.mapeditor.core.TiledMap import TiledMap
# from org.mapeditor.io.GDJSONMapReader import GDJSONMapReader
# from org.mapeditor.io.TiledJSONUtil import TiledJSONUtil
# from org.allbinary.util.ABHashtable import ABHashtable
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.game.layout.GDConfig import GDConfig


</xsl:text>
</xsl:template>
</xsl:stylesheet>
