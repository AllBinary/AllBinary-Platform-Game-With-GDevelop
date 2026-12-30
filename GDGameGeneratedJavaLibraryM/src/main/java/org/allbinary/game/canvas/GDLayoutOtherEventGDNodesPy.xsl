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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


#LayoutOtherEvent name=Phase1
@java_inherited_overloads
class GD0SpecialAnimationOtherEventGDNodes(SpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("stringUtil", None)
        vars(self).setdefault("nullUtil", None)
        vars(self).setdefault("arrayUtil", None)
        vars(self).setdefault("gameTickDisplayInfoSingleton", None)
        vars(self).setdefault("smallIntegerSingletonFactory", None)
        vars(self).setdefault("objectStrings", None)
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("gdExtensionGDNodes", None)
        vars(self).setdefault("globals", None)
        vars(self).setdefault("gdObjectsFactory", None)
        vars(self).setdefault("imageResources", None)
        vars(self).setdefault("resources", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.objectStrings: GDObjectStrings = GDObjectStrings.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
        self.imageResources: GD0SpecialAnimationImageResources = GD0SpecialAnimationImageResources.getInstance()
        self.resources: GD0SpecialAnimationGDResources = GD0SpecialAnimationGDResources.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD0SpecialAnimationOtherEventGDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0SpecialAnimationOtherEventGDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0SpecialAnimationOtherEventGDNodes.instance = GD0SpecialAnimationOtherEventGDNodes()
        return GD0SpecialAnimationOtherEventGDNodes.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        try:
            self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            scale: float = GD0LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = 1.0
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17091"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>, GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17114"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>, GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>, GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>, GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>, GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>, GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>, GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17688] is not None:
                raise RuntimeError("17688")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17688, GD0BuiltIn1GDNodes.getInstance().NODE_17688)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17722] is not None:
                raise RuntimeError("17722")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17722, GD0BuiltIn0GDNodes.getInstance().NODE_17722)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17773] is not None:
                raise RuntimeError("17773")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17773, GD0BuiltIn0GDNodes.getInstance().NODE_17773)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17831] is not None:
                raise RuntimeError("17831")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17831, GD0BuiltIn0GDNodes.getInstance().NODE_17831)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17859] is not None:
                raise RuntimeError("17859")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17859, GD0BuiltIn1GDNodes.getInstance().NODE_17859)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17910] is not None:
                raise RuntimeError("17910")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17910, GD0BuiltIn0GDNodes.getInstance().NODE_17910)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17956] is not None:
                raise RuntimeError("17956")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17956, GD0BuiltIn1GDNodes.getInstance().NODE_17956)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17979] is not None:
                raise RuntimeError("17979")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17979, GD0BuiltIn1GDNodes.getInstance().NODE_17979)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18127] is not None:
                raise RuntimeError("18127")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18127, GD0BuiltIn1GDNodes.getInstance().NODE_18127)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18188] is not None:
                raise RuntimeError("18188")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18188, GD0BuiltIn1GDNodes.getInstance().NODE_18188)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18241] is not None:
                raise RuntimeError("18241")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18241, GD0BuiltIn0GDNodes.getInstance().NODE_18241)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18301] is not None:
                raise RuntimeError("18301")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18301, GD0BuiltIn0GDNodes.getInstance().NODE_18301)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18375] is not None:
                raise RuntimeError("18375")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18375, GD0BuiltIn1GDNodes.getInstance().NODE_18375)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18397] is not None:
                raise RuntimeError("18397")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18397, GD0BuiltIn1GDNodes.getInstance().NODE_18397)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18456] is not None:
                raise RuntimeError("18456")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18456, GD0BuiltIn1GDNodes.getInstance().NODE_18456)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18551] is not None:
                raise RuntimeError("18551")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18551, GD0BuiltIn0GDNodes.getInstance().NODE_18551)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18610] is not None:
                raise RuntimeError("18610")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18610, GD0BuiltIn0GDNodes.getInstance().NODE_18610)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18701] is not None:
                raise RuntimeError("18701")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18701, GD0BuiltIn0GDNodes.getInstance().NODE_18701)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18711] is not None:
                raise RuntimeError("18711")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18711, GD0BuiltIn0GDNodes.getInstance().NODE_18711)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18770] is not None:
                raise RuntimeError("18770")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18770, GD0BuiltIn0GDNodes.getInstance().NODE_18770)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18890] is not None:
                raise RuntimeError("18890")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18890, GD0BuiltIn0GDNodes.getInstance().NODE_18890)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18965] is not None:
                raise RuntimeError("18965")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18965, GD0BuiltIn1GDNodes.getInstance().NODE_18965)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18970] is not None:
                raise RuntimeError("18970")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18970, GD0BuiltIn0GDNodes.getInstance().NODE_18970)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19029] is not None:
                raise RuntimeError("19029")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19029, GD0BuiltIn1GDNodes.getInstance().NODE_19029)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19072] is not None:
                raise RuntimeError("19072")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19072, GD0BuiltIn0GDNodes.getInstance().NODE_19072)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19166] is not None:
                raise RuntimeError("19166")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19166, GD0BuiltIn1GDNodes.getInstance().NODE_19166)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19236] is not None:
                raise RuntimeError("19236")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19236, GD0BuiltIn1GDNodes.getInstance().NODE_19236)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19296] is not None:
                raise RuntimeError("19296")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19296, GD0BuiltIn1GDNodes.getInstance().NODE_19296)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19356] is not None:
                raise RuntimeError("19356")
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19356, GD0BuiltIn1GDNodes.getInstance().NODE_19356)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19416] is not None:
                raise RuntimeError("19416")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19416, GD0BuiltIn1GDNodes.getInstance().NODE_19416)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19476] is not None:
                raise RuntimeError("19476")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19476, GD0BuiltIn1GDNodes.getInstance().NODE_19476)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node19536"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>, GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19559] is not None:
                raise RuntimeError("19559")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19559, GD0BuiltIn1GDNodes.getInstance().NODE_19559)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19652] is not None:
                raise RuntimeError("19652")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19652, GD0BuiltIn0GDNodes.getInstance().NODE_19652)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19676] is not None:
                raise RuntimeError("19676")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19676, GD0BuiltIn1GDNodes.getInstance().NODE_19676)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19719] is not None:
                raise RuntimeError("19719")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19719, GD0BuiltIn1GDNodes.getInstance().NODE_19719)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19743] is not None:
                raise RuntimeError("19743")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19743, GD0BuiltIn0GDNodes.getInstance().NODE_19743)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19786] is not None:
                raise RuntimeError("19786")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19786, GD0BuiltIn1GDNodes.getInstance().NODE_19786)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19810] is not None:
                raise RuntimeError("19810")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19810, GD0BuiltIn0GDNodes.getInstance().NODE_19810)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19883] is not None:
                raise RuntimeError("19883")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19883, GD0BuiltIn0GDNodes.getInstance().NODE_19883)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19906] is not None:
                raise RuntimeError("19906")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19906, GD0BuiltIn1GDNodes.getInstance().NODE_19906)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19925] is not None:
                raise RuntimeError("19925")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19925, GD0BuiltIn1GDNodes.getInstance().NODE_19925)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19968] is not None:
                raise RuntimeError("19968")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19968, GD0BuiltIn1GDNodes.getInstance().NODE_19968)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19987] is not None:
                raise RuntimeError("19987")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19987, GD0BuiltIn1GDNodes.getInstance().NODE_19987)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20030] is not None:
                raise RuntimeError("20030")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20030, GD0BuiltIn0GDNodes.getInstance().NODE_20030)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20049] is not None:
                raise RuntimeError("20049")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20049, GD0BuiltIn1GDNodes.getInstance().NODE_20049)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20121] is not None:
                raise RuntimeError("20121")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20121, GD0BuiltIn0GDNodes.getInstance().NODE_20121)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20144] is not None:
                raise RuntimeError("20144")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20144, GD0BuiltIn0GDNodes.getInstance().NODE_20144)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20258] is not None:
                raise RuntimeError("20258")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20258, GD0BuiltIn1GDNodes.getInstance().NODE_20258)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20354] is not None:
                raise RuntimeError("20354")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20354, GD0BuiltIn0GDNodes.getInstance().NODE_20354)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20432] is not None:
                raise RuntimeError("20432")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20432, GD0BuiltIn0GDNodes.getInstance().NODE_20432)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20455] is not None:
                raise RuntimeError("20455")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20455, GD0BuiltIn1GDNodes.getInstance().NODE_20455)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20497] is not None:
                raise RuntimeError("20497")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20497, GD0BuiltIn1GDNodes.getInstance().NODE_20497)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20520] is not None:
                raise RuntimeError("20520")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20520, GD0BuiltIn0GDNodes.getInstance().NODE_20520)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20543] is not None:
                raise RuntimeError("20543")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20543, GD0BuiltIn0GDNodes.getInstance().NODE_20543)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20603] is not None:
                raise RuntimeError("20603")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20603, GD0BuiltIn0GDNodes.getInstance().NODE_20603)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20699] is not None:
                raise RuntimeError("20699")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20699, GD0BuiltIn1GDNodes.getInstance().NODE_20699)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20722] is not None:
                raise RuntimeError("20722")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20722, GD0BuiltIn0GDNodes.getInstance().NODE_20722)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20744] is not None:
                raise RuntimeError("20744")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20744, GD0BuiltIn0GDNodes.getInstance().NODE_20744)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20805] is not None:
                raise RuntimeError("20805")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20805, GD0BuiltIn1GDNodes.getInstance().NODE_20805)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20828] is not None:
                raise RuntimeError("20828")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20828, GD0BuiltIn1GDNodes.getInstance().NODE_20828)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20877] is not None:
                raise RuntimeError("20877")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20877, GD0BuiltIn1GDNodes.getInstance().NODE_20877)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20991] is not None:
                raise RuntimeError("20991")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20991, GD0BuiltIn0GDNodes.getInstance().NODE_20991)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21014] is not None:
                raise RuntimeError("21014")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_21014, GD0BuiltIn0GDNodes.getInstance().NODE_21014)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21072] is not None:
                raise RuntimeError("21072")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_21072, GD0BuiltIn0GDNodes.getInstance().NODE_21072)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21095] is not None:
                raise RuntimeError("21095")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_21095, GD0BuiltIn1GDNodes.getInstance().NODE_21095)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node21119"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>, GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21172] is not None:
                raise RuntimeError("21172")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_21172, GD0BuiltIn0GDNodes.getInstance().NODE_21172)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21241] is not None:
                raise RuntimeError("21241")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_21241, GD0BuiltIn0GDNodes.getInstance().NODE_21241)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21267] is not None:
                raise RuntimeError("21267")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_21267, GD0BuiltIn1GDNodes.getInstance().NODE_21267)
            self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        except Exception as e:
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
# from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes import GD0BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes import GD0BuiltIn1GDNodes
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory
from org.allbinary.game.canvas.GD0SpecialAnimationImageResources import GD0SpecialAnimationImageResources
from org.allbinary.game.canvas.GD0SpecialAnimationGDResources import GD0SpecialAnimationGDResources


def _GD0SpecialAnimationOtherEventGDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0SpecialAnimationOtherEventGDNodes, "instance", _GD0SpecialAnimationOtherEventGDNodes_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


#LayoutOtherEvent name=Title
@java_inherited_overloads
class GD1SpecialAnimationOtherEventGDNodes(SpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("stringUtil", None)
        vars(self).setdefault("nullUtil", None)
        vars(self).setdefault("arrayUtil", None)
        vars(self).setdefault("gameTickDisplayInfoSingleton", None)
        vars(self).setdefault("smallIntegerSingletonFactory", None)
        vars(self).setdefault("objectStrings", None)
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("gdExtensionGDNodes", None)
        vars(self).setdefault("globals", None)
        vars(self).setdefault("gdObjectsFactory", None)
        vars(self).setdefault("imageResources", None)
        vars(self).setdefault("resources", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.objectStrings: GDObjectStrings = GDObjectStrings.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance()
        self.imageResources: GD1SpecialAnimationImageResources = GD1SpecialAnimationImageResources.getInstance()
        self.resources: GD1SpecialAnimationGDResources = GD1SpecialAnimationGDResources.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD1SpecialAnimationOtherEventGDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1SpecialAnimationOtherEventGDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1SpecialAnimationOtherEventGDNodes.instance = GD1SpecialAnimationOtherEventGDNodes()
        return GD1SpecialAnimationOtherEventGDNodes.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes import GD1BuiltIn0GDNodes
        from org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes import GD1BuiltIn1GDNodes
        from org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes import GD1BuiltIn0GDNodes
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        try:
            self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            scale: float = GD1LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22250] is not None:
                raise RuntimeError("22250")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_22250, GD1BuiltIn0GDNodes.getInstance().NODE_22250)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22387] is not None:
                raise RuntimeError("22387")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_22387, GD1BuiltIn1GDNodes.getInstance().NODE_22387)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22424] is not None:
                raise RuntimeError("22424")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_22424, GD1BuiltIn0GDNodes.getInstance().NODE_22424)
            self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
# from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes import GD1BuiltIn0GDNodes
# from org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes import GD1BuiltIn1GDNodes
# from org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes import GD1BuiltIn0GDNodes
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory
from org.allbinary.game.canvas.GD1SpecialAnimationImageResources import GD1SpecialAnimationImageResources
from org.allbinary.game.canvas.GD1SpecialAnimationGDResources import GD1SpecialAnimationGDResources


def _GD1SpecialAnimationOtherEventGDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1SpecialAnimationOtherEventGDNodes, "instance", _GD1SpecialAnimationOtherEventGDNodes_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
