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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
# Generated Code Do Not Modify
# package org.allbinary.animation.image

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory import BaseResourceAnimationInterfaceFactoryInterfaceFactory


@java_inherited_overloads
class GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(BaseResourceAnimationInterfaceFactoryInterfaceFactory):
    def _java_defaults(self):
        vars(self).setdefault("stringUtil", None)
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("specialAnimationResources", None)
        vars(self).setdefault("scale", 0.0)
        vars(self).setdefault("halfScale", 0.0)
        vars(self).setdefault("scaleTouchButtons", 0.0)
        vars(self).setdefault("animationScale", 0)
        vars(self).setdefault("NaN", 0)
        vars(self).setdefault("angleIncrement", 0)
        vars(self).setdefault("sequenceArray", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.GD0SpecialAnimationResources import GD0SpecialAnimationResources
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.logic.string.StringUtil import StringUtil
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.specialAnimationResources: GD0SpecialAnimationResources = GD0SpecialAnimationResources.getInstance()
        self.scale: float = GD0LayoutUtil.getInstance().scale
        self.halfScale: float = (self.scale) / 2.0
        self.scaleTouchButtons: float = 1.0
        self.animationScale: int = 1
        self.NaN: int = 0
        self.angleIncrement: int = 1
        self.sequenceArray: list[int] = [-1]
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.logic.StdUtil import StdUtil
        super().__init__("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable())
        __class__._init_fields(self)
    

    # throws Exception
    def init_j1(self, level: int) -&gt; None:
        from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
        self.init(ImageCacheFactory.getInstance(), level)
    

    # throws Exception
    def init_j2(self, imageCache: ImageCache, level: int) -&gt; None:
        from org.allbinary.animation.image.GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory import GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.image.ImageCache import ImageCache
        if java_predicate(self, "isInitialized"):
            return
        try:
            gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
            self.addInvader1SpriteAnimations(imageCache)
            self.addInvader2SpriteAnimations(imageCache)
            self.addInvader3SpriteAnimations(imageCache)
            self.addShipSpriteAnimations(imageCache)
            self.addBackgroundSpriteAnimations(imageCache)
            self.addBulletSpriteAnimations(imageCache)
            self.addLeftSpriteAnimations(imageCache)
            self.addRightSpriteAnimations(imageCache)
            self.addFireSpriteAnimations(imageCache)
            self.addScoreTEXTTextObjectAnimations(imageCache)
            self.addScoreNUMTextObjectAnimations(imageCache)
            self.addUFOSpriteAnimations(imageCache)
            self.addBombSpriteAnimations(imageCache)
            self.addCountTextObjectAnimations(imageCache)
            self.addBombTextNUMTextObjectAnimations(imageCache)
            self.addBaseSpriteAnimations(imageCache)
            GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(self.getHashtable(), self.getRectangleHashtable(), self.getRectangleArrayOfArraysHashtable()).init(-1)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        java_super_call(super(), "init", level)

    def init(self, *args):
        implementation = __class__.__dict__.get("init_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().init(*args)
    

    # throws Exception
    def addInvader1SpriteAnimations(self, imageCache: ImageCache) -&gt; None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
        from org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory import AllBinaryJ2SEImageRotationAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        Invader1ImageArray: list[Image] = imageCache.getHashtableP().get(self.specialAnimationResources.INVADER1_IMAGE_ARRAY_NAME)
        if Invader1ImageArray is None:
            raise Exception("Invader1ImageArray was null (This happens 1 time during the initial loading)")
        else:
            self.logUtil.putF("Invader1ImageArray found", self, self.commonStrings.INIT)
        Invader1AnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [LazyImageRotationAnimationFactory(1, 0, AllBinaryJ2SEImageRotationAnimationFactory(Invader1ImageArray[0], Invader1ImageArray[0].getWidth(), Invader1ImageArray[0].getHeight(), self.angleIncrement, IndexedAnimationBehaviorFactory(-1, 1000), True))]
        Invader1ProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.INVADER1_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(Invader1AnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.INVADER1_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(Invader1ProceduralAnimationInterfaceFactoryInterfaceArray))
        Invader1LayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), Invader1ImageArray[0].getHeight(), Invader1ImageArray[0].getHeight())
        self.addRectangle(self.specialAnimationResources.INVADER1_RECTANGLE_NAME, Invader1LayerInfo)
    

    # throws Exception
    def addInvader2SpriteAnimations(self, imageCache: ImageCache) -&gt; None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
        from org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory import AllBinaryJ2SEImageRotationAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        Invader2ImageArray: list[Image] = imageCache.getHashtableP().get(self.specialAnimationResources.INVADER2_IMAGE_ARRAY_NAME)
        if Invader2ImageArray is None:
            raise Exception("Invader2ImageArray was null (This happens 1 time during the initial loading)")
        else:
            self.logUtil.putF("Invader2ImageArray found", self, self.commonStrings.INIT)
        Invader2AnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [LazyImageRotationAnimationFactory(1, 1, AllBinaryJ2SEImageRotationAnimationFactory(Invader2ImageArray[0], Invader2ImageArray[0].getWidth(), Invader2ImageArray[0].getHeight(), self.angleIncrement, IndexedAnimationBehaviorFactory(1, 1000), True))]
        Invader2ProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.INVADER2_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(Invader2AnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.INVADER2_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(Invader2ProceduralAnimationInterfaceFactoryInterfaceArray))
        Invader2LayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), Invader2ImageArray[0].getHeight(), Invader2ImageArray[0].getHeight())
        self.addRectangle(self.specialAnimationResources.INVADER2_RECTANGLE_NAME, Invader2LayerInfo)
        rectangleArrayOfArrays: list[list[Rectangle]] = [[None] * (360) for _ in range(1)]
        hackScale: float = self.scale
        Invader21CollisionMask: Rectangle = Rectangle(self.pointFactory.createXY(java_d2i((0.0 * hackScale)), java_d2i((0.0 * hackScale))), java_d2i((float((48 - 0)) * hackScale)), java_d2i((float((48 - 0)) * hackScale)))
        for index2 in range(0, 1):
            for index in range(0, 360):
                rectangleArrayOfArrays[index2][index] = Invader21CollisionMask
        self.addRectangleArrayOfArrays(self.specialAnimationResources.INVADER2_ANIMATION_NAME, rectangleArrayOfArrays)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    

    # throws Exception
    def addInvader3SpriteAnimations(self, imageCache: ImageCache) -&gt; None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
        from org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory import AllBinaryJ2SEImageRotationAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        Invader3ImageArray: list[Image] = imageCache.getHashtableP().get(self.specialAnimationResources.INVADER3_IMAGE_ARRAY_NAME)
        if Invader3ImageArray is None:
            raise Exception("Invader3ImageArray was null (This happens 1 time during the initial loading)")
        else:
            self.logUtil.putF("Invader3ImageArray found", self, self.commonStrings.INIT)
        Invader3AnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [LazyImageRotationAnimationFactory(1, 2, AllBinaryJ2SEImageRotationAnimationFactory(Invader3ImageArray[0], Invader3ImageArray[0].getWidth(), Invader3ImageArray[0].getHeight(), self.angleIncrement, IndexedAnimationBehaviorFactory(1, 1000), True))]
        Invader3ProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.INVADER3_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(Invader3AnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.INVADER3_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(Invader3ProceduralAnimationInterfaceFactoryInterfaceArray))
        Invader3LayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), Invader3ImageArray[0].getHeight(), Invader3ImageArray[0].getHeight())
        self.addRectangle(self.specialAnimationResources.INVADER3_RECTANGLE_NAME, Invader3LayerInfo)
        rectangleArrayOfArrays: list[list[Rectangle]] = [[None] * (360) for _ in range(1)]
        hackScale: float = self.scale
        Invader31CollisionMask: Rectangle = Rectangle(self.pointFactory.createXY(java_d2i((0.0 * hackScale)), java_d2i((0.0 * hackScale))), java_d2i((float((48 - 0)) * hackScale)), java_d2i((float((48 - 0)) * hackScale)))
        for index2 in range(0, 1):
            for index in range(0, 360):
                rectangleArrayOfArrays[index2][index] = Invader31CollisionMask
        self.addRectangleArrayOfArrays(self.specialAnimationResources.INVADER3_ANIMATION_NAME, rectangleArrayOfArrays)
    

    # throws Exception
    def addShipSpriteAnimations(self, imageCache: ImageCache) -&gt; None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
        from org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory import AllBinaryJ2SEImageRotationAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        ShipImageArray: list[Image] = imageCache.getHashtableP().get(self.specialAnimationResources.SHIP_IMAGE_ARRAY_NAME)
        if ShipImageArray is None:
            raise Exception("ShipImageArray was null (This happens 1 time during the initial loading)")
        else:
            self.logUtil.putF("ShipImageArray found", self, self.commonStrings.INIT)
        ShipAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [LazyImageRotationAnimationFactory(1, 3, AllBinaryJ2SEImageRotationAnimationFactory(ShipImageArray[0], ShipImageArray[0].getWidth(), ShipImageArray[0].getHeight(), self.angleIncrement, IndexedAnimationBehaviorFactory(1, 1000), True))]
        ShipProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.SHIP_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(ShipAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.SHIP_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(ShipProceduralAnimationInterfaceFactoryInterfaceArray))
        ShipLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), ShipImageArray[0].getWidth(), ShipImageArray[0].getHeight())
        self.addRectangle(self.specialAnimationResources.SHIP_RECTANGLE_NAME, ShipLayerInfo)
    

    # throws Exception
    def addBackgroundSpriteAnimations(self, imageCache: ImageCache) -&gt; None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
        from org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory import AllBinaryJ2SEImageRotationAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        from org.allbinary.media.ScaleProperties import ScaleProperties
        BackgroundImageArray: list[Image] = imageCache.getHashtableP().get(self.specialAnimationResources.BACKGROUND_IMAGE_ARRAY_NAME)
        if BackgroundImageArray is None:
            raise Exception("BackgroundImageArray was null (This happens 1 time during the initial loading)")
        else:
            self.logUtil.putF("BackgroundImageArray found", self, self.commonStrings.INIT)
        _java_listener_owner = self
        class _JavaListenerN73078(LazyImageRotationAnimationFactory):
            
            

            def setInitialScale(self, scaleProperties: ScaleProperties) -&gt; None:
                from org.allbinary.media.ScaleProperties import ScaleProperties
                scaleProperties1: ScaleProperties = ScaleProperties()
                scaleProperties1.shouldScale = scaleProperties.shouldScale
                scaleProperties1.scaleX = scaleProperties.scaleX * 116.0 / 100.0
                scaleProperties1.scaleY = scaleProperties.scaleY * 116.0 / 100.0
                scaleProperties1.scaleWidth = java_idiv(((((scaleProperties.scaleWidth * 116) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), 100)
                scaleProperties1.scaleHeight = java_idiv(((((scaleProperties.scaleHeight * 116) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), 100)
                java_super_call(super(), "setInitialScale", scaleProperties1)
        BackgroundAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [_JavaListenerN73078(1, 4, AllBinaryJ2SEImageRotationAnimationFactory(BackgroundImageArray[0], BackgroundImageArray[0].getWidth(), BackgroundImageArray[0].getHeight(), self.angleIncrement, IndexedAnimationBehaviorFactory(1, 1000), True))
            ]
        BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.BACKGROUND_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(BackgroundAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(BackgroundProceduralAnimationInterfaceFactoryInterfaceArray))
        BackgroundLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), 1000, 600)
        self.addRectangle(self.specialAnimationResources.BACKGROUND_RECTANGLE_NAME, BackgroundLayerInfo)
        rectangleArrayOfArrays: list[list[Rectangle]] = [[None] * (360) for _ in range(1)]
        autoScale: float = 1.0
        newX: float = java_divide((BackgroundLayerInfo.getWidth() * 1.44 - BackgroundLayerInfo.getWidth()), 2)
        newY: float = java_divide((BackgroundLayerInfo.getHeight() * 1.44 - BackgroundLayerInfo.getHeight()), 2)
        BackgroundRotationCollisionMask: Rectangle = Rectangle(self.pointFactory.createXY(java_d2i((newX * 3.0 * autoScale)), java_d2i((newY * 3.0 * autoScale))), int((BackgroundLayerInfo.getWidth() * 3 * autoScale)), int((BackgroundLayerInfo.getHeight() * 3 * autoScale)))
        for index2 in range(0, 1):
            for index in range(0, 360):
                rectangleArrayOfArrays[index2][index] = BackgroundRotationCollisionMask
        self.addRectangleArrayOfArrays(self.specialAnimationResources.BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays)
    

    # throws Exception
    def addBulletSpriteAnimations(self, imageCache: ImageCache) -&gt; None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
        from org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory import AllBinaryJ2SEImageRotationAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        BulletImageArray: list[Image] = imageCache.getHashtableP().get(self.specialAnimationResources.BULLET_IMAGE_ARRAY_NAME)
        if BulletImageArray is None:
            raise Exception("BulletImageArray was null (This happens 1 time during the initial loading)")
        else:
            self.logUtil.putF("BulletImageArray found", self, self.commonStrings.INIT)
        BulletAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [LazyImageRotationAnimationFactory(1, 5, AllBinaryJ2SEImageRotationAnimationFactory(BulletImageArray[0], BulletImageArray[0].getWidth(), BulletImageArray[0].getHeight(), self.angleIncrement, IndexedAnimationBehaviorFactory(1, 1000), True))]
        BulletProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.BULLET_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(BulletAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.BULLET_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(BulletProceduralAnimationInterfaceFactoryInterfaceArray))
        BulletLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), BulletImageArray[0].getHeight(), BulletImageArray[0].getHeight())
        self.addRectangle(self.specialAnimationResources.BULLET_RECTANGLE_NAME, BulletLayerInfo)
        rectangleArrayOfArrays: list[list[Rectangle]] = [[None] * (360) for _ in range(1)]
        hackScale: float = self.scale
        Bullet1CollisionMask: Rectangle = Rectangle(self.pointFactory.createXY(java_d2i((0.0 * hackScale)), java_d2i((0.0 * hackScale))), java_d2i((float((8 - 0)) * hackScale)), java_d2i((float((8 - 0)) * hackScale)))
        for index2 in range(0, 1):
            for index in range(0, 360):
                rectangleArrayOfArrays[index2][index] = Bullet1CollisionMask
        self.addRectangleArrayOfArrays(self.specialAnimationResources.BULLET_ANIMATION_NAME, rectangleArrayOfArrays)
    

    # throws Exception
    def addLeftSpriteAnimations(self, imageCache: ImageCache) -&gt; None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
        from org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory import AllBinaryJ2SEImageRotationAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        LeftImageArray: list[Image] = imageCache.getHashtableP().get(self.specialAnimationResources.LEFT_IMAGE_ARRAY_NAME)
        if LeftImageArray is None:
            raise Exception("LeftImageArray was null (This happens 1 time during the initial loading)")
        else:
            self.logUtil.putF("LeftImageArray found", self, self.commonStrings.INIT)
        LeftAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [LazyImageRotationAnimationFactory(1, 6, AllBinaryJ2SEImageRotationAnimationFactory(LeftImageArray[0], LeftImageArray[0].getWidth(), LeftImageArray[0].getHeight(), self.angleIncrement, IndexedAnimationBehaviorFactory(1, 1000), True))]
        LeftProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.LEFT_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(LeftAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.LEFT_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(LeftProceduralAnimationInterfaceFactoryInterfaceArray))
        LeftLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), 128, 128)
        self.addRectangle(self.specialAnimationResources.LEFT_RECTANGLE_NAME, LeftLayerInfo)
        rectangleArrayOfArrays: list[list[Rectangle]] = [[None] * (360) for _ in range(1)]
        autoScale: float = 1.0
        newX: float = java_divide((LeftLayerInfo.getWidth() * 1.44 - LeftLayerInfo.getWidth()), 2)
        newY: float = java_divide((LeftLayerInfo.getHeight() * 1.44 - LeftLayerInfo.getHeight()), 2)
        LeftRotationCollisionMask: Rectangle = Rectangle(self.pointFactory.createXY(java_d2i((newX * 3.0 * autoScale)), java_d2i((newY * 3.0 * autoScale))), int((LeftLayerInfo.getWidth() * 3 * autoScale)), int((LeftLayerInfo.getHeight() * 3 * autoScale)))
        for index2 in range(0, 1):
            for index in range(0, 360):
                rectangleArrayOfArrays[index2][index] = LeftRotationCollisionMask
        self.addRectangleArrayOfArrays(self.specialAnimationResources.LEFT_ANIMATION_NAME, rectangleArrayOfArrays)
    

    # throws Exception
    def addRightSpriteAnimations(self, imageCache: ImageCache) -&gt; None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
        from org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory import AllBinaryJ2SEImageRotationAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        RightImageArray: list[Image] = imageCache.getHashtableP().get(self.specialAnimationResources.RIGHT_IMAGE_ARRAY_NAME)
        if RightImageArray is None:
            raise Exception("RightImageArray was null (This happens 1 time during the initial loading)")
        else:
            self.logUtil.putF("RightImageArray found", self, self.commonStrings.INIT)
        RightAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [LazyImageRotationAnimationFactory(1, 7, AllBinaryJ2SEImageRotationAnimationFactory(RightImageArray[0], RightImageArray[0].getWidth(), RightImageArray[0].getHeight(), self.angleIncrement, IndexedAnimationBehaviorFactory(1, 1000), True))]
        RightProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.RIGHT_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(RightAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.RIGHT_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(RightProceduralAnimationInterfaceFactoryInterfaceArray))
        RightLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), 128, 128)
        self.addRectangle(self.specialAnimationResources.RIGHT_RECTANGLE_NAME, RightLayerInfo)
        rectangleArrayOfArrays: list[list[Rectangle]] = [[None] * (360) for _ in range(1)]
        hackScale: float = self.scale
        Right1CollisionMask: Rectangle = Rectangle(self.pointFactory.createXY(java_d2i((0.0 * hackScale)), java_d2i((0.0 * hackScale))), java_d2i((float((512 - 0)) * hackScale)), java_d2i((float((512 - 0)) * hackScale)))
        for index2 in range(0, 1):
            for index in range(0, 360):
                rectangleArrayOfArrays[index2][index] = Right1CollisionMask
        self.addRectangleArrayOfArrays(self.specialAnimationResources.RIGHT_ANIMATION_NAME, rectangleArrayOfArrays)
    

    # throws Exception
    def addFireSpriteAnimations(self, imageCache: ImageCache) -&gt; None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
        from org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory import AllBinaryJ2SEImageRotationAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        FireImageArray: list[Image] = imageCache.getHashtableP().get(self.specialAnimationResources.FIRE_IMAGE_ARRAY_NAME)
        if FireImageArray is None:
            raise Exception("FireImageArray was null (This happens 1 time during the initial loading)")
        else:
            self.logUtil.putF("FireImageArray found", self, self.commonStrings.INIT)
        FireAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [LazyImageRotationAnimationFactory(1, 8, AllBinaryJ2SEImageRotationAnimationFactory(FireImageArray[0], FireImageArray[0].getWidth(), FireImageArray[0].getHeight(), self.angleIncrement, IndexedAnimationBehaviorFactory(1, 1000), True))]
        FireProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        self.add(self.specialAnimationResources.FIRE_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(FireAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.FIRE_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(FireProceduralAnimationInterfaceFactoryInterfaceArray))
        FireLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), 128, 128)
        self.addRectangle(self.specialAnimationResources.FIRE_RECTANGLE_NAME, FireLayerInfo)
        rectangleArrayOfArrays: list[list[Rectangle]] = [[None] * (360) for _ in range(1)]
        autoScale: float = 1.0
        newX: float = java_divide((FireLayerInfo.getWidth() * 1.44 - FireLayerInfo.getWidth()), 2)
        newY: float = java_divide((FireLayerInfo.getHeight() * 1.44 - FireLayerInfo.getHeight()), 2)
        FireRotationCollisionMask: Rectangle = Rectangle(self.pointFactory.createXY(java_d2i((newX * 3.0 * autoScale)), java_d2i((newY * 3.0 * autoScale))), int((FireLayerInfo.getWidth() * 3 * autoScale)), int((FireLayerInfo.getHeight() * 3 * autoScale)))
        for index2 in range(0, 1):
            for index in range(0, 360):
                rectangleArrayOfArrays[index2][index] = FireRotationCollisionMask
        self.addRectangleArrayOfArrays(self.specialAnimationResources.FIRE_ANIMATION_NAME, rectangleArrayOfArrays)
    

    # throws Exception
    def addScoreTEXTTextObjectAnimations(self, imageCache: ImageCache) -&gt; None:
        from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        ScoreTEXTTextAnimationSize: int = (java_idiv(20 * 3, 2))
        ScoreTEXTAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [CustomTextAnimationFactory("SCORE:", ScoreTEXTTextAnimationSize, AnimationBehaviorFactory.getInstance())]
        ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.SCORETEXT_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(ScoreTEXTAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.SCORETEXT_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray))
        ScoreTEXTLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), (_jw if (_jw := ScoreTEXTTextAnimationSize * (12 - 1)) &lt;= 1073741823 and _jw &gt;= -1073741823 else ((_jw + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), ScoreTEXTTextAnimationSize)
        self.addRectangle(self.specialAnimationResources.SCORETEXT_RECTANGLE_NAME, ScoreTEXTLayerInfo)
    

    # throws Exception
    def addScoreNUMTextObjectAnimations(self, imageCache: ImageCache) -&gt; None:
        from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        ScoreNUMTextAnimationSize: int = (java_idiv(20 * 3, 2))
        ScoreNUMAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [CustomTextAnimationFactory("00000", ScoreNUMTextAnimationSize, AnimationBehaviorFactory.getInstance())]
        ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.SCORENUM_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(ScoreNUMAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.SCORENUM_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray))
        ScoreNUMLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), (_jw if (_jw := ScoreNUMTextAnimationSize * (12 - 1)) &lt;= 1073741823 and _jw &gt;= -1073741823 else ((_jw + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), ScoreNUMTextAnimationSize)
        self.addRectangle(self.specialAnimationResources.SCORENUM_RECTANGLE_NAME, ScoreNUMLayerInfo)
    

    # throws Exception
    def addUFOSpriteAnimations(self, imageCache: ImageCache) -&gt; None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
        from org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory import AllBinaryJ2SEImageRotationAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        UFOImageArray: list[Image] = imageCache.getHashtableP().get(self.specialAnimationResources.UFO_IMAGE_ARRAY_NAME)
        if UFOImageArray is None:
            raise Exception("UFOImageArray was null (This happens 1 time during the initial loading)")
        else:
            self.logUtil.putF("UFOImageArray found", self, self.commonStrings.INIT)
        UFOAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [LazyImageRotationAnimationFactory(1, 11, AllBinaryJ2SEImageRotationAnimationFactory(UFOImageArray[0], UFOImageArray[0].getWidth(), UFOImageArray[0].getHeight(), self.angleIncrement, IndexedAnimationBehaviorFactory(1, 1000), True))]
        UFOProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.UFO_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(UFOAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.UFO_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(UFOProceduralAnimationInterfaceFactoryInterfaceArray))
        UFOLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), UFOImageArray[0].getHeight(), UFOImageArray[0].getHeight())
        self.addRectangle(self.specialAnimationResources.UFO_RECTANGLE_NAME, UFOLayerInfo)
        rectangleArrayOfArrays: list[list[Rectangle]] = [[None] * (360) for _ in range(1)]
        hackScale: float = self.scale
        UFO1CollisionMask: Rectangle = Rectangle(self.pointFactory.createXY(java_d2i((0.0 * hackScale)), java_d2i((0.0 * hackScale))), java_d2i((float((64 - 0)) * hackScale)), java_d2i((float((64 - 0)) * hackScale)))
        for index2 in range(0, 1):
            for index in range(0, 360):
                rectangleArrayOfArrays[index2][index] = UFO1CollisionMask
        self.addRectangleArrayOfArrays(self.specialAnimationResources.UFO_ANIMATION_NAME, rectangleArrayOfArrays)
    

    # throws Exception
    def addBombSpriteAnimations(self, imageCache: ImageCache) -&gt; None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
        from org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory import AllBinaryJ2SEImageRotationAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        BombImageArray: list[Image] = imageCache.getHashtableP().get(self.specialAnimationResources.BOMB_IMAGE_ARRAY_NAME)
        if BombImageArray is None:
            raise Exception("BombImageArray was null (This happens 1 time during the initial loading)")
        else:
            self.logUtil.putF("BombImageArray found", self, self.commonStrings.INIT)
        BombAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [LazyImageRotationAnimationFactory(1, 12, AllBinaryJ2SEImageRotationAnimationFactory(BombImageArray[0], BombImageArray[0].getWidth(), BombImageArray[0].getHeight(), self.angleIncrement, IndexedAnimationBehaviorFactory(1, 1000), True))]
        BombProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.BOMB_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(BombAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.BOMB_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(BombProceduralAnimationInterfaceFactoryInterfaceArray))
        BombLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), BombImageArray[0].getHeight(), BombImageArray[0].getHeight())
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        self.addRectangle(self.specialAnimationResources.BOMB_RECTANGLE_NAME, BombLayerInfo)
        rectangleArrayOfArrays: list[list[Rectangle]] = [[None] * (360) for _ in range(1)]
        hackScale: float = self.scale
        Bomb1CollisionMask: Rectangle = Rectangle(self.pointFactory.createXY(java_d2i((0.0 * hackScale)), java_d2i((0.0 * hackScale))), java_d2i((float((16 - 0)) * hackScale)), java_d2i((float((16 - 0)) * hackScale)))
        for index2 in range(0, 1):
            for index in range(0, 360):
                rectangleArrayOfArrays[index2][index] = Bomb1CollisionMask
        self.addRectangleArrayOfArrays(self.specialAnimationResources.BOMB_ANIMATION_NAME, rectangleArrayOfArrays)
    

    # throws Exception
    def addCountTextObjectAnimations(self, imageCache: ImageCache) -&gt; None:
        from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        CountTextAnimationSize: int = (java_idiv(20 * 3, 2))
        CountAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [CustomTextAnimationFactory("24", CountTextAnimationSize, AnimationBehaviorFactory.getInstance())]
        CountProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.COUNT_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(CountAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.COUNT_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(CountProceduralAnimationInterfaceFactoryInterfaceArray))
        CountLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), (_jw if (_jw := CountTextAnimationSize * (12 - 1)) &lt;= 1073741823 and _jw &gt;= -1073741823 else ((_jw + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), CountTextAnimationSize)
        self.addRectangle(self.specialAnimationResources.COUNT_RECTANGLE_NAME, CountLayerInfo)
    

    # throws Exception
    def addBombTextNUMTextObjectAnimations(self, imageCache: ImageCache) -&gt; None:
        from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        BombTextNUMTextAnimationSize: int = (java_idiv(20 * 3, 2))
        BombTextNUMAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [CustomTextAnimationFactory("Text", BombTextNUMTextAnimationSize, AnimationBehaviorFactory.getInstance())]
        BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(BombTextNUMAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray))
        BombTextNUMLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), (_jw if (_jw := BombTextNUMTextAnimationSize * (12 - 1)) &lt;= 1073741823 and _jw &gt;= -1073741823 else ((_jw + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), BombTextNUMTextAnimationSize)
        self.addRectangle(self.specialAnimationResources.BOMBTEXTNUM_RECTANGLE_NAME, BombTextNUMLayerInfo)
    

    # throws Exception
    def addBaseSpriteAnimations(self, imageCache: ImageCache) -&gt; None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
        from org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory import AllBinaryJ2SEImageRotationAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        BaseImageArray: list[Image] = imageCache.getHashtableP().get(self.specialAnimationResources.BASE_IMAGE_ARRAY_NAME)
        if BaseImageArray is None:
            raise Exception("BaseImageArray was null (This happens 1 time during the initial loading)")
        else:
            self.logUtil.putF("BaseImageArray found", self, self.commonStrings.INIT)
        BaseAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [LazyImageRotationAnimationFactory(1, 15, AllBinaryJ2SEImageRotationAnimationFactory(BaseImageArray[0], BaseImageArray[0].getWidth(), BaseImageArray[0].getHeight(), self.angleIncrement, IndexedAnimationBehaviorFactory(1, 1000), True))]
        BaseProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.BASE_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(BaseAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.BASE_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(BaseProceduralAnimationInterfaceFactoryInterfaceArray))
        BaseLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), BaseImageArray[0].getHeight(), BaseImageArray[0].getHeight())
        self.addRectangle(self.specialAnimationResources.BASE_RECTANGLE_NAME, BaseLayerInfo)
        rectangleArrayOfArrays: list[list[Rectangle]] = [[None] * (360) for _ in range(1)]
        hackScale: float = self.scale
        Base1CollisionMask: Rectangle = Rectangle(self.pointFactory.createXY(java_d2i((0.0 * hackScale)), java_d2i((0.0 * hackScale))), java_d2i((float((5 - 0)) * hackScale)), java_d2i((float((8 - 0)) * hackScale)))
        for index2 in range(0, 1):
            for index in range(0, 360):
                rectangleArrayOfArrays[index2][index] = Base1CollisionMask
        self.addRectangleArrayOfArrays(self.specialAnimationResources.BASE_ANIMATION_NAME, rectangleArrayOfArrays)
    

    def isLoadingLevel(self, level: int) -&gt; bool:
        from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory
        if level == ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel():
            return True
        else:
            return java_super_call(super(), "isLoadingLevel", level)
    

    def isFeature(self) -&gt; bool:
        from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
        features: Features = Features.getInstance()
        if features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) and features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) and not (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)):
            return True
        else:
            return False
    

    # throws Exception
    def addRectangles(self) -&gt; None:
        pass
