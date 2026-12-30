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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


#LayoutGDResources name=Phase1
@java_inherited_overloads
class GD0SpecialAnimationGDResources(SpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("basicColorUtil", None)
        vars(self).setdefault("smallBasicColorCacheFactory", None)
        vars(self).setdefault("globals", None)
        vars(self).setdefault("specialAnimationResources", None)
        vars(self).setdefault("animationInterfaceFactoryInterfaceFactory", None)
        vars(self).setdefault("EnemyGDGameLayerFactoryList", None)
        vars(self).setdefault("Invader1AnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("Invader1ProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("Invader1LayerInfo", None)
        vars(self).setdefault("Invader1RectangleArrayOfArrays", None)
        vars(self).setdefault("Invader2AnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("Invader2ProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("Invader2LayerInfo", None)
        vars(self).setdefault("Invader2RectangleArrayOfArrays", None)
        vars(self).setdefault("Invader3AnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("Invader3ProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("Invader3LayerInfo", None)
        vars(self).setdefault("Invader3RectangleArrayOfArrays", None)
        vars(self).setdefault("ShipAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("ShipProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("ShipLayerInfo", None)
        vars(self).setdefault("ShipRectangleArrayOfArrays", None)
        vars(self).setdefault("BackgroundAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("BackgroundProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("BackgroundLayerInfo", None)
        vars(self).setdefault("BackgroundRectangleArrayOfArrays", None)
        vars(self).setdefault("BulletAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("BulletProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("BulletLayerInfo", None)
        vars(self).setdefault("BulletRectangleArrayOfArrays", None)
        vars(self).setdefault("LeftAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("LeftProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("LeftLayerInfo", None)
        vars(self).setdefault("LeftRectangleArrayOfArrays", None)
        vars(self).setdefault("RightAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("RightProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("RightLayerInfo", None)
        vars(self).setdefault("RightRectangleArrayOfArrays", None)
        vars(self).setdefault("FireAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("FireProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("FireLayerInfo", None)
        vars(self).setdefault("FireRectangleArrayOfArrays", None)
        vars(self).setdefault("ScoreTEXTAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("ScoreTEXTLayerInfo", None)
        vars(self).setdefault("ScoreTEXTRectangleArrayOfArrays", None)
        vars(self).setdefault("ScoreNUMAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("ScoreNUMLayerInfo", None)
        vars(self).setdefault("ScoreNUMRectangleArrayOfArrays", None)
        vars(self).setdefault("UFOAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("UFOProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("UFOLayerInfo", None)
        vars(self).setdefault("UFORectangleArrayOfArrays", None)
        vars(self).setdefault("BombAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("BombProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("BombLayerInfo", None)
        vars(self).setdefault("BombRectangleArrayOfArrays", None)
        vars(self).setdefault("CountAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("CountProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("CountLayerInfo", None)
        vars(self).setdefault("CountRectangleArrayOfArrays", None)
        vars(self).setdefault("BombTextNUMAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("BombTextNUMLayerInfo", None)
        vars(self).setdefault("BombTextNUMRectangleArrayOfArrays", None)
        vars(self).setdefault("BaseAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("BaseProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("BaseLayerInfo", None)
        vars(self).setdefault("BaseRectangleArrayOfArrays", None)
        vars(self).setdefault("Invader1GDGameLayerFactory", None)
        vars(self).setdefault("Invader2GDGameLayerFactory", None)
        vars(self).setdefault("Invader3GDGameLayerFactory", None)
        vars(self).setdefault("ShipGDGameLayerFactory", None)
        vars(self).setdefault("BackgroundGDGameLayerFactory", None)
        vars(self).setdefault("BulletGDGameLayerFactory", None)
        vars(self).setdefault("LeftGDGameLayerFactory", None)
        vars(self).setdefault("RightGDGameLayerFactory", None)
        vars(self).setdefault("FireGDGameLayerFactory", None)
        vars(self).setdefault("ScoreTEXTGDGameLayerFactory", None)
        vars(self).setdefault("ScoreNUMGDGameLayerFactory", None)
        vars(self).setdefault("UFOGDGameLayerFactory", None)
        vars(self).setdefault("BombGDGameLayerFactory", None)
        vars(self).setdefault("CountGDGameLayerFactory", None)
        vars(self).setdefault("BombTextNUMGDGameLayerFactory", None)
        vars(self).setdefault("BaseGDGameLayerFactory", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory import GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        from org.allbinary.game.layer.NullGDGameLayerFactory import NullGDGameLayerFactory
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.basicColorUtil: BasicColorUtil = BasicColorUtil.getInstance()
        self.smallBasicColorCacheFactory: SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.specialAnimationResources: GD0SpecialAnimationResources = GD0SpecialAnimationResources.getInstance()
        self.animationInterfaceFactoryInterfaceFactory: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
        self.EnemyGDGameLayerFactoryList: BasicArrayList = BasicArrayListD()
        if "Invader1AnimationInterfaceFactoryInterfaceArray" not in vars(self): self.Invader1AnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "Invader1ProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.Invader1ProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "Invader1LayerInfo" not in vars(self): self.Invader1LayerInfo: Rectangle = None
        if "Invader1RectangleArrayOfArrays" not in vars(self): self.Invader1RectangleArrayOfArrays: list[list[Rectangle]] = None
        if "Invader2AnimationInterfaceFactoryInterfaceArray" not in vars(self): self.Invader2AnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "Invader2ProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.Invader2ProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "Invader2LayerInfo" not in vars(self): self.Invader2LayerInfo: Rectangle = None
        if "Invader2RectangleArrayOfArrays" not in vars(self): self.Invader2RectangleArrayOfArrays: list[list[Rectangle]] = None
        if "Invader3AnimationInterfaceFactoryInterfaceArray" not in vars(self): self.Invader3AnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "Invader3ProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.Invader3ProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "Invader3LayerInfo" not in vars(self): self.Invader3LayerInfo: Rectangle = None
        if "Invader3RectangleArrayOfArrays" not in vars(self): self.Invader3RectangleArrayOfArrays: list[list[Rectangle]] = None
        if "ShipAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.ShipAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "ShipProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.ShipProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "ShipLayerInfo" not in vars(self): self.ShipLayerInfo: Rectangle = None
        if "ShipRectangleArrayOfArrays" not in vars(self): self.ShipRectangleArrayOfArrays: list[list[Rectangle]] = None
        if "BackgroundAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.BackgroundAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        if "BackgroundProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "BackgroundLayerInfo" not in vars(self): self.BackgroundLayerInfo: Rectangle = None
        if "BackgroundRectangleArrayOfArrays" not in vars(self): self.BackgroundRectangleArrayOfArrays: list[list[Rectangle]] = None
        if "BulletAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.BulletAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "BulletProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.BulletProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "BulletLayerInfo" not in vars(self): self.BulletLayerInfo: Rectangle = None
        if "BulletRectangleArrayOfArrays" not in vars(self): self.BulletRectangleArrayOfArrays: list[list[Rectangle]] = None
        if "LeftAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.LeftAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "LeftProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.LeftProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "LeftLayerInfo" not in vars(self): self.LeftLayerInfo: Rectangle = None
        if "LeftRectangleArrayOfArrays" not in vars(self): self.LeftRectangleArrayOfArrays: list[list[Rectangle]] = None
        if "RightAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.RightAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "RightProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.RightProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "RightLayerInfo" not in vars(self): self.RightLayerInfo: Rectangle = None
        if "RightRectangleArrayOfArrays" not in vars(self): self.RightRectangleArrayOfArrays: list[list[Rectangle]] = None
        if "FireAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.FireAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "FireProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.FireProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "FireLayerInfo" not in vars(self): self.FireLayerInfo: Rectangle = None
        if "FireRectangleArrayOfArrays" not in vars(self): self.FireRectangleArrayOfArrays: list[list[Rectangle]] = None
        if "ScoreTEXTAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.ScoreTEXTAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "ScoreTEXTLayerInfo" not in vars(self): self.ScoreTEXTLayerInfo: Rectangle = None
        if "ScoreTEXTRectangleArrayOfArrays" not in vars(self): self.ScoreTEXTRectangleArrayOfArrays: list[list[Rectangle]] = None
        if "ScoreNUMAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.ScoreNUMAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "ScoreNUMLayerInfo" not in vars(self): self.ScoreNUMLayerInfo: Rectangle = None
        if "ScoreNUMRectangleArrayOfArrays" not in vars(self): self.ScoreNUMRectangleArrayOfArrays: list[list[Rectangle]] = None
        if "UFOAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.UFOAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "UFOProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.UFOProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "UFOLayerInfo" not in vars(self): self.UFOLayerInfo: Rectangle = None
        if "UFORectangleArrayOfArrays" not in vars(self): self.UFORectangleArrayOfArrays: list[list[Rectangle]] = None
        if "BombAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.BombAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "BombProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.BombProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "BombLayerInfo" not in vars(self): self.BombLayerInfo: Rectangle = None
        if "BombRectangleArrayOfArrays" not in vars(self): self.BombRectangleArrayOfArrays: list[list[Rectangle]] = None
        if "CountAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.CountAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "CountProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.CountProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "CountLayerInfo" not in vars(self): self.CountLayerInfo: Rectangle = None
        if "CountRectangleArrayOfArrays" not in vars(self): self.CountRectangleArrayOfArrays: list[list[Rectangle]] = None
        if "BombTextNUMAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.BombTextNUMAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "BombTextNUMLayerInfo" not in vars(self): self.BombTextNUMLayerInfo: Rectangle = None
        if "BombTextNUMRectangleArrayOfArrays" not in vars(self): self.BombTextNUMRectangleArrayOfArrays: list[list[Rectangle]] = None
        if "BaseAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.BaseAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "BaseProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.BaseProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "BaseLayerInfo" not in vars(self): self.BaseLayerInfo: Rectangle = None
        if "BaseRectangleArrayOfArrays" not in vars(self): self.BaseRectangleArrayOfArrays: list[list[Rectangle]] = None
        self.Invader1GDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.Invader2GDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.Invader3GDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.ShipGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.BackgroundGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.BulletGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.LeftGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.RightGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.FireGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.ScoreTEXTGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.ScoreNUMGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.UFOGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.BombGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.CountGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.BombTextNUMGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.BaseGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    

    # throws Exception
    @staticmethod
    def getInstanceOrCreate() -&gt; GD0SpecialAnimationGDResources:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0SpecialAnimationGDResources.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0SpecialAnimationGDResources.instance = GD0SpecialAnimationGDResources()
        return GD0SpecialAnimationGDResources.instance
    

    @staticmethod
    def getInstance() -&gt; GD0SpecialAnimationGDResources:
        return GD0SpecialAnimationGDResources.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
        from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
        from org.allbinary.game.layer.GDCustomGameLayerFactory import GDCustomGameLayerFactory
        from org.allbinary.game.identification.Group import Group
        from org.allbinary.game.layer.GDAnimationBehaviorBaseFactory import GDAnimationBehaviorBaseFactory
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.graphics.color.BasicColor import BasicColor
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        from org.allbinary.game.layer.GDRotationBehaviorFactory import GDRotationBehaviorFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        scale: float = GDConfig.getInstance().getScaleThreed(GD0LayoutUtil.getInstance().scale)
        self.animationInterfaceFactoryInterfaceFactory.init(0)
        colorAsInt: int = 0
        basicColor: BasicColor = None
        size: int = 0
        animationInterfaceFactoryInterfaceComposite1: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.INVADER1_ANIMATION_NAME)
        self.Invader1AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite1: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.INVADER1_PROCEDURAL_ANIMATION_NAME))
        self.Invader1ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.Invader1LayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.INVADER1_RECTANGLE_NAME)
        self.Invader1RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.INVADER1_ANIMATION_NAME)
        Invader1BehaviorList: BasicArrayList = BasicArrayListD()
        self.Invader1GDGameLayerFactory = GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), self.globals.Invader1GDGameLayerList, self.globals.Invader1GDGameLayerDestroyedList, [self.globals.EnemyGroupInterface, self.globals.Invader1GroupInterface], Invader1BehaviorList, self.Invader1AnimationInterfaceFactoryInterfaceArray, self.Invader1ProceduralAnimationInterfaceFactoryInterfaceArray, self.Invader1LayerInfo, self.Invader1RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite2: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.INVADER2_ANIMATION_NAME)
        self.Invader2AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite2: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.INVADER2_PROCEDURAL_ANIMATION_NAME))
        self.Invader2ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.Invader2LayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.INVADER2_RECTANGLE_NAME)
        self.Invader2RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.INVADER2_ANIMATION_NAME)
        Invader2BehaviorList: BasicArrayList = BasicArrayListD()
        self.Invader2GDGameLayerFactory = GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), self.globals.Invader2GDGameLayerList, self.globals.Invader2GDGameLayerDestroyedList, [self.globals.EnemyGroupInterface, self.globals.Invader2GroupInterface], Invader2BehaviorList, self.Invader2AnimationInterfaceFactoryInterfaceArray, self.Invader2ProceduralAnimationInterfaceFactoryInterfaceArray, self.Invader2LayerInfo, self.Invader2RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite3: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.INVADER3_ANIMATION_NAME)
        self.Invader3AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite3: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.INVADER3_PROCEDURAL_ANIMATION_NAME))
        self.Invader3ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.Invader3LayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.INVADER3_RECTANGLE_NAME)
        self.Invader3RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.INVADER3_ANIMATION_NAME)
        Invader3BehaviorList: BasicArrayList = BasicArrayListD()
        self.Invader3GDGameLayerFactory = GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), self.globals.Invader3GDGameLayerList, self.globals.Invader3GDGameLayerDestroyedList, [self.globals.EnemyGroupInterface, self.globals.Invader3GroupInterface], Invader3BehaviorList, self.Invader3AnimationInterfaceFactoryInterfaceArray, self.Invader3ProceduralAnimationInterfaceFactoryInterfaceArray, self.Invader3LayerInfo, self.Invader3RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite4: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.SHIP_ANIMATION_NAME)
        self.ShipAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite4: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.SHIP_PROCEDURAL_ANIMATION_NAME))
        self.ShipProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.ShipLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.SHIP_RECTANGLE_NAME)
        self.ShipRectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.SHIP_ANIMATION_NAME)
        ShipBehaviorList: BasicArrayList = BasicArrayListD()
        self.ShipGDGameLayerFactory = GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), self.globals.ShipGDGameLayerList, self.globals.ShipGDGameLayerDestroyedList, [self.globals.ShipGroupInterface], ShipBehaviorList, self.ShipAnimationInterfaceFactoryInterfaceArray, self.ShipProceduralAnimationInterfaceFactoryInterfaceArray, self.ShipLayerInfo, self.ShipRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite5: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.BACKGROUND_ANIMATION_NAME)
        self.BackgroundAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite5: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME))
        self.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.BackgroundLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.BACKGROUND_RECTANGLE_NAME)
        self.BackgroundRectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.BACKGROUND_ANIMATION_NAME)
        BackgroundBehaviorList: BasicArrayList = BasicArrayListD()
        self.BackgroundGDGameLayerFactory = GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), self.globals.BackgroundGDGameLayerList, self.globals.BackgroundGDGameLayerDestroyedList, [self.globals.BackgroundGroupInterface], BackgroundBehaviorList, self.BackgroundAnimationInterfaceFactoryInterfaceArray, self.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, self.BackgroundLayerInfo, self.BackgroundRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite6: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.BULLET_ANIMATION_NAME)
        self.BulletAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite6.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite6: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.BULLET_PROCEDURAL_ANIMATION_NAME))
        self.BulletProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite6.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.BulletLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.BULLET_RECTANGLE_NAME)
        self.BulletRectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.BULLET_ANIMATION_NAME)
        BulletBehaviorList: BasicArrayList = BasicArrayListD()
        self.BulletGDGameLayerFactory = GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), self.globals.BulletGDGameLayerList, self.globals.BulletGDGameLayerDestroyedList, [self.globals.BulletGroupInterface], BulletBehaviorList, self.BulletAnimationInterfaceFactoryInterfaceArray, self.BulletProceduralAnimationInterfaceFactoryInterfaceArray, self.BulletLayerInfo, self.BulletRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite7: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.LEFT_ANIMATION_NAME)
        self.LeftAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite7.getAnimationInterfaceFactoryInterfaceArray()
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        baseAnimationInterfaceFactoryInterfaceComposite7: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.LEFT_PROCEDURAL_ANIMATION_NAME))
        self.LeftProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite7.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.LeftLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.LEFT_RECTANGLE_NAME)
        self.LeftRectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.LEFT_ANIMATION_NAME)
        LeftBehaviorList: BasicArrayList = BasicArrayListD()
        self.LeftGDGameLayerFactory = GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), self.globals.LeftGDGameLayerList, self.globals.LeftGDGameLayerDestroyedList, [self.globals.LeftGroupInterface], LeftBehaviorList, self.LeftAnimationInterfaceFactoryInterfaceArray, self.LeftProceduralAnimationInterfaceFactoryInterfaceArray, self.LeftLayerInfo, self.LeftRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite8: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.RIGHT_ANIMATION_NAME)
        self.RightAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite8.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite8: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.RIGHT_PROCEDURAL_ANIMATION_NAME))
        self.RightProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite8.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.RightLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.RIGHT_RECTANGLE_NAME)
        self.RightRectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.RIGHT_ANIMATION_NAME)
        RightBehaviorList: BasicArrayList = BasicArrayListD()
        self.RightGDGameLayerFactory = GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), self.globals.RightGDGameLayerList, self.globals.RightGDGameLayerDestroyedList, [self.globals.RightGroupInterface], RightBehaviorList, self.RightAnimationInterfaceFactoryInterfaceArray, self.RightProceduralAnimationInterfaceFactoryInterfaceArray, self.RightLayerInfo, self.RightRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite9: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.FIRE_ANIMATION_NAME)
        self.FireAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite9.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite9: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.FIRE_PROCEDURAL_ANIMATION_NAME))
        self.FireProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite9.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.FireLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.FIRE_RECTANGLE_NAME)
        self.FireRectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.FIRE_ANIMATION_NAME)
        FireBehaviorList: BasicArrayList = BasicArrayListD()
        self.FireGDGameLayerFactory = GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), self.globals.FireGDGameLayerList, self.globals.FireGDGameLayerDestroyedList, [self.globals.FireGroupInterface], FireBehaviorList, self.FireAnimationInterfaceFactoryInterfaceArray, self.FireProceduralAnimationInterfaceFactoryInterfaceArray, self.FireLayerInfo, self.FireRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite10: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.SCORETEXT_ANIMATION_NAME)
        self.ScoreTEXTAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite10.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite10: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.SCORETEXT_PROCEDURAL_ANIMATION_NAME))
        self.ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite10.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.ScoreTEXTLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.SCORETEXT_RECTANGLE_NAME)
        self.ScoreTEXTRectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.SCORETEXT_ANIMATION_NAME)
        ScoreTEXTBehaviorList: BasicArrayList = BasicArrayListD()
        colorAsInt = self.basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor = self.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        ScoreTEXTCustomTextAnimationFactory: CustomTextAnimationFactory = self.ScoreTEXTAnimationInterfaceFactoryInterfaceArray[0]
        ScoreTEXTCustomTextAnimationFactory.basicColor = basicColor
        self.ScoreTEXTLayerInfo.setWidth(int((java_fdiv(ScoreTEXTCustomTextAnimationFactory.getWidth(), scale))))
        self.ScoreTEXTLayerInfo.setHeight(int((ScoreTEXTCustomTextAnimationFactory.getHeight())))
        _java_listener_owner = self
        class _JavaListenerN78175(GDCustomGameLayerFactory):
            
            def __init__(self, *_java_args) -&gt; None:
                super().__init__(*_java_args)
                self.pointFactory: PointFactory = PointFactory.getInstance()
            

            def init(self, gdObject: GDObject, scaleX: float, scaleY: float) -&gt; Rectangle:
                from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
                from org.allbinary.game.layout.GDObject import GDObject
                from org.allbinary.graphics.Rectangle import Rectangle
                customTextAnimationFactory: CustomTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = int((java_fdiv(ScoreTEXTCustomTextAnimationFactory.getWidth(), scale)))
                gdObject.height = int((customTextAnimationFactory.getHeight()))
                rectangle: Rectangle = Rectangle(self.pointFactory.ZERO_ZERO, int((self.layerInfo.getWidth())), int((self.layerInfo.getHeight())))
                return rectangle
        self.ScoreTEXTGDGameLayerFactory = _JavaListenerN78175(NullAnimationFactory.getFactoryInstance(), self.globals.ScoreTEXTGDGameLayerList, self.globals.ScoreTEXTGDGameLayerDestroyedList, [self.globals.ScoreTEXTGroupInterface], ScoreTEXTBehaviorList, self.ScoreTEXTAnimationInterfaceFactoryInterfaceArray, self.ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray, self.ScoreTEXTLayerInfo, self.ScoreTEXTRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())
            
        animationInterfaceFactoryInterfaceComposite11: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.SCORENUM_ANIMATION_NAME)
        self.ScoreNUMAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite11.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite11: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.SCORENUM_PROCEDURAL_ANIMATION_NAME))
        self.ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite11.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.ScoreNUMLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.SCORENUM_RECTANGLE_NAME)
        self.ScoreNUMRectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.SCORENUM_ANIMATION_NAME)
        ScoreNUMBehaviorList: BasicArrayList = BasicArrayListD()
        colorAsInt = self.basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor = self.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        ScoreNUMCustomTextAnimationFactory: CustomTextAnimationFactory = self.ScoreNUMAnimationInterfaceFactoryInterfaceArray[0]
        ScoreNUMCustomTextAnimationFactory.basicColor = basicColor
        self.ScoreNUMLayerInfo.setWidth(int((java_fdiv(ScoreNUMCustomTextAnimationFactory.getWidth(), scale))))
        self.ScoreNUMLayerInfo.setHeight(int((ScoreNUMCustomTextAnimationFactory.getHeight())))
        _java_listener_owner = self
        class _JavaListenerN79648(GDCustomGameLayerFactory):
            
            def __init__(self, *_java_args) -&gt; None:
                super().__init__(*_java_args)
                self.pointFactory: PointFactory = PointFactory.getInstance()
            

            def init(self, gdObject: GDObject, scaleX: float, scaleY: float) -&gt; Rectangle:
                from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
                from org.allbinary.game.layout.GDObject import GDObject
                from org.allbinary.graphics.Rectangle import Rectangle
                customTextAnimationFactory: CustomTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = int((java_fdiv(ScoreNUMCustomTextAnimationFactory.getWidth(), scale)))
                gdObject.height = int((customTextAnimationFactory.getHeight()))
                rectangle: Rectangle = Rectangle(self.pointFactory.ZERO_ZERO, int((self.layerInfo.getWidth())), int((self.layerInfo.getHeight())))
                return rectangle
        self.ScoreNUMGDGameLayerFactory = _JavaListenerN79648(NullAnimationFactory.getFactoryInstance(), self.globals.ScoreNUMGDGameLayerList, self.globals.ScoreNUMGDGameLayerDestroyedList, [self.globals.ScoreNUMGroupInterface], ScoreNUMBehaviorList, self.ScoreNUMAnimationInterfaceFactoryInterfaceArray, self.ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray, self.ScoreNUMLayerInfo, self.ScoreNUMRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            
        animationInterfaceFactoryInterfaceComposite12: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.UFO_ANIMATION_NAME)
        self.UFOAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite12.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite12: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.UFO_PROCEDURAL_ANIMATION_NAME))
        self.UFOProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite12.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.UFOLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.UFO_RECTANGLE_NAME)
        self.UFORectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.UFO_ANIMATION_NAME)
        UFOBehaviorList: BasicArrayList = BasicArrayListD()
        self.UFOGDGameLayerFactory = GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), self.globals.UFOGDGameLayerList, self.globals.UFOGDGameLayerDestroyedList, [self.globals.UFOGroupInterface], UFOBehaviorList, self.UFOAnimationInterfaceFactoryInterfaceArray, self.UFOProceduralAnimationInterfaceFactoryInterfaceArray, self.UFOLayerInfo, self.UFORectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite13: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.BOMB_ANIMATION_NAME)
        self.BombAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite13.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite13: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.BOMB_PROCEDURAL_ANIMATION_NAME))
        self.BombProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite13.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.BombLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.BOMB_RECTANGLE_NAME)
        self.BombRectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.BOMB_ANIMATION_NAME)
        BombBehaviorList: BasicArrayList = BasicArrayListD()
        self.BombGDGameLayerFactory = GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), self.globals.BombGDGameLayerList, self.globals.BombGDGameLayerDestroyedList, [self.globals.BombGroupInterface], BombBehaviorList, self.BombAnimationInterfaceFactoryInterfaceArray, self.BombProceduralAnimationInterfaceFactoryInterfaceArray, self.BombLayerInfo, self.BombRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite14: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.COUNT_ANIMATION_NAME)
        self.CountAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite14.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite14: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.COUNT_PROCEDURAL_ANIMATION_NAME))
        self.CountProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite14.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.CountLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.COUNT_RECTANGLE_NAME)
        self.CountRectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.COUNT_ANIMATION_NAME)
        CountBehaviorList: BasicArrayList = BasicArrayListD()
        colorAsInt = self.basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor = self.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        CountCustomTextAnimationFactory: CustomTextAnimationFactory = self.CountAnimationInterfaceFactoryInterfaceArray[0]
        CountCustomTextAnimationFactory.basicColor = basicColor
        self.CountLayerInfo.setWidth(int((java_fdiv(CountCustomTextAnimationFactory.getWidth(), scale))))
        self.CountLayerInfo.setHeight(int((CountCustomTextAnimationFactory.getHeight())))
        _java_listener_owner = self
        class _JavaListenerN82439(GDCustomGameLayerFactory):
            
            def __init__(self, *_java_args) -&gt; None:
                super().__init__(*_java_args)
                self.pointFactory: PointFactory = PointFactory.getInstance()
            

            def init(self, gdObject: GDObject, scaleX: float, scaleY: float) -&gt; Rectangle:
                from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
                from org.allbinary.game.layout.GDObject import GDObject
                from org.allbinary.graphics.Rectangle import Rectangle
                customTextAnimationFactory: CustomTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = int((java_fdiv(CountCustomTextAnimationFactory.getWidth(), scale)))
                gdObject.height = int((customTextAnimationFactory.getHeight()))
                rectangle: Rectangle = Rectangle(self.pointFactory.ZERO_ZERO, int((self.layerInfo.getWidth())), int((self.layerInfo.getHeight())))
                return rectangle
        self.CountGDGameLayerFactory = _JavaListenerN82439(NullAnimationFactory.getFactoryInstance(), self.globals.CountGDGameLayerList, self.globals.CountGDGameLayerDestroyedList, [self.globals.CountGroupInterface], CountBehaviorList, self.CountAnimationInterfaceFactoryInterfaceArray, self.CountProceduralAnimationInterfaceFactoryInterfaceArray, self.CountLayerInfo, self.CountRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())
            
        animationInterfaceFactoryInterfaceComposite15: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME)
        self.BombTextNUMAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite15.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite15: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME))
        self.BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite15.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.BombTextNUMLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.BOMBTEXTNUM_RECTANGLE_NAME)
        self.BombTextNUMRectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME)
        BombTextNUMBehaviorList: BasicArrayList = BasicArrayListD()
        colorAsInt = self.basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor = self.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        BombTextNUMCustomTextAnimationFactory: CustomTextAnimationFactory = self.BombTextNUMAnimationInterfaceFactoryInterfaceArray[0]
        BombTextNUMCustomTextAnimationFactory.basicColor = basicColor
        self.BombTextNUMLayerInfo.setWidth(int((java_fdiv(BombTextNUMCustomTextAnimationFactory.getWidth(), scale))))
        self.BombTextNUMLayerInfo.setHeight(int((BombTextNUMCustomTextAnimationFactory.getHeight())))
        _java_listener_owner = self
        class _JavaListenerN83912(GDCustomGameLayerFactory):
            
            def __init__(self, *_java_args) -&gt; None:
                super().__init__(*_java_args)
                self.pointFactory: PointFactory = PointFactory.getInstance()
            

            def init(self, gdObject: GDObject, scaleX: float, scaleY: float) -&gt; Rectangle:
                from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
                from org.allbinary.game.layout.GDObject import GDObject
                from org.allbinary.graphics.Rectangle import Rectangle
                customTextAnimationFactory: CustomTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = int((java_fdiv(BombTextNUMCustomTextAnimationFactory.getWidth(), scale)))
                gdObject.height = int((customTextAnimationFactory.getHeight()))
                rectangle: Rectangle = Rectangle(self.pointFactory.ZERO_ZERO, int((self.layerInfo.getWidth())), int((self.layerInfo.getHeight())))
                return rectangle
        self.BombTextNUMGDGameLayerFactory = _JavaListenerN83912(NullAnimationFactory.getFactoryInstance(), self.globals.BombTextNUMGDGameLayerList, self.globals.BombTextNUMGDGameLayerDestroyedList, [self.globals.BombTextNUMGroupInterface], BombTextNUMBehaviorList, self.BombTextNUMAnimationInterfaceFactoryInterfaceArray, self.BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray, self.BombTextNUMLayerInfo, self.BombTextNUMRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())
            
        animationInterfaceFactoryInterfaceComposite16: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.BASE_ANIMATION_NAME)
        self.BaseAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite16.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite16: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.BASE_PROCEDURAL_ANIMATION_NAME))
        self.BaseProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite16.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.BaseLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.BASE_RECTANGLE_NAME)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        self.BaseRectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.BASE_ANIMATION_NAME)
        BaseBehaviorList: BasicArrayList = BasicArrayListD()
        self.BaseGDGameLayerFactory = GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), self.globals.BaseGDGameLayerList, self.globals.BaseGDGameLayerDestroyedList, [self.globals.BaseGroupInterface], BaseBehaviorList, self.BaseAnimationInterfaceFactoryInterfaceArray, self.BaseProceduralAnimationInterfaceFactoryInterfaceArray, self.BaseLayerInfo, self.BaseRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        self.EnemyGDGameLayerFactoryList.add(self.Invader1GDGameLayerFactory)
        self.EnemyGDGameLayerFactoryList.add(self.Invader2GDGameLayerFactory)
        self.EnemyGDGameLayerFactoryList.add(self.Invader3GDGameLayerFactory)
        self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
