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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalLayoutGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


#LayoutExternalEvent name=Phase1
@java_inherited_overloads
class GD0SpecialAnimationExternalLayoutGDNodes(SpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("globals", None)
        vars(self).setdefault("layoutNameList", None)
        vars(self).setdefault("layoutGDNodeList", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.layoutNameList: BasicArrayList = BasicArrayListD()
        self.layoutGDNodeList: BasicArrayList = BasicArrayListD()
    

    @staticmethod
    def getInstance() -&gt; GD0SpecialAnimationExternalLayoutGDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0SpecialAnimationExternalLayoutGDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0SpecialAnimationExternalLayoutGDNodes.instance = GD0SpecialAnimationExternalLayoutGDNodes()
        return GD0SpecialAnimationExternalLayoutGDNodes.instance
    

    def createSpecialAnimationImageResources(self) -&gt; GD0SpecialAnimationImageResources:
        from org.allbinary.game.canvas.GD0SpecialAnimationImageResources import GD0SpecialAnimationImageResources
        try:
            return GD0SpecialAnimationImageResources.getInstanceOrCreate()
        except Exception as e:
            self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + "GD0SpecialAnimationImageResources", self, self.commonStrings.CONSTRUCTOR, e)
        return None
    

    def createSpecialAnimationGDResources(self) -&gt; GD0SpecialAnimationGDResources:
        from org.allbinary.game.canvas.GD0SpecialAnimationGDResources import GD0SpecialAnimationGDResources
        try:
            return GD0SpecialAnimationGDResources.getInstanceOrCreate()
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        return None
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD0Game0ExternalLinkLayoutGDNode import GD0Game0ExternalLinkLayoutGDNode
        from org.allbinary.game.canvas.GD0Game1ExternalLinkLayoutGDNode import GD0Game1ExternalLinkLayoutGDNode
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        try:
            self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            imageResources: GD0SpecialAnimationImageResources = self.createSpecialAnimationImageResources()
            resources: GD0SpecialAnimationGDResources = self.createSpecialAnimationGDResources()
            GD0Game0ExternalLinkLayoutGDNode.getInstance().init(imageResources, resources)
            self.layoutNameList.add("LandscapeBases")
            self.layoutGDNodeList.add(self.globals.LandscapeBasesGDNode)
            GD0Game1ExternalLinkLayoutGDNode.getInstance().init(imageResources, resources)
            self.layoutNameList.add("PortraitBases")
            self.layoutGDNodeList.add(self.globals.PortraitBasesGDNode)
            self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals


def _GD0SpecialAnimationExternalLayoutGDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0SpecialAnimationExternalLayoutGDNodes, "instance", _GD0SpecialAnimationExternalLayoutGDNodes_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


#LayoutExternalEvent name=Title
@java_inherited_overloads
class GD1SpecialAnimationExternalLayoutGDNodes(SpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("globals", None)
        vars(self).setdefault("layoutNameList", None)
        vars(self).setdefault("layoutGDNodeList", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        self.layoutNameList: BasicArrayList = BasicArrayListD()
        self.layoutGDNodeList: BasicArrayList = BasicArrayListD()
    

    @staticmethod
    def getInstance() -&gt; GD1SpecialAnimationExternalLayoutGDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1SpecialAnimationExternalLayoutGDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1SpecialAnimationExternalLayoutGDNodes.instance = GD1SpecialAnimationExternalLayoutGDNodes()
        return GD1SpecialAnimationExternalLayoutGDNodes.instance
    

    def createSpecialAnimationImageResources(self) -&gt; GD1SpecialAnimationImageResources:
        from org.allbinary.game.canvas.GD1SpecialAnimationImageResources import GD1SpecialAnimationImageResources
        try:
            return GD1SpecialAnimationImageResources.getInstanceOrCreate()
        except Exception as e:
            self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + "GD1SpecialAnimationImageResources", self, self.commonStrings.CONSTRUCTOR, e)
        return None
    

    def createSpecialAnimationGDResources(self) -&gt; GD1SpecialAnimationGDResources:
        from org.allbinary.game.canvas.GD1SpecialAnimationGDResources import GD1SpecialAnimationGDResources
        try:
            return GD1SpecialAnimationGDResources.getInstanceOrCreate()
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        return None
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        try:
            self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            imageResources: GD1SpecialAnimationImageResources = self.createSpecialAnimationImageResources()
            resources: GD1SpecialAnimationGDResources = self.createSpecialAnimationGDResources()
            self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals


def _GD1SpecialAnimationExternalLayoutGDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1SpecialAnimationExternalLayoutGDNodes, "instance", _GD1SpecialAnimationExternalLayoutGDNodes_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