# from javax.microedition.lcdui.Image import Image
# from javax.microedition.lcdui.Font import Font
# from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
# from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
# from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
# from org.allbinary.animation.NullRotationAnimationFactory import NullRotationAnimationFactory
# from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
# from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
# from org.allbinary.animation.compound.SliderAnimationInterfaceFactory import SliderAnimationInterfaceFactory
# from org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory import SimultaneousCompoundIndexedAnimationInterfaceFactory
# from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
# from org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory import AllBinaryJ2SEImageRotationAnimationFactory
# from org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory import OneRowSpriteIndexedAnimationFactory
# from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
# from org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory import CustomTextBoxIndexedAnimationFactory
# from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text># from org.allbinary.game.canvas.GD0SpecialAnimationResources import GD0SpecialAnimationResources
# from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.image.ImageCache import ImageCache
# from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.communication.log.LogFactory import LogFactory
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.media.ScaleProperties import ScaleProperties
# from org.allbinary.logic.StdUtil import StdUtil
# from org.allbinary.util.ABHashtable import ABHashtable
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig


</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
# Generated Code Do Not Modify
# package org.allbinary.animation.image

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory import BaseResourceAnimationInterfaceFactoryInterfaceFactory


@java_inherited_overloads
class GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(BaseResourceAnimationInterfaceFactoryInterfaceFactory):
    def _java_defaults(self):
        vars(self).setdefault("stringUtil", None)
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("specialAnimationResources", None)
        vars(self).setdefault("scale", 0.0)
        vars(self).setdefault("halfScale", 0.0)
        vars(self).setdefault("scaleTouchButtons", 0.0)
        vars(self).setdefault("animationScale", 0)
        vars(self).setdefault("NaN", 0)
        vars(self).setdefault("angleIncrement", 0)
        vars(self).setdefault("sequenceArray", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.canvas.GD1SpecialAnimationResources import GD1SpecialAnimationResources
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.game.layout.GDConfig import GDConfig
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.specialAnimationResources: GD1SpecialAnimationResources = GD1SpecialAnimationResources.getInstance()
        self.scale: float = GD1LayoutUtil.getInstance().scale
        self.halfScale: float = (self.scale) / 2.0
        self.scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        self.animationScale: int = 1
        self.NaN: int = 0
        self.angleIncrement: int = 1
        self.sequenceArray: list[int] = [-1]
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.logic.StdUtil import StdUtil
        super().__init__("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable())
        __class__._init_fields(self)
    

    # throws Exception
    def init_j1(self, level: int) -&gt; None:
        from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
        self.init(ImageCacheFactory.getInstance(), level)
    

    # throws Exception
    def init_j2(self, imageCache: ImageCache, level: int) -&gt; None:
        from org.allbinary.animation.image.GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory import GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.image.ImageCache import ImageCache
        if java_predicate(self, "isInitialized"):
            return
        try:
            gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
            self.addBackgroundSpriteAnimations(imageCache)
            self.addTitleTextObjectAnimations(imageCache)
            self.addInstruction1TextObjectAnimations(imageCache)
            self.addInstruction2TextObjectAnimations(imageCache)
            self.addInstruction1bTextObjectAnimations(imageCache)
            GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(self.getHashtable(), self.getRectangleHashtable(), self.getRectangleArrayOfArraysHashtable()).init(-1)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        java_super_call(super(), "init", level)

    def init(self, *args):
        implementation = __class__.__dict__.get("init_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().init(*args)
    

    # throws Exception
    def addBackgroundSpriteAnimations(self, imageCache: ImageCache) -&gt; None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
        from org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory import AllBinaryJ2SEImageRotationAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        from org.allbinary.media.ScaleProperties import ScaleProperties
        BackgroundImageArray: list[Image] = imageCache.getHashtableP().get(self.specialAnimationResources.BACKGROUND_IMAGE_ARRAY_NAME)
        if BackgroundImageArray is None:
            raise Exception("BackgroundImageArray was null (This happens 1 time during the initial loading)")
        else:
            self.logUtil.putF("BackgroundImageArray found", self, self.commonStrings.INIT)
        _java_listener_owner = self
        class _JavaListenerN68244(LazyImageRotationAnimationFactory):
            
            

            def setInitialScale(self, scaleProperties: ScaleProperties) -&gt; None:
                from org.allbinary.media.ScaleProperties import ScaleProperties
                scaleProperties1: ScaleProperties = ScaleProperties()
                scaleProperties1.shouldScale = scaleProperties.shouldScale
                scaleProperties1.scaleX = scaleProperties.scaleX * 116.0 / 100.0
                scaleProperties1.scaleY = scaleProperties.scaleY * 116.0 / 100.0
                scaleProperties1.scaleWidth = java_idiv(((((scaleProperties.scaleWidth * 116) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), 100)
                scaleProperties1.scaleHeight = java_idiv(((((scaleProperties.scaleHeight * 116) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), 100)
                java_super_call(super(), "setInitialScale", scaleProperties1)
        BackgroundAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [_JavaListenerN68244(2, 0, AllBinaryJ2SEImageRotationAnimationFactory(BackgroundImageArray[0], BackgroundImageArray[0].getWidth(), BackgroundImageArray[0].getHeight(), self.angleIncrement, IndexedAnimationBehaviorFactory(1, 1000), True))
            ]
        BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.BACKGROUND_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(BackgroundAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(BackgroundProceduralAnimationInterfaceFactoryInterfaceArray))
        BackgroundLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), 1077, 557)
        self.addRectangle(self.specialAnimationResources.BACKGROUND_RECTANGLE_NAME, BackgroundLayerInfo)
        rectangleArrayOfArrays: list[list[Rectangle]] = [[None] * (360) for _ in range(1)]
        hackScale: float = self.scale
        Background1CollisionMask: Rectangle = Rectangle(self.pointFactory.createXY(java_d2i((0.0 * hackScale)), java_d2i((0.0 * hackScale))), java_d2i((float((2250 - 0)) * hackScale)), java_d2i((float((1500 - 0)) * hackScale)))
        for index2 in range(0, 1):
            for index in range(0, 360):
                rectangleArrayOfArrays[index2][index] = Background1CollisionMask
        self.addRectangleArrayOfArrays(self.specialAnimationResources.BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays)
    

    # throws Exception
    def addTitleTextObjectAnimations(self, imageCache: ImageCache) -&gt; None:
        from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        TitleTextAnimationSize: int = (java_idiv(34 * 3, 2))
        TitleAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [CustomTextAnimationFactory("Mini Space Invaders", TitleTextAnimationSize, AnimationBehaviorFactory.getInstance())]
        TitleProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.TITLE_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(TitleAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.TITLE_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(TitleProceduralAnimationInterfaceFactoryInterfaceArray))
        TitleLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), (_jw if (_jw := TitleTextAnimationSize * (12 - 1)) &lt;= 1073741823 and _jw &gt;= -1073741823 else ((_jw + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), TitleTextAnimationSize)
        self.addRectangle(self.specialAnimationResources.TITLE_RECTANGLE_NAME, TitleLayerInfo)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    

    # throws Exception
    def addInstruction1TextObjectAnimations(self, imageCache: ImageCache) -&gt; None:
        from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        Instruction1TextAnimationSize: int = (java_idiv(20 * 3, 2))
        Instruction1AnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [CustomTextAnimationFactory("Desktop - Left, Right to move base, Ctrl or Space to Fire. ", Instruction1TextAnimationSize, AnimationBehaviorFactory.getInstance())]
        Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.INSTRUCTION1_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(Instruction1AnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray))
        Instruction1LayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), (_jw if (_jw := Instruction1TextAnimationSize * (12 - 1)) &lt;= 1073741823 and _jw &gt;= -1073741823 else ((_jw + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Instruction1TextAnimationSize)
        self.addRectangle(self.specialAnimationResources.INSTRUCTION1_RECTANGLE_NAME, Instruction1LayerInfo)
    

    # throws Exception
    def addInstruction2TextObjectAnimations(self, imageCache: ImageCache) -&gt; None:
        from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        Instruction2TextAnimationSize: int = (java_idiv(28 * 3, 2))
        Instruction2AnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [CustomTextAnimationFactory("Touch or press any key to start.", Instruction2TextAnimationSize, AnimationBehaviorFactory.getInstance())]
        Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.INSTRUCTION2_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(Instruction2AnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray))
        Instruction2LayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), (_jw if (_jw := Instruction2TextAnimationSize * (12 - 1)) &lt;= 1073741823 and _jw &gt;= -1073741823 else ((_jw + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Instruction2TextAnimationSize)
        self.addRectangle(self.specialAnimationResources.INSTRUCTION2_RECTANGLE_NAME, Instruction2LayerInfo)
    

    # throws Exception
    def addInstruction1bTextObjectAnimations(self, imageCache: ImageCache) -&gt; None:
        from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.image.ImageCache import ImageCache
        Instruction1bTextAnimationSize: int = (java_idiv(20 * 3, 2))
        Instruction1bAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [CustomTextAnimationFactory("Mobile - Use touch controls", Instruction1bTextAnimationSize, AnimationBehaviorFactory.getInstance())]
        Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [None] * (0)
        self.add(self.specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite(Instruction1bAnimationInterfaceFactoryInterfaceArray))
        self.add(self.specialAnimationResources.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite(Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray))
        Instruction1bLayerInfo: Rectangle = Rectangle(self.pointFactory.createXY(0, 0), (_jw if (_jw := Instruction1bTextAnimationSize * (12 - 1)) &lt;= 1073741823 and _jw &gt;= -1073741823 else ((_jw + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), Instruction1bTextAnimationSize)
        self.addRectangle(self.specialAnimationResources.INSTRUCTION1B_RECTANGLE_NAME, Instruction1bLayerInfo)
    

    def isLoadingLevel(self, level: int) -&gt; bool:
        from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory
        if level == ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel():
            return True
        else:
            return java_super_call(super(), "isLoadingLevel", level)
    

    def isFeature(self) -&gt; bool:
        from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
        features: Features = Features.getInstance()
        if features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) and features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) and not (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)):
            return True
        else:
            return False
    

    # throws Exception
    def addRectangles(self) -&gt; None:
        pass
# from javax.microedition.lcdui.Image import Image
# from javax.microedition.lcdui.Font import Font
# from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
# from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
# from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
# from org.allbinary.animation.NullRotationAnimationFactory import NullRotationAnimationFactory
# from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
# from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
# from org.allbinary.animation.compound.SliderAnimationInterfaceFactory import SliderAnimationInterfaceFactory
# from org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory import SimultaneousCompoundIndexedAnimationInterfaceFactory
# from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
# from org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory import AllBinaryJ2SEImageRotationAnimationFactory
# from org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory import OneRowSpriteIndexedAnimationFactory
# from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
# from org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory import CustomTextBoxIndexedAnimationFactory
# from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
# from org.allbinary.game.canvas.GD1SpecialAnimationResources import GD1SpecialAnimationResources
# from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.image.ImageCache import ImageCache
# from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.communication.log.LogFactory import LogFactory
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.media.ScaleProperties import ScaleProperties
# from org.allbinary.logic.StdUtil import StdUtil
# from org.allbinary.util.ABHashtable import ABHashtable
# from org.allbinary.AndroidUtil import AndroidUtil
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text># from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig


</xsl:text>
</xsl:template>
</xsl:stylesheet>