# from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
# from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
# from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
# from org.allbinary.animation.RotationAnimationFactory import RotationAnimationFactory
# from org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory import GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
# from org.allbinary.animation.compound.SliderAnimationInterfaceFactory import SliderAnimationInterfaceFactory
# from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
# from org.allbinary.animation.NullRotationAnimationFactory import NullRotationAnimationFactory
# from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
# from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
# from org.allbinary.game.layer.GDCustomGameLayerFactory import GDCustomGameLayerFactory
# from org.allbinary.game.identification.Group import Group
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDSingleAnimationBehaviorFactory import GDSingleAnimationBehaviorFactory
# from org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory import GDIndividualAnimationBehaviorFactory
# from org.allbinary.game.layer.GDAnimationBehaviorBase import GDAnimationBehaviorBase
# from org.allbinary.game.layer.GDAnimationBehaviorBaseFactory import GDAnimationBehaviorBaseFactory
# from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing
# from org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing import GDRectOnlyPrimitiveDrawing
# from org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly import GDPrimitiveDrawingLinesOnly
# from org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory import GDPrimitiveDrawingLinesOnlyAnimationFactory
# from org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory import GDPrimitiveDrawingAnimationFactory
# from org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory import GDRectOnlyPrimitiveDrawingAnimationFactory
# from org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory import GDSoftJoystickAnimationBehaviorBaseFactory
# from org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory import GDSliderAnimationBehaviorFactory
# from org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory import GDTextInputAnimationBehaviorFactory
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.media.ScaleProperties import ScaleProperties
# from org.allbinary.game.layer.GDRotationBehaviorFactory import GDRotationBehaviorFactory
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
# from org.allbinary.game.layer.NullGDGameLayerFactory import NullGDGameLayerFactory
# from org.allbinary.logic.NullUtil import NullUtil
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationResources import GD0SpecialAnimationResources


