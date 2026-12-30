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
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


#LayoutAction name=Phase1
@java_inherited_overloads
class GD0SpecialAnimationActionGDNodes(SpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("gdExtensionGDNodes", None)
        vars(self).setdefault("abeClientInformation", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.abeClientInformation: AbeClientInformationInterface = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
    

    @staticmethod
    def getInstance() -&gt; GD0SpecialAnimationActionGDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0SpecialAnimationActionGDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0SpecialAnimationActionGDNodes.instance = GD0SpecialAnimationActionGDNodes()
        return GD0SpecialAnimationActionGDNodes.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.GDGlobalSpecialAnimationImageResources import GDGlobalSpecialAnimationImageResources
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        try:
            self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            scale: float = GD0LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = 1.0
            globalImageResources: GDGlobalSpecialAnimationImageResources = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>, GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>, GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>, GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>, GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>, GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17421"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17439"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>, GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17466"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>, GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17484"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17511"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17529"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>, GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17556"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>, GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17574"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17634] is not None:
                raise RuntimeError("17634")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17634, GD0Action0GDNodes.getInstance().NODE_17634)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17699] is not None:
                raise RuntimeError("17699")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17699, GD0Action1GDNodes.getInstance().NODE_17699)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17727] is not None:
                raise RuntimeError("17727")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17727, GD0Action1GDNodes.getInstance().NODE_17727)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17748] is not None:
                raise RuntimeError("17748")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17748, GD0Action1GDNodes.getInstance().NODE_17748)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17778] is not None:
                raise RuntimeError("17778")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17778, GD0Action1GDNodes.getInstance().NODE_17778)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>, GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17864] is not None:
                raise RuntimeError("17864")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17864, GD0Action0GDNodes.getInstance().NODE_17864)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17885] is not None:
                raise RuntimeError("17885")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17885, GD0Action1GDNodes.getInstance().NODE_17885)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17915] is not None:
                raise RuntimeError("17915")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17915, GD0Action1GDNodes.getInstance().NODE_17915)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17933] is not None:
                raise RuntimeError("17933")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_17933, GD0Action0GDNodes.getInstance().NODE_17933)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>, GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18027] is not None:
                raise RuntimeError("18027")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18027, GD0Action1GDNodes.getInstance().NODE_18027)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18045] is not None:
                raise RuntimeError("18045")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18045, GD0Action1GDNodes.getInstance().NODE_18045)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18067] is not None:
                raise RuntimeError("18067")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18067, GD0Action1GDNodes.getInstance().NODE_18067)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18085] is not None:
                raise RuntimeError("18085")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18085, GD0Action1GDNodes.getInstance().NODE_18085)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18107] is not None:
                raise RuntimeError("18107")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18107, GD0Action1GDNodes.getInstance().NODE_18107)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18132] is not None:
                raise RuntimeError("18132")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18132, GD0Action0GDNodes.getInstance().NODE_18132)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18150] is not None:
                raise RuntimeError("18150")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18150, GD0Action0GDNodes.getInstance().NODE_18150)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18168] is not None:
                raise RuntimeError("18168")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18168, GD0Action1GDNodes.getInstance().NODE_18168)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18264] is not None:
                raise RuntimeError("18264")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18264, GD0Action0GDNodes.getInstance().NODE_18264)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18282] is not None:
                raise RuntimeError("18282")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18282, GD0Action0GDNodes.getInstance().NODE_18282)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18324] is not None:
                raise RuntimeError("18324")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18324, GD0Action0GDNodes.getInstance().NODE_18324)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18338] is not None:
                raise RuntimeError("18338")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18338, GD0Action1GDNodes.getInstance().NODE_18338)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18350] is not None:
                raise RuntimeError("18350")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18350, GD0Action0GDNodes.getInstance().NODE_18350)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18362] is not None:
                raise RuntimeError("18362")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18362, GD0Action0GDNodes.getInstance().NODE_18362)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18402] is not None:
                raise RuntimeError("18402")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18402, GD0Action0GDNodes.getInstance().NODE_18402)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18420] is not None:
                raise RuntimeError("18420")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18420, GD0Action0GDNodes.getInstance().NODE_18420)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18438] is not None:
                raise RuntimeError("18438")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18438, GD0Action1GDNodes.getInstance().NODE_18438)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18506] is not None:
                raise RuntimeError("18506")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18506, GD0Action1GDNodes.getInstance().NODE_18506)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18528] is not None:
                raise RuntimeError("18528")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18528, GD0Action1GDNodes.getInstance().NODE_18528)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node18556"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>, GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18574] is not None:
                raise RuntimeError("18574")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18574, GD0Action0GDNodes.getInstance().NODE_18574)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18592] is not None:
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                raise RuntimeError("18592")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18592, GD0Action0GDNodes.getInstance().NODE_18592)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18660] is not None:
                raise RuntimeError("18660")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18660, GD0Action0GDNodes.getInstance().NODE_18660)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18682] is not None:
                raise RuntimeError("18682")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18682, GD0Action0GDNodes.getInstance().NODE_18682)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18716] is not None:
                raise RuntimeError("18716")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18716, GD0Action1GDNodes.getInstance().NODE_18716)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18734] is not None:
                raise RuntimeError("18734")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18734, GD0Action0GDNodes.getInstance().NODE_18734)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18752] is not None:
                raise RuntimeError("18752")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18752, GD0Action0GDNodes.getInstance().NODE_18752)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18842] is not None:
                raise RuntimeError("18842")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18842, GD0Action0GDNodes.getInstance().NODE_18842)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18860] is not None:
                raise RuntimeError("18860")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18860, GD0Action0GDNodes.getInstance().NODE_18860)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18895] is not None:
                raise RuntimeError("18895")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18895, GD0Action1GDNodes.getInstance().NODE_18895)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18909] is not None:
                raise RuntimeError("18909")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18909, GD0Action1GDNodes.getInstance().NODE_18909)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18993] is not None:
                raise RuntimeError("18993")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_18993, GD0Action0GDNodes.getInstance().NODE_18993)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19011] is not None:
                raise RuntimeError("19011")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19011, GD0Action0GDNodes.getInstance().NODE_19011)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19052] is not None:
                raise RuntimeError("19052")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19052, GD0Action0GDNodes.getInstance().NODE_19052)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19095] is not None:
                raise RuntimeError("19095")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19095, GD0Action1GDNodes.getInstance().NODE_19095)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19113] is not None:
                raise RuntimeError("19113")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19113, GD0Action0GDNodes.getInstance().NODE_19113)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19190] is not None:
                raise RuntimeError("19190")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19190, GD0Action0GDNodes.getInstance().NODE_19190)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19259] is not None:
                raise RuntimeError("19259")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19259, GD0Action1GDNodes.getInstance().NODE_19259)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19277] is not None:
                raise RuntimeError("19277")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19277, GD0Action1GDNodes.getInstance().NODE_19277)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19319] is not None:
                raise RuntimeError("19319")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19319, GD0Action1GDNodes.getInstance().NODE_19319)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19337] is not None:
                raise RuntimeError("19337")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19337, GD0Action1GDNodes.getInstance().NODE_19337)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19379] is not None:
                raise RuntimeError("19379")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19379, GD0Action1GDNodes.getInstance().NODE_19379)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19397] is not None:
                raise RuntimeError("19397")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19397, GD0Action1GDNodes.getInstance().NODE_19397)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19439] is not None:
                raise RuntimeError("19439")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19439, GD0Action1GDNodes.getInstance().NODE_19439)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19457] is not None:
                raise RuntimeError("19457")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19457, GD0Action1GDNodes.getInstance().NODE_19457)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19499] is not None:
                raise RuntimeError("19499")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19499, GD0Action1GDNodes.getInstance().NODE_19499)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19517] is not None:
                raise RuntimeError("19517")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19517, GD0Action1GDNodes.getInstance().NODE_19517)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19578] is not None:
                raise RuntimeError("19578")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19578, GD0Action1GDNodes.getInstance().NODE_19578)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19592] is not None:
                raise RuntimeError("19592")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19592, GD0Action0GDNodes.getInstance().NODE_19592)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19606] is not None:
                raise RuntimeError("19606")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19606, GD0Action1GDNodes.getInstance().NODE_19606)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19620] is not None:
                raise RuntimeError("19620")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19620, GD0Action0GDNodes.getInstance().NODE_19620)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19634] is not None:
                raise RuntimeError("19634")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19634, GD0Action0GDNodes.getInstance().NODE_19634)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19699] is not None:
                raise RuntimeError("19699")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19699, GD0Action1GDNodes.getInstance().NODE_19699)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>, GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19833] is not None:
                raise RuntimeError("19833")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19833, GD0Action0GDNodes.getInstance().NODE_19833)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19855] is not None:
                raise RuntimeError("19855")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19855, GD0Action1GDNodes.getInstance().NODE_19855)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19948] is not None:
                raise RuntimeError("19948")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19948, GD0Action1GDNodes.getInstance().NODE_19948)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20010] is not None:
                raise RuntimeError("20010")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20010, GD0Action0GDNodes.getInstance().NODE_20010)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20072] is not None:
                raise RuntimeError("20072")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20072, GD0Action0GDNodes.getInstance().NODE_20072)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20094] is not None:
                raise RuntimeError("20094")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20094, GD0Action0GDNodes.getInstance().NODE_20094)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20168] is not None:
                raise RuntimeError("20168")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20168, GD0Action1GDNodes.getInstance().NODE_20168)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20182] is not None:
                raise RuntimeError("20182")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20182, GD0Action0GDNodes.getInstance().NODE_20182)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20196] is not None:
                raise RuntimeError("20196")
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20196, GD0Action1GDNodes.getInstance().NODE_20196)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20232] is not None:
                raise RuntimeError("20232")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20232, GD0Action0GDNodes.getInstance().NODE_20232)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20282] is not None:
                raise RuntimeError("20282")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20282, GD0Action0GDNodes.getInstance().NODE_20282)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20296] is not None:
                raise RuntimeError("20296")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20296, GD0Action1GDNodes.getInstance().NODE_20296)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20328] is not None:
                raise RuntimeError("20328")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20328, GD0Action1GDNodes.getInstance().NODE_20328)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20378] is not None:
                raise RuntimeError("20378")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20378, GD0Action1GDNodes.getInstance().NODE_20378)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20392] is not None:
                raise RuntimeError("20392")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20392, GD0Action0GDNodes.getInstance().NODE_20392)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20406] is not None:
                raise RuntimeError("20406")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20406, GD0Action1GDNodes.getInstance().NODE_20406)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20437] is not None:
                raise RuntimeError("20437")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20437, GD0Action1GDNodes.getInstance().NODE_20437)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20478] is not None:
                raise RuntimeError("20478")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20478, GD0Action1GDNodes.getInstance().NODE_20478)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20525] is not None:
                raise RuntimeError("20525")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20525, GD0Action1GDNodes.getInstance().NODE_20525)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20566] is not None:
                raise RuntimeError("20566")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20566, GD0Action1GDNodes.getInstance().NODE_20566)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20580] is not None:
                raise RuntimeError("20580")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20580, GD0Action0GDNodes.getInstance().NODE_20580)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20627] is not None:
                raise RuntimeError("20627")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20627, GD0Action1GDNodes.getInstance().NODE_20627)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20641] is not None:
                raise RuntimeError("20641")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20641, GD0Action0GDNodes.getInstance().NODE_20641)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20655] is not None:
                raise RuntimeError("20655")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20655, GD0Action1GDNodes.getInstance().NODE_20655)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20673] is not None:
                raise RuntimeError("20673")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20673, GD0Action0GDNodes.getInstance().NODE_20673)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20767] is not None:
                raise RuntimeError("20767")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20767, GD0Action1GDNodes.getInstance().NODE_20767)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20789] is not None:
                raise RuntimeError("20789")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20789, GD0Action1GDNodes.getInstance().NODE_20789)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20810] is not None:
                raise RuntimeError("20810")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20810, GD0Action0GDNodes.getInstance().NODE_20810)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20847] is not None:
                raise RuntimeError("20847")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20847, GD0Action1GDNodes.getInstance().NODE_20847)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20901] is not None:
                raise RuntimeError("20901")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20901, GD0Action0GDNodes.getInstance().NODE_20901)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20915] is not None:
                raise RuntimeError("20915")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20915, GD0Action1GDNodes.getInstance().NODE_20915)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20929] is not None:
                raise RuntimeError("20929")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20929, GD0Action1GDNodes.getInstance().NODE_20929)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20947] is not None:
                raise RuntimeError("20947")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20947, GD0Action1GDNodes.getInstance().NODE_20947)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20965] is not None:
                raise RuntimeError("20965")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20965, GD0Action1GDNodes.getInstance().NODE_20965)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21037] is not None:
                raise RuntimeError("21037")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_21037, GD0Action1GDNodes.getInstance().NODE_21037)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>, GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21100] is not None:
                raise RuntimeError("21100")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_21100, GD0Action0GDNodes.getInstance().NODE_21100)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21224] is not None:
                raise RuntimeError("21224")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_21224, GD0Action0GDNodes.getInstance().NODE_21224)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21272] is not None:
                raise RuntimeError("21272")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_21272, GD0Action0GDNodes.getInstance().NODE_21272)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21290] is not None:
                raise RuntimeError("21290")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_21290, GD0Action0GDNodes.getInstance().NODE_21290)
            self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Canvas import Canvas
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.json.me.JSONTokener import JSONTokener
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
# from org.allbinary.game.GDGameCommandFactory import GDGameCommandFactory
# from org.allbinary.game.GameInfo import GameInfo
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
# from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
# from org.allbinary.game.input.InputFactory import InputFactory
# from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layout.GDObjectFactory import GDObjectFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text># from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
# from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing
# from org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing import GDRectOnlyPrimitiveDrawing
# from org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly import GDPrimitiveDrawingLinesOnly
# from org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory import GDPrimitiveDrawingLinesOnlyAnimationFactory
# from org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory import GDPrimitiveDrawingAnimationFactory
# from org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory import GDRectOnlyPrimitiveDrawingAnimationFactory
# from org.allbinary.game.physics.velocity.DragVelocityBehavior import DragVelocityBehavior
# from org.allbinary.game.physics.velocity.NoDragVelocityBehavior import NoDragVelocityBehavior
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.game.score.BasicHighScoresFactory import BasicHighScoresFactory
# from org.allbinary.game.score.HighScore import HighScore
# from org.allbinary.game.score.HighScoreNamePersistanceSingleton import HighScoreNamePersistanceSingleton
# from org.allbinary.game.score.HighScores import HighScores
# from org.allbinary.game.score.HighScoresHelperBase import HighScoresHelperBase
# from org.allbinary.game.score.HighScoresResultsListener import HighScoresResultsListener
# from org.allbinary.game.score.displayable.HighScoreUtil import HighScoreUtil
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
# from org.allbinary.input.event.VirtualKeyboardEventHandler import VirtualKeyboardEventHandler
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
# from org.allbinary.media.audio.Sound import Sound
# from org.allbinary.math.NoDecimalTrigTable import NoDecimalTrigTable
# from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
# from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
# from org.allbinary.media.audio.PlayerComposite import PlayerComposite
# from org.allbinary.thread.SecondaryThreadPool import SecondaryThreadPool
# from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
# from org.allbinary.game.layer.behavior.PathFindingBehavior import PathFindingBehavior
# from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
# from org.allbinary.thread.PathFindingThreadPool import PathFindingThreadPool
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text># from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action1GDNodes import GD0Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD0Action0GDNodes import GD0Action0GDNodes
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo


