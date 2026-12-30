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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#instancesAsString=,
# Generated Code Do Not Modify
# package org.allbinary.animation.image

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory import BaseResourceAnimationInterfaceFactoryInterfaceFactory


@java_inherited_overloads
class GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(BaseResourceAnimationInterfaceFactoryInterfaceFactory):
    def _java_defaults(self):
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("specialAnimationResources", None)
        vars(self).setdefault("scale", 0.0)
        vars(self).setdefault("NaN", 0)
        vars(self).setdefault("angleIncrement", 0)
        vars(self).setdefault("sequenceArray", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.canvas.GDGlobalSpecialAnimationResources import GDGlobalSpecialAnimationResources
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.game.layout.GDConfig import GDConfig
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.specialAnimationResources: GDGlobalSpecialAnimationResources = GDGlobalSpecialAnimationResources.getInstance()
        self.scale: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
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
        from org.allbinary.image.ImageCache import ImageCache
        if java_predicate(self, "isInitialized"):
            return
        try:
            pass
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        java_super_call(super(), "init", level)

    def init(self, *args):
        implementation = __class__.__dict__.get("init_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().init(*args)
    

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
# from org.allbinary.game.canvas.GDGlobalSpecialAnimationResources import GDGlobalSpecialAnimationResources
# from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.image.ImageCache import ImageCache
# from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.communication.log.LogFactory import LogFactory
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.StdUtil import StdUtil
# from org.allbinary.util.ABHashtable import ABHashtable
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig


</xsl:text>
</xsl:template>
</xsl:stylesheet>
