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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
class GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(BaseResourceAnimationInterfaceFactoryInterfaceFactory):
    def _java_defaults(self):
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("specialAnimationResources", None)
        vars(self).setdefault("scale", 0.0)
        vars(self).setdefault("halfScale", 0.0)
        vars(self).setdefault("scaleTouchButtons", 0.0)
        vars(self).setdefault("animationScale", 0)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.GD0SpecialAnimationResources import GD0SpecialAnimationResources
        from org.allbinary.graphics.PointFactory import PointFactory
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.specialAnimationResources: GD0SpecialAnimationResources = GD0SpecialAnimationResources.getInstance()
        self.scale: float = GD0LayoutUtil.getInstance().scale
        self.halfScale: float = (self.scale) / 2.0
        self.scaleTouchButtons: float = 1.0
        self.animationScale: int = 1
    

    def __init__(self, hashtable: ABHashtable[object, object], rectangleHashtable: ABHashtable[object, object], rectangleArrayHashtable: ABHashtable[object, object]) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.util.ABHashtable import ABHashtable
        super().__init__("Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable)
        __class__._init_fields(self)
    

    # throws Exception
    def init_j1(self, level: int) -&gt; None:
        from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
        self.init(ImageCacheFactory.getInstance(), level)
    

    # throws Exception
    def init_j2(self, imageCache: ImageCache, level: int) -&gt; None:
        from org.allbinary.image.ImageCache import ImageCache
        if java_predicate(self, "isInitialized"):
            return
        try:
            NaN: int = 0
            angleIncrement: int = 1
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        java_super_call(super(), "init", level)

    def init(self, *args):
        implementation = __class__.__dict__.get("init_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().init(*args)
    

    def isLoadingLevel(self, level: int) -&gt; bool:
        if level == 1:
            return True
        return False
    

    def isFeature(self) -&gt; bool:
        from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
        features: Features = Features.getInstance()
        graphicsFeatureFactory: GraphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
        openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS) and features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS) and features.isDefault(openGLFeatureFactory.OPENGL) and (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) or features.isFeature(openGLFeatureFactory.OPENGL_3D)):
            return True
        else:
            return False
    

    # throws Exception
    def addRectangles(self) -&gt; None:
        pass
# from javax.microedition.lcdui.Image import Image
# from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
# from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
# from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
# from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
# from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
# from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
# from org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory import OneRowSpriteIndexedAnimationFactory
# from org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory import SimultaneousCompoundIndexedAnimationInterfaceFactory
# from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
# from org.allbinary.game.canvas.GD0SpecialAnimationResources import GD0SpecialAnimationResources
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.image.ImageCache import ImageCache
# from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
# from org.allbinary.image.opengles.OpenGLImageCacheFactory import OpenGLImageCacheFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.communication.log.LogFactory import LogFactory
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.media.ScaleProperties import ScaleProperties
# from org.allbinary.logic.StdUtil import StdUtil
# from org.allbinary.util.ABHashtable import ABHashtable
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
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
class GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(BaseResourceAnimationInterfaceFactoryInterfaceFactory):
    def _java_defaults(self):
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("specialAnimationResources", None)
        vars(self).setdefault("scale", 0.0)
        vars(self).setdefault("halfScale", 0.0)
        vars(self).setdefault("scaleTouchButtons", 0.0)
        vars(self).setdefault("animationScale", 0)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.canvas.GD1SpecialAnimationResources import GD1SpecialAnimationResources
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.game.layout.GDConfig import GDConfig
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.specialAnimationResources: GD1SpecialAnimationResources = GD1SpecialAnimationResources.getInstance()
        self.scale: float = GD1LayoutUtil.getInstance().scale
        self.halfScale: float = (self.scale) / 2.0
        self.scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        self.animationScale: int = 1
    

    def __init__(self, hashtable: ABHashtable[object, object], rectangleHashtable: ABHashtable[object, object], rectangleArrayHashtable: ABHashtable[object, object]) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.util.ABHashtable import ABHashtable
        super().__init__("Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable)
        __class__._init_fields(self)
    

    # throws Exception
    def init_j1(self, level: int) -&gt; None:
        from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
        self.init(ImageCacheFactory.getInstance(), level)
    

    # throws Exception
    def init_j2(self, imageCache: ImageCache, level: int) -&gt; None:
        from org.allbinary.image.ImageCache import ImageCache
        if java_predicate(self, "isInitialized"):
            return
        try:
            NaN: int = 0
            angleIncrement: int = 1
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        java_super_call(super(), "init", level)

    def init(self, *args):
        implementation = __class__.__dict__.get("init_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().init(*args)
    

    def isLoadingLevel(self, level: int) -&gt; bool:
        if level == 1:
            return True
        return False
    

    def isFeature(self) -&gt; bool:
        from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
        features: Features = Features.getInstance()
        graphicsFeatureFactory: GraphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
        openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS) and features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS) and features.isDefault(openGLFeatureFactory.OPENGL) and (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) or features.isFeature(openGLFeatureFactory.OPENGL_3D)):
            return True
        else:
            return False
    

    # throws Exception
    def addRectangles(self) -&gt; None:
        pass
# from javax.microedition.lcdui.Image import Image
# from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
# from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
# from org.allbinary.animation.IndexedAnimationBehaviorFactory import IndexedAnimationBehaviorFactory
# from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
# from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
# from org.allbinary.animation.image.LazyImageRotationAnimationFactory import LazyImageRotationAnimationFactory
# from org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory import OneRowSpriteIndexedAnimationFactory
# from org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory import SimultaneousCompoundIndexedAnimationInterfaceFactory
# from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
# from org.allbinary.game.canvas.GD1SpecialAnimationResources import GD1SpecialAnimationResources
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.image.ImageCache import ImageCache
# from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
# from org.allbinary.image.opengles.OpenGLImageCacheFactory import OpenGLImageCacheFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.communication.log.LogFactory import LogFactory
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.media.ScaleProperties import ScaleProperties
# from org.allbinary.logic.StdUtil import StdUtil
# from org.allbinary.util.ABHashtable import ABHashtable
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig


</xsl:text>
</xsl:template>
</xsl:stylesheet>