def _GD0SpecialAnimationGDResources_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0SpecialAnimationGDResources, "instance", _GD0SpecialAnimationGDResources_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


#LayoutGDResources name=Title
@java_inherited_overloads
class GD1SpecialAnimationGDResources(SpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("basicColorUtil", None)
        vars(self).setdefault("smallBasicColorCacheFactory", None)
        vars(self).setdefault("globals", None)
        vars(self).setdefault("specialAnimationResources", None)
        vars(self).setdefault("animationInterfaceFactoryInterfaceFactory", None)
        vars(self).setdefault("BackgroundAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("BackgroundProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("BackgroundLayerInfo", None)
        vars(self).setdefault("BackgroundRectangleArrayOfArrays", None)
        vars(self).setdefault("TitleAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("TitleProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("TitleLayerInfo", None)
        vars(self).setdefault("TitleRectangleArrayOfArrays", None)
        vars(self).setdefault("Instruction1AnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("Instruction1LayerInfo", None)
        vars(self).setdefault("Instruction1RectangleArrayOfArrays", None)
        vars(self).setdefault("Instruction2AnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("Instruction2LayerInfo", None)
        vars(self).setdefault("Instruction2RectangleArrayOfArrays", None)
        vars(self).setdefault("Instruction1bAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray", None)
        vars(self).setdefault("Instruction1bLayerInfo", None)
        vars(self).setdefault("Instruction1bRectangleArrayOfArrays", None)
        vars(self).setdefault("BackgroundGDGameLayerFactory", None)
        vars(self).setdefault("TitleGDGameLayerFactory", None)
        vars(self).setdefault("Instruction1GDGameLayerFactory", None)
        vars(self).setdefault("Instruction2GDGameLayerFactory", None)
        vars(self).setdefault("Instruction1bGDGameLayerFactory", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory import GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
        from org.allbinary.game.layer.NullGDGameLayerFactory import NullGDGameLayerFactory
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.basicColorUtil: BasicColorUtil = BasicColorUtil.getInstance()
        self.smallBasicColorCacheFactory: SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        self.specialAnimationResources: GD1SpecialAnimationResources = GD1SpecialAnimationResources.getInstance()
        self.animationInterfaceFactoryInterfaceFactory: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
        if "BackgroundAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.BackgroundAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "BackgroundProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "BackgroundLayerInfo" not in vars(self): self.BackgroundLayerInfo: Rectangle = None
        if "BackgroundRectangleArrayOfArrays" not in vars(self): self.BackgroundRectangleArrayOfArrays: list[list[Rectangle]] = None
        if "TitleAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.TitleAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "TitleProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.TitleProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "TitleLayerInfo" not in vars(self): self.TitleLayerInfo: Rectangle = None
        if "TitleRectangleArrayOfArrays" not in vars(self): self.TitleRectangleArrayOfArrays: list[list[Rectangle]] = None
        if "Instruction1AnimationInterfaceFactoryInterfaceArray" not in vars(self): self.Instruction1AnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "Instruction1LayerInfo" not in vars(self): self.Instruction1LayerInfo: Rectangle = None
        if "Instruction1RectangleArrayOfArrays" not in vars(self): self.Instruction1RectangleArrayOfArrays: list[list[Rectangle]] = None
        if "Instruction2AnimationInterfaceFactoryInterfaceArray" not in vars(self): self.Instruction2AnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "Instruction2LayerInfo" not in vars(self): self.Instruction2LayerInfo: Rectangle = None
        if "Instruction2RectangleArrayOfArrays" not in vars(self): self.Instruction2RectangleArrayOfArrays: list[list[Rectangle]] = None
        if "Instruction1bAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.Instruction1bAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "Instruction1bLayerInfo" not in vars(self): self.Instruction1bLayerInfo: Rectangle = None
        if "Instruction1bRectangleArrayOfArrays" not in vars(self): self.Instruction1bRectangleArrayOfArrays: list[list[Rectangle]] = None
        self.BackgroundGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.TitleGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.Instruction1GDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.Instruction2GDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        self.Instruction1bGDGameLayerFactory: GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
    

    # throws Exception
    @staticmethod
    def getInstanceOrCreate() -&gt; GD1SpecialAnimationGDResources:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1SpecialAnimationGDResources.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1SpecialAnimationGDResources.instance = GD1SpecialAnimationGDResources()
        return GD1SpecialAnimationGDResources.instance
    

    @staticmethod
    def getInstance() -&gt; GD1SpecialAnimationGDResources:
        return GD1SpecialAnimationGDResources.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
        from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
        from org.allbinary.game.layer.GDCustomGameLayerFactory import GDCustomGameLayerFactory
        from org.allbinary.game.identification.Group import Group
        from org.allbinary.game.layer.GDAnimationBehaviorBaseFactory import GDAnimationBehaviorBaseFactory
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.graphics.color.BasicColor import BasicColor
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        from org.allbinary.game.layer.GDRotationBehaviorFactory import GDRotationBehaviorFactory
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        scale: float = GDConfig.getInstance().getScaleThreed(GD1LayoutUtil.getInstance().scale)
        self.animationInterfaceFactoryInterfaceFactory.init(1)
        colorAsInt: int = 0
        basicColor: BasicColor = None
        size: int = 0
        animationInterfaceFactoryInterfaceComposite1: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.BACKGROUND_ANIMATION_NAME)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        self.BackgroundAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite1: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME))
        self.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.BackgroundLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.BACKGROUND_RECTANGLE_NAME)
        self.BackgroundRectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.BACKGROUND_ANIMATION_NAME)
        BackgroundBehaviorList: BasicArrayList = BasicArrayListD()
        self.BackgroundGDGameLayerFactory = GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), self.globals.BackgroundGDGameLayerList, self.globals.BackgroundGDGameLayerDestroyedList, [self.globals.BackgroundGroupInterface], BackgroundBehaviorList, self.BackgroundAnimationInterfaceFactoryInterfaceArray, self.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, self.BackgroundLayerInfo, self.BackgroundRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite2: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.TITLE_ANIMATION_NAME)
        self.TitleAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite2: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.TITLE_PROCEDURAL_ANIMATION_NAME))
        self.TitleProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.TitleLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.TITLE_RECTANGLE_NAME)
        self.TitleRectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.TITLE_ANIMATION_NAME)
        TitleBehaviorList: BasicArrayList = BasicArrayListD()
        colorAsInt = self.basicColorUtil.getARGB(255, 178, 0, 0)
        basicColor = self.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        TitleCustomTextAnimationFactory: CustomTextAnimationFactory = self.TitleAnimationInterfaceFactoryInterfaceArray[0]
        TitleCustomTextAnimationFactory.basicColor = basicColor
        self.TitleLayerInfo.setWidth(int((java_fdiv(TitleCustomTextAnimationFactory.getWidth(), scale))))
        self.TitleLayerInfo.setHeight(int((TitleCustomTextAnimationFactory.getHeight())))
        _java_listener_owner = self
        class _JavaListenerN70498(GDCustomGameLayerFactory):
            
            def __init__(self, *_java_args) -&gt; None:
                super().__init__(*_java_args)
                self.pointFactory: PointFactory = PointFactory.getInstance()
            

            def init(self, gdObject: GDObject, scaleX: float, scaleY: float) -&gt; Rectangle:
                from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
                from org.allbinary.game.layout.GDObject import GDObject
                from org.allbinary.graphics.Rectangle import Rectangle
                customTextAnimationFactory: CustomTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = int((java_fdiv(TitleCustomTextAnimationFactory.getWidth(), scale)))
                gdObject.height = int((customTextAnimationFactory.getHeight()))
                rectangle: Rectangle = Rectangle(self.pointFactory.ZERO_ZERO, int((self.layerInfo.getWidth())), int((self.layerInfo.getHeight())))
                return rectangle
        self.TitleGDGameLayerFactory = _JavaListenerN70498(NullAnimationFactory.getFactoryInstance(), self.globals.TitleGDGameLayerList, self.globals.TitleGDGameLayerDestroyedList, [self.globals.TitleGroupInterface], TitleBehaviorList, self.TitleAnimationInterfaceFactoryInterfaceArray, self.TitleProceduralAnimationInterfaceFactoryInterfaceArray, self.TitleLayerInfo, self.TitleRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())
            
        animationInterfaceFactoryInterfaceComposite3: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.INSTRUCTION1_ANIMATION_NAME)
        self.Instruction1AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite3: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME))
        self.Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.Instruction1LayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.INSTRUCTION1_RECTANGLE_NAME)
        self.Instruction1RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.INSTRUCTION1_ANIMATION_NAME)
        Instruction1BehaviorList: BasicArrayList = BasicArrayListD()
        colorAsInt = self.basicColorUtil.getARGB(255, 250, 251, 133)
        basicColor = self.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        Instruction1CustomTextAnimationFactory: CustomTextAnimationFactory = self.Instruction1AnimationInterfaceFactoryInterfaceArray[0]
        Instruction1CustomTextAnimationFactory.basicColor = basicColor
        self.Instruction1LayerInfo.setWidth(int((java_fdiv(Instruction1CustomTextAnimationFactory.getWidth(), scale))))
        self.Instruction1LayerInfo.setHeight(int((Instruction1CustomTextAnimationFactory.getHeight())))
        _java_listener_owner = self
        class _JavaListenerN71971(GDCustomGameLayerFactory):
            
            def __init__(self, *_java_args) -&gt; None:
                super().__init__(*_java_args)
                self.pointFactory: PointFactory = PointFactory.getInstance()
            

            def init(self, gdObject: GDObject, scaleX: float, scaleY: float) -&gt; Rectangle:
                from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
                from org.allbinary.game.layout.GDObject import GDObject
                from org.allbinary.graphics.Rectangle import Rectangle
                customTextAnimationFactory: CustomTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = int((java_fdiv(Instruction1CustomTextAnimationFactory.getWidth(), scale)))
                gdObject.height = int((customTextAnimationFactory.getHeight()))
                rectangle: Rectangle = Rectangle(self.pointFactory.ZERO_ZERO, int((self.layerInfo.getWidth())), int((self.layerInfo.getHeight())))
                return rectangle
        self.Instruction1GDGameLayerFactory = _JavaListenerN71971(NullAnimationFactory.getFactoryInstance(), self.globals.Instruction1GDGameLayerList, self.globals.Instruction1GDGameLayerDestroyedList, [self.globals.Instruction1GroupInterface], Instruction1BehaviorList, self.Instruction1AnimationInterfaceFactoryInterfaceArray, self.Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray, self.Instruction1LayerInfo, self.Instruction1RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())
            
        animationInterfaceFactoryInterfaceComposite4: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.INSTRUCTION2_ANIMATION_NAME)
        self.Instruction2AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite4: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME))
        self.Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.Instruction2LayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.INSTRUCTION2_RECTANGLE_NAME)
        self.Instruction2RectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.INSTRUCTION2_ANIMATION_NAME)
        Instruction2BehaviorList: BasicArrayList = BasicArrayListD()
        colorAsInt = self.basicColorUtil.getARGB(255, 145, 218, 76)
        basicColor = self.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        Instruction2CustomTextAnimationFactory: CustomTextAnimationFactory = self.Instruction2AnimationInterfaceFactoryInterfaceArray[0]
        Instruction2CustomTextAnimationFactory.basicColor = basicColor
        self.Instruction2LayerInfo.setWidth(int((java_fdiv(Instruction2CustomTextAnimationFactory.getWidth(), scale))))
        self.Instruction2LayerInfo.setHeight(int((Instruction2CustomTextAnimationFactory.getHeight())))
        _java_listener_owner = self
        class _JavaListenerN73444(GDCustomGameLayerFactory):
            
            def __init__(self, *_java_args) -&gt; None:
                super().__init__(*_java_args)
                self.pointFactory: PointFactory = PointFactory.getInstance()
            

            def init(self, gdObject: GDObject, scaleX: float, scaleY: float) -&gt; Rectangle:
                from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
                from org.allbinary.game.layout.GDObject import GDObject
                from org.allbinary.graphics.Rectangle import Rectangle
                customTextAnimationFactory: CustomTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = int((java_fdiv(Instruction2CustomTextAnimationFactory.getWidth(), scale)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                gdObject.height = int((customTextAnimationFactory.getHeight()))
                rectangle: Rectangle = Rectangle(self.pointFactory.ZERO_ZERO, int((self.layerInfo.getWidth())), int((self.layerInfo.getHeight())))
                return rectangle
        self.Instruction2GDGameLayerFactory = _JavaListenerN73444(NullAnimationFactory.getFactoryInstance(), self.globals.Instruction2GDGameLayerList, self.globals.Instruction2GDGameLayerDestroyedList, [self.globals.Instruction2GroupInterface], Instruction2BehaviorList, self.Instruction2AnimationInterfaceFactoryInterfaceArray, self.Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray, self.Instruction2LayerInfo, self.Instruction2RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())
            
        animationInterfaceFactoryInterfaceComposite5: AnimationInterfaceFactoryInterfaceComposite = self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME)
        self.Instruction1bAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite5: BaseAnimationInterfaceFactoryInterfaceComposite = (self.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(self.specialAnimationResources.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME))
        self.Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray()
        self.Instruction1bLayerInfo = self.animationInterfaceFactoryInterfaceFactory.getRectangle(self.specialAnimationResources.INSTRUCTION1B_RECTANGLE_NAME)
        self.Instruction1bRectangleArrayOfArrays = self.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(self.specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME)
        Instruction1bBehaviorList: BasicArrayList = BasicArrayListD()
        colorAsInt = self.basicColorUtil.getARGB(255, 250, 251, 133)
        basicColor = self.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        Instruction1bCustomTextAnimationFactory: CustomTextAnimationFactory = self.Instruction1bAnimationInterfaceFactoryInterfaceArray[0]
        Instruction1bCustomTextAnimationFactory.basicColor = basicColor
        self.Instruction1bLayerInfo.setWidth(int((java_fdiv(Instruction1bCustomTextAnimationFactory.getWidth(), scale))))
        self.Instruction1bLayerInfo.setHeight(int((Instruction1bCustomTextAnimationFactory.getHeight())))
        _java_listener_owner = self
        class _JavaListenerN74917(GDCustomGameLayerFactory):
            
            def __init__(self, *_java_args) -&gt; None:
                super().__init__(*_java_args)
                self.pointFactory: PointFactory = PointFactory.getInstance()
            

            def init(self, gdObject: GDObject, scaleX: float, scaleY: float) -&gt; Rectangle:
                from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
                from org.allbinary.game.layout.GDObject import GDObject
                from org.allbinary.graphics.Rectangle import Rectangle
                customTextAnimationFactory: CustomTextAnimationFactory = self.animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = int((java_fdiv(Instruction1bCustomTextAnimationFactory.getWidth(), scale)))
                gdObject.height = int((customTextAnimationFactory.getHeight()))
                rectangle: Rectangle = Rectangle(self.pointFactory.ZERO_ZERO, int((self.layerInfo.getWidth())), int((self.layerInfo.getHeight())))
                return rectangle
        self.Instruction1bGDGameLayerFactory = _JavaListenerN74917(NullAnimationFactory.getFactoryInstance(), self.globals.Instruction1bGDGameLayerList, self.globals.Instruction1bGDGameLayerDestroyedList, [self.globals.Instruction1bGroupInterface], Instruction1bBehaviorList, self.Instruction1bAnimationInterfaceFactoryInterfaceArray, self.Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray, self.Instruction1bLayerInfo, self.Instruction1bRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())
            
        self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
# from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
# from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
# from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
# from org.allbinary.animation.RotationAnimationFactory import RotationAnimationFactory
# from org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory import GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
# from org.allbinary.animation.compound.SliderAnimationInterfaceFactory import SliderAnimationInterfaceFactory
# from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
# from org.allbinary.animation.NullRotationAnimationFactory import NullRotationAnimationFactory
# from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
# from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
# from org.allbinary.game.layer.GDCustomGameLayerFactory import GDCustomGameLayerFactory
# from org.allbinary.game.identification.Group import Group
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDSingleAnimationBehaviorFactory import GDSingleAnimationBehaviorFactory
# from org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory import GDIndividualAnimationBehaviorFactory
# from org.allbinary.game.layer.GDAnimationBehaviorBase import GDAnimationBehaviorBase
# from org.allbinary.game.layer.GDAnimationBehaviorBaseFactory import GDAnimationBehaviorBaseFactory
# from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing
# from org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing import GDRectOnlyPrimitiveDrawing
# from org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly import GDPrimitiveDrawingLinesOnly
# from org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory import GDPrimitiveDrawingLinesOnlyAnimationFactory
# from org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory import GDPrimitiveDrawingAnimationFactory
# from org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory import GDRectOnlyPrimitiveDrawingAnimationFactory
# from org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory import GDSoftJoystickAnimationBehaviorBaseFactory
# from org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory import GDSliderAnimationBehaviorFactory
# from org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory import GDTextInputAnimationBehaviorFactory
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.media.ScaleProperties import ScaleProperties
# from org.allbinary.game.layer.GDRotationBehaviorFactory import GDRotationBehaviorFactory
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
# from org.allbinary.game.layer.NullGDGameLayerFactory import NullGDGameLayerFactory
# from org.allbinary.logic.NullUtil import NullUtil
from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
from org.allbinary.game.canvas.GD1SpecialAnimationResources import GD1SpecialAnimationResources


def _GD1SpecialAnimationGDResources_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1SpecialAnimationGDResources, "instance", _GD1SpecialAnimationGDResources_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
