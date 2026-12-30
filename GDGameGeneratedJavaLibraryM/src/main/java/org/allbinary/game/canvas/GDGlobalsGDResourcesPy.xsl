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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


@java_inherited_overloads
class GDGlobalsGDResources(SpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("basicColorUtil", None)
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("smallBasicColorCacheFactory", None)
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("gdExtensionGDNodes", None)
        vars(self).setdefault("specialAnimationResources", None)
        vars(self).setdefault("animationInterfaceFactoryInterfaceFactory", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory import GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
        self.basicColorUtil: BasicColorUtil = BasicColorUtil.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.smallBasicColorCacheFactory: SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.specialAnimationResources: GDGlobalSpecialAnimationResources = GDGlobalSpecialAnimationResources.getInstance()
        self.animationInterfaceFactoryInterfaceFactory: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    

    # throws Exception
    @staticmethod
    def getInstanceOrCreate() -&gt; GDGlobalsGDResources:
        from org.allbinary.logic.NullUtil import NullUtil
        if GDGlobalsGDResources.instance is NullUtil.getInstance().NULL_OBJECT:
            GDGlobalsGDResources.instance = GDGlobalsGDResources()
        return GDGlobalsGDResources.instance
    

    @staticmethod
    def getInstance() -&gt; GDGlobalsGDResources:
        return GDGlobalsGDResources.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.graphics.color.BasicColor import BasicColor
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        features: Features = Features.getInstance()
        openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        isThreed: bool = False
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) or features.isFeature(openGLFeatureFactory.OPENGL_3D):
            isThreed = True
        self.animationInterfaceFactoryInterfaceFactory.init(-1)
        scale: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        colorAsInt: int = 0
        basicColor: BasicColor = None
        size: int = 0
        self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite import AnimationInterfaceFactoryInterfaceComposite
# from org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite import BaseAnimationInterfaceFactoryInterfaceComposite
# from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
# from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
# from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
# from org.allbinary.animation.RotationAnimationFactory import RotationAnimationFactory
# from org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory import GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
# from org.allbinary.animation.text.CustomTextAnimationFactory import CustomTextAnimationFactory
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.identification.Group import Group
# from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
# from org.allbinary.game.layer.GDCustomGameLayerFactory import GDCustomGameLayerFactory
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory import GDIndividualAnimationBehaviorFactory
# from org.allbinary.game.layer.GDAnimationBehaviorBase import GDAnimationBehaviorBase
# from org.allbinary.game.layer.GDAnimationBehaviorBaseFactory import GDAnimationBehaviorBaseFactory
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
# from org.allbinary.game.layer.GDRotationBehaviorFactory import GDRotationBehaviorFactory
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
# from org.allbinary.logic.NullUtil import NullUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GDGlobalSpecialAnimationResources import GDGlobalSpecialAnimationResources


def _GDGlobalsGDResources_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GDGlobalsGDResources, "instance", _GDGlobalsGDResources_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