def _GD0SpecialAnimationActionGDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0SpecialAnimationActionGDNodes, "instance", _GD0SpecialAnimationActionGDNodes_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


#LayoutAction name=Title
@java_inherited_overloads
class GD1SpecialAnimationActionGDNodes(SpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("gdExtensionGDNodes", None)
        vars(self).setdefault("abeClientInformation", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.abeClientInformation: AbeClientInformationInterface = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
    

    @staticmethod
    def getInstance() -&gt; GD1SpecialAnimationActionGDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1SpecialAnimationActionGDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1SpecialAnimationActionGDNodes.instance = GD1SpecialAnimationActionGDNodes()
        return GD1SpecialAnimationActionGDNodes.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.canvas.GDGlobalSpecialAnimationImageResources import GDGlobalSpecialAnimationImageResources
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.game.canvas.node.action.GD1Action1GDNodes import GD1Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD1Action0GDNodes import GD1Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD1Action0GDNodes import GD1Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD1Action0GDNodes import GD1Action0GDNodes
        from org.allbinary.game.canvas.node.action.GD1Action1GDNodes import GD1Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD1Action1GDNodes import GD1Action1GDNodes
        from org.allbinary.game.canvas.node.action.GD1Action0GDNodes import GD1Action0GDNodes
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        try:
            self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            scale: float = GD1LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            globalImageResources: GDGlobalSpecialAnimationImageResources = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22266] is not None:
                raise RuntimeError("22266")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_22266, GD1Action1GDNodes.getInstance().NODE_22266)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22284] is not None:
                raise RuntimeError("22284")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_22284, GD1Action0GDNodes.getInstance().NODE_22284)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22302] is not None:
                raise RuntimeError("22302")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_22302, GD1Action0GDNodes.getInstance().NODE_22302)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22320] is not None:
                raise RuntimeError("22320")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_22320, GD1Action0GDNodes.getInstance().NODE_22320)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22338] is not None:
                raise RuntimeError("22338")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_22338, GD1Action1GDNodes.getInstance().NODE_22338)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22406] is not None:
                raise RuntimeError("22406")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_22406, GD1Action1GDNodes.getInstance().NODE_22406)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22440] is not None:
                raise RuntimeError("22440")
            self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_22440, GD1Action0GDNodes.getInstance().NODE_22440)
            self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Canvas import Canvas
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.json.me.JSONTokener import JSONTokener
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
# from org.allbinary.game.GDGameCommandFactory import GDGameCommandFactory
# from org.allbinary.game.GameInfo import GameInfo
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
# from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
# from org.allbinary.game.input.InputFactory import InputFactory
# from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layout.GDObjectFactory import GDObjectFactory
# from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
# from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing
# from org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing import GDRectOnlyPrimitiveDrawing
# from org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly import GDPrimitiveDrawingLinesOnly
# from org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory import GDPrimitiveDrawingLinesOnlyAnimationFactory
# from org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory import GDPrimitiveDrawingAnimationFactory
# from org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory import GDRectOnlyPrimitiveDrawingAnimationFactory
# from org.allbinary.game.physics.velocity.DragVelocityBehavior import DragVelocityBehavior
# from org.allbinary.game.physics.velocity.NoDragVelocityBehavior import NoDragVelocityBehavior
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.game.score.BasicHighScoresFactory import BasicHighScoresFactory
# from org.allbinary.game.score.HighScore import HighScore
# from org.allbinary.game.score.HighScoreNamePersistanceSingleton import HighScoreNamePersistanceSingleton
# from org.allbinary.game.score.HighScores import HighScores
# from org.allbinary.game.score.HighScoresHelperBase import HighScoresHelperBase
# from org.allbinary.game.score.HighScoresResultsListener import HighScoresResultsListener
# from org.allbinary.game.score.displayable.HighScoreUtil import HighScoreUtil
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
# from org.allbinary.input.event.VirtualKeyboardEventHandler import VirtualKeyboardEventHandler
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
# from org.allbinary.media.audio.Sound import Sound
# from org.allbinary.math.NoDecimalTrigTable import NoDecimalTrigTable
# from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
# from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text># from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
# from org.allbinary.media.audio.PlayerComposite import PlayerComposite
# from org.allbinary.thread.SecondaryThreadPool import SecondaryThreadPool
# from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
# from org.allbinary.game.layer.behavior.PathFindingBehavior import PathFindingBehavior
# from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
# from org.allbinary.thread.PathFindingThreadPool import PathFindingThreadPool
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.game.canvas.node.action.GD1Action1GDNodes import GD1Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD1Action0GDNodes import GD1Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD1Action0GDNodes import GD1Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD1Action0GDNodes import GD1Action0GDNodes
# from org.allbinary.game.canvas.node.action.GD1Action1GDNodes import GD1Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD1Action1GDNodes import GD1Action1GDNodes
# from org.allbinary.game.canvas.node.action.GD1Action0GDNodes import GD1Action0GDNodes
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo


def _GD1SpecialAnimationActionGDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1SpecialAnimationActionGDNodes, "instance", _GD1SpecialAnimationActionGDNodes_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
