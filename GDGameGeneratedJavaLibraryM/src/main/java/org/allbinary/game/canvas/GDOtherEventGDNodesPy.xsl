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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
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
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layout.GDNode import GDNode


#selectedNodeIdSet=1
class GD0BuiltIn0GDNodes:
    instance: object = None
    #BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node17091"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>: str = "Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(</xsl:text><xsl:value-of select="$node17091"/><xsl:text>)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            return True
    #BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17114"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>: str = "Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(</xsl:text><xsl:value-of select="$node17114"/><xsl:text>)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17688].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17831].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17956].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18127].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processIndex(index3)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17688].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17831].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17956].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18127].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17688].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17831].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17956].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18127].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17688].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17831].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17956].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18127].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processReleased()
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17688].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17831].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17956].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18127].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17461"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>: str = "Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processStats")
            gdGameLayerList: BasicArrayList = self.globals.RightGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return self.process()
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processGDStats", gameLayerArray)
            gdGameLayerList: BasicArrayList = self.globals.RightGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processList(self, gdGameLayerList: BasicArrayList) -&gt; None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            RightGDGameLayer: GDGameLayer = None
            index: int = 0
            while index &lt; gdGameLayerList.size():
                initialSize: int = gdGameLayerList.size()
                RightGDGameLayer = gdGameLayerList.get(index)
                self.gameGlobals.tempGameLayerArray[11] = RightGDGameLayer
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>].processGD(self.gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size():
                    index = index - 1 if index != -2147483648 else 2147483647
                index = index + 1 if index != 2147483647 else -2147483648
    #BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17551"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>: str = "Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processStats")
            gdGameLayerList: BasicArrayList = self.globals.ShipGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return self.process()
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processGDStats", gameLayerArray)
            gdGameLayerList: BasicArrayList = self.globals.ShipGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processList(self, gdGameLayerList: BasicArrayList) -&gt; None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            ShipGDGameLayer: GDGameLayer = None
            index: int = 0
            while index &lt; gdGameLayerList.size():
                initialSize: int = gdGameLayerList.size()
                ShipGDGameLayer = gdGameLayerList.get(index)
                self.gameGlobals.tempGameLayerArray[7] = ShipGDGameLayer
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>].processGD(self.gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size():
                    index = index - 1 if index != -2147483648 else 2147483647
                index = index + 1 if index != 2147483647 else -2147483648
    #BuiltinCommonInstructions::ForEach - //nodeId=17722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD17722GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_17722", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_17722: str = "Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(17722)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processStats")
            gdGameLayerList: BasicArrayList = self.globals.BackgroundGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return self.process()
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processGDStats", gameLayerArray)
            gdGameLayerList: BasicArrayList = self.globals.BackgroundGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processList(self, gdGameLayerList: BasicArrayList) -&gt; None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            BackgroundGDGameLayer: GDGameLayer = None
            index: int = 0
            while index &lt; gdGameLayerList.size():
                initialSize: int = gdGameLayerList.size()
                BackgroundGDGameLayer = gdGameLayerList.get(index)
                self.gameGlobals.tempGameLayerArray[8] = BackgroundGDGameLayer
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17727].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17748].processGD(self.gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size():
                    index = index - 1 if index != -2147483648 else 2147483647
                index = index + 1 if index != 2147483647 else -2147483648
    #BuiltinCommonInstructions::ForEach - //nodeId=17773 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD17773GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_17773", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_17773: str = "Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(17773)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processStats")
            gdGameLayerList: BasicArrayList = self.globals.BaseGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return self.process()
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processGDStats", gameLayerArray)
            gdGameLayerList: BasicArrayList = self.globals.BaseGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processList(self, gdGameLayerList: BasicArrayList) -&gt; None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            BaseGDGameLayer: GDGameLayer = None
            index: int = 0
            while index &lt; gdGameLayerList.size():
                initialSize: int = gdGameLayerList.size()
                BaseGDGameLayer = gdGameLayerList.get(index)
                self.gameGlobals.tempGameLayerArray[19] = BaseGDGameLayer
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17778].processGD(self.gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size():
                    index = index - 1 if index != -2147483648 else 2147483647
                index = index + 1 if index != 2147483647 else -2147483648
    #BuiltinCommonInstructions::Comment - //nodeId=17801 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD17801GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(17801)
            __class__._init_fields(self)
    #BuiltinCommonInstructions::Standard - //nodeId=17831 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD17831GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_17831", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_17831: str = "Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(17831)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_17859].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_17910].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processIndex(index3)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_17859].processIndex(index3)
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            self.gameGlobals.nodeArray[self.gameGlobals.NODE_17910].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_17859].processMotion(motionGestureEvent, lastMotionGestureInput)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_17910].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processGD(gameLayerArray)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_17859].processGD(gameLayerArray)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_17910].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processReleased()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_17859].processReleased()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_17910].processReleased()
            return False
    #BuiltinCommonInstructions::ForEach - //nodeId=17910 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD17910GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_17910", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_17910: str = "Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(17910)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processStats")
            gdGameLayerList: BasicArrayList = self.globals.BaseGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return self.process()
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processGDStats", gameLayerArray)
            gdGameLayerList: BasicArrayList = self.globals.BaseGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processList(self, gdGameLayerList: BasicArrayList) -&gt; None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            BaseGDGameLayer: GDGameLayer = None
            index: int = 0
            while index &lt; gdGameLayerList.size():
                initialSize: int = gdGameLayerList.size()
                BaseGDGameLayer = gdGameLayerList.get(index)
                self.gameGlobals.tempGameLayerArray[19] = BaseGDGameLayer
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17915].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17933].processGD(self.gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size():
                    index = index - 1 if index != -2147483648 else 2147483647
                index = index + 1 if index != 2147483647 else -2147483648
    #BuiltinCommonInstructions::Comment - //nodeId=18211 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD18211GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18211)
            __class__._init_fields(self)
    #BuiltinCommonInstructions::Standard - //nodeId=18241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD18241GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_18241", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_18241: str = "Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18241)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18246].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18264].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18282].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18246].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18264].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18282].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18246].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18264].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18282].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18246].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18264].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18282].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18246].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18264].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18282].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=18301 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD18301GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_18301", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_18301: str = "Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18301)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18306].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18324].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18338].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18350].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18362].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18306].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18324].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18338].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18350].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18362].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18306].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18324].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18338].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18350].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18362].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18306].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18324].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18338].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18350].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18362].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18306].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18324].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18338].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18350].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18362].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::ForEach - //nodeId=18551 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD18551GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_18551", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_18551: str = "Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18551)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processStats")
            gdGameLayerList: BasicArrayList = self.globals.Invader2GDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return self.process()
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processGDStats", gameLayerArray)
            gdGameLayerList: BasicArrayList = self.globals.Invader2GDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processList(self, gdGameLayerList: BasicArrayList) -&gt; None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            Invader2GDGameLayer: GDGameLayer = None
            index: int = 0
            while index &lt; gdGameLayerList.size():
                initialSize: int = gdGameLayerList.size()
                Invader2GDGameLayer = gdGameLayerList.get(index)
                self.gameGlobals.tempGameLayerArray[5] = Invader2GDGameLayer
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18574].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18592].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18610].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18701].processGD(self.gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size():
                    index = index - 1 if index != -2147483648 else 2147483647
                index = index + 1 if index != 2147483647 else -2147483648
    #BuiltinCommonInstructions::Standard - //nodeId=18610 - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    @java_inherited_overloads
    class GD18610GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_18610", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_18610: str = "Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18610)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18615].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18615].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18615].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18615].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18615].processReleased()
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=18701 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD18701GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_18701", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_18701: str = "Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18701)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            return False
    #BuiltinCommonInstructions::ForEach - //nodeId=18711 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD18711GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_18711", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_18711: str = "Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18711)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processStats")
            gdGameLayerList: BasicArrayList = self.globals.Invader3GDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return self.process()
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processGDStats", gameLayerArray)
            gdGameLayerList: BasicArrayList = self.globals.Invader3GDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processList(self, gdGameLayerList: BasicArrayList) -&gt; None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            Invader3GDGameLayer: GDGameLayer = None
            index: int = 0
            while index &lt; gdGameLayerList.size():
                initialSize: int = gdGameLayerList.size()
                Invader3GDGameLayer = gdGameLayerList.get(index)
                self.gameGlobals.tempGameLayerArray[6] = Invader3GDGameLayer
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18716].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18734].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18752].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18770].processGD(self.gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size():
                    index = index - 1 if index != -2147483648 else 2147483647
                index = index + 1 if index != 2147483647 else -2147483648
    #BuiltinCommonInstructions::Standard - //nodeId=18770 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD18770GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            vars(self).setdefault("EVENT_AS_STRING_18770", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_18770: str = "Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18770)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18775].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18775].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18775].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18775].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18775].processReleased()
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=18890 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD18890GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_18890", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_18890: str = "Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18890)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18895].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18909].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18895].processIndex(index3)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18909].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18895].processMotion(motionGestureEvent, lastMotionGestureInput)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18909].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18895].processGD(gameLayerArray)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18909].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18895].processReleased()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18909].processReleased()
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=18970 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD18970GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_18970", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_18970: str = "Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18970)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18975].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18993].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19011].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19029].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18975].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18993].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19011].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19029].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18975].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18993].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19011].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19029].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18975].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18993].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19011].processGD(gameLayerArray)
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19029].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18975].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18993].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19011].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19029].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=19072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19072GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19072", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19072: str = "Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19072)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19077].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19095].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19113].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19077].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19095].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19113].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19077].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19095].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19113].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19077].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19095].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19113].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19077].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19095].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19113].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=19652 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19652GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19652", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19652: str = "Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19652)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19657].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19676].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19657].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19676].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19657].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19676].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=19743 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19743GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19743", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19743: str = "Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19743)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19748].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19748].processIndex(index3):
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19748].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19748].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19748].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=19810 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19810GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19810", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19810: str = "Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19810)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19815].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19833].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19855].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19833].processEnd()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19815].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19833].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19855].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19833].processEnd()
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19815].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19833].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19855].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19833].processEnd()
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19815].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19833].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19855].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19833].processEnd()
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19815].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19855].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19833].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Group - //nodeId=19883 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19883GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19883", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19883: str = "Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19883)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            return True
    #BuiltinCommonInstructions::Standard - //nodeId=20030 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20030GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20030", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20030: str = "Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20030)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20035].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20049].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20035].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20049].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20035].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20049].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Group - //nodeId=20121 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20121GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20121", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20121: str = "Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20121)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            return True
    #BuiltinCommonInstructions::Standard - //nodeId=20144 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20144GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20144", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20144: str = "Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20144)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20149].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20168].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20182].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20196].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20232].processGD(self.gameGlobals.tempGameLayerArray)
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20149].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20168].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20182].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20196].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20232].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20149].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20168].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20182].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20196].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20232].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20149].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20168].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20182].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20196].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20232].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20149].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20168].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20182].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20196].processReleased()
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20232].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=20354 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20354GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20354", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20354: str = "Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20354)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20359].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20378].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20392].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20406].processGD(self.gameGlobals.tempGameLayerArray)
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20359].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20378].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20392].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20406].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20359].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20378].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20392].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20406].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20359].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20378].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20392].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20406].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20359].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20378].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20392].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20406].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::ForEach - //nodeId=20432 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20432GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20432", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20432: str = "Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20432)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processStats")
            gdGameLayerList: BasicArrayList = self.globals.BulletGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return self.process()
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processGDStats", gameLayerArray)
            gdGameLayerList: BasicArrayList = self.globals.BulletGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processList(self, gdGameLayerList: BasicArrayList) -&gt; None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            BulletGDGameLayer: GDGameLayer = None
            index: int = 0
            while index &lt; gdGameLayerList.size():
                initialSize: int = gdGameLayerList.size()
                BulletGDGameLayer = gdGameLayerList.get(index)
                self.gameGlobals.tempGameLayerArray[9] = BulletGDGameLayer
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20437].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20455].processGD(self.gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size():
                    index = index - 1 if index != -2147483648 else 2147483647
                index = index + 1 if index != 2147483647 else -2147483648
    #BuiltinCommonInstructions::ForEach - //nodeId=20520 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20520GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20520", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20520: str = "Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20520)
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processStats")
            gdGameLayerList: BasicArrayList = self.globals.BombGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return self.process()
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processGDStats", gameLayerArray)
            gdGameLayerList: BasicArrayList = self.globals.BombGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processList(self, gdGameLayerList: BasicArrayList) -&gt; None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            BombGDGameLayer: GDGameLayer = None
            index: int = 0
            while index &lt; gdGameLayerList.size():
                initialSize: int = gdGameLayerList.size()
                BombGDGameLayer = gdGameLayerList.get(index)
                self.gameGlobals.tempGameLayerArray[16] = BombGDGameLayer
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20525].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20543].processGD(self.gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size():
                    index = index - 1 if index != -2147483648 else 2147483647
                index = index + 1 if index != 2147483647 else -2147483648
    #BuiltinCommonInstructions::Standard - //nodeId=20543 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20543GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20543", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20543: str = "Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20543)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20548].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20566].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20580].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20548].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20566].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20580].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20548].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20566].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20580].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20548].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20566].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20580].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20548].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20566].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20580].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=20603 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20603GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20603", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20603: str = "Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20603)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20608].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20627].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20641].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20655].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20673].processGD(self.gameGlobals.tempGameLayerArray)
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20608].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20627].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20641].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20655].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20673].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20608].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20627].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20641].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20655].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20673].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20608].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20627].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20641].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20655].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20673].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20608].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20627].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20641].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20655].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20673].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=20722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20722GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20722", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20722: str = "Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20722)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20727].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20744].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20727].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20744].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20727].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20744].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20727].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20744].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20727].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20744].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=20744 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20744GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20744", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20744: str = "Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20744)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20749].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20767].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20789].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20767].processEnd()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20749].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20767].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20789].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20767].processEnd()
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20749].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20767].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20789].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20767].processEnd()
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20749].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20767].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20789].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20767].processEnd()
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20749].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20789].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20767].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Group - //nodeId=20991 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20991GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20991", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20991: str = "Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20991)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            return True
    #BuiltinCommonInstructions::Standard - //nodeId=21014 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD21014GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_21014", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_21014: str = "Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(21014)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21019].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_21037].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21019].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_21037].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21019].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_21037].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21019].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_21037].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21019].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_21037].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Group - //nodeId=21072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD21072GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_21072", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_21072: str = "Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(21072)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            return True
    #BuiltinCommonInstructions::Comment - //nodeId=21142 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD21142GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(21142)
            __class__._init_fields(self)
    #BuiltinCommonInstructions::Standard - //nodeId=21172 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD21172GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_21172", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_21172: str = "Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(21172)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21177].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21177].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21177].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21177].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21177].processReleased()
            return False
    #BuiltinCommonInstructions::Group - //nodeId=21241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD21241GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_21241", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_21241: str = "Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true"
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(21241)
            __class__._init_fields(self)

    def _init_fields(self) -&gt; None:
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationImageResources import GD0SpecialAnimationImageResources
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.imageResources: GD0SpecialAnimationImageResources = GD0SpecialAnimationImageResources.getInstance()
        self.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode)
        self.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode)
        self.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode)
        self.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode)
        self.NODE_17722: GD17722GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD17722GDNode)
        self.NODE_17773: GD17773GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD17773GDNode)
        self.NODE_17801: GD17801GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD17801GDNode)
        self.NODE_17831: GD17831GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD17831GDNode)
        self.NODE_17910: GD17910GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD17910GDNode)
        self.NODE_18211: GD18211GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD18211GDNode)
        self.NODE_18241: GD18241GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD18241GDNode)
        self.NODE_18301: GD18301GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD18301GDNode)
        self.NODE_18551: GD18551GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD18551GDNode)
        self.NODE_18610: GD18610GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD18610GDNode)
        self.NODE_18701: GD18701GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD18701GDNode)
        self.NODE_18711: GD18711GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD18711GDNode)
        self.NODE_18770: GD18770GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD18770GDNode)
        self.NODE_18890: GD18890GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD18890GDNode)
        self.NODE_18970: GD18970GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD18970GDNode)
        self.NODE_19072: GD19072GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD19072GDNode)
        self.NODE_19652: GD19652GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD19652GDNode)
        self.NODE_19743: GD19743GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD19743GDNode)
        self.NODE_19810: GD19810GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD19810GDNode)
        self.NODE_19883: GD19883GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD19883GDNode)
        self.NODE_20030: GD20030GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD20030GDNode)
        self.NODE_20121: GD20121GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD20121GDNode)
        self.NODE_20144: GD20144GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD20144GDNode)
        self.NODE_20354: GD20354GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD20354GDNode)
        self.NODE_20432: GD20432GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD20432GDNode)
        self.NODE_20520: GD20520GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD20520GDNode)
        self.NODE_20543: GD20543GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD20543GDNode)
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>        self.NODE_20603: GD20603GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD20603GDNode)
        self.NODE_20722: GD20722GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD20722GDNode)
        self.NODE_20744: GD20744GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD20744GDNode)
        self.NODE_20991: GD20991GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD20991GDNode)
        self.NODE_21014: GD21014GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD21014GDNode)
        self.NODE_21072: GD21072GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD21072GDNode)
        self.NODE_21142: GD21142GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD21142GDNode)
        self.NODE_21172: GD21172GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD21172GDNode)
        self.NODE_21241: GD21241GDNode = java_new_inner(self, GD0BuiltIn0GDNodes.GD21241GDNode)
    

    @staticmethod
    def getInstance() -&gt; GD0BuiltIn0GDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0BuiltIn0GDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0BuiltIn0GDNodes.instance = GD0BuiltIn0GDNodes()
        return GD0BuiltIn0GDNodes.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
# from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
# from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory
# from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
# from org.allbinary.game.canvas.GD0SpecialAnimationImageResources import GD0SpecialAnimationImageResources
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layout.GDStrings import GDStrings
# from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.game.layout.GDUtil import GDUtil


def _GD0BuiltIn0GDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0BuiltIn0GDNodes, "instance", _GD0BuiltIn0GDNodes_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layout.GDNode import GDNode


#selectedNodeIdSet=7
class GD0BuiltIn1GDNodes:
    instance: object = None
    #BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17356"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(</xsl:text><xsl:value-of select="$node17356"/><xsl:text>)
            __class__._init_fields(self)
    #BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17386"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(</xsl:text><xsl:value-of select="$node17386"/><xsl:text>)
            __class__._init_fields(self)
    #BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17416"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>: str = "Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processStats")
            gdGameLayerList: BasicArrayList = self.globals.LeftGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return self.process()
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processGDStats", gameLayerArray)
            gdGameLayerList: BasicArrayList = self.globals.LeftGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processList(self, gdGameLayerList: BasicArrayList) -&gt; None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            LeftGDGameLayer: GDGameLayer = None
            index: int = 0
            while index &lt; gdGameLayerList.size():
                initialSize: int = gdGameLayerList.size()
                LeftGDGameLayer = gdGameLayerList.get(index)
                self.gameGlobals.tempGameLayerArray[10] = LeftGDGameLayer
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>].processGD(self.gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size():
                    index = index - 1 if index != -2147483648 else 2147483647
                index = index + 1 if index != 2147483647 else -2147483648
    #BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17506"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>: str = "Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processStats")
            gdGameLayerList: BasicArrayList = self.globals.FireGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return self.process()
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processGDStats", gameLayerArray)
            gdGameLayerList: BasicArrayList = self.globals.FireGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processList(self, gdGameLayerList: BasicArrayList) -&gt; None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            FireGDGameLayer: GDGameLayer = None
            index: int = 0
            while index &lt; gdGameLayerList.size():
                initialSize: int = gdGameLayerList.size()
                FireGDGameLayer = gdGameLayerList.get(index)
                self.gameGlobals.tempGameLayerArray[12] = FireGDGameLayer
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>].processGD(self.gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size():
                    index = index - 1 if index != -2147483648 else 2147483647
                index = index + 1 if index != 2147483647 else -2147483648
    #BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17596"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(</xsl:text><xsl:value-of select="$node17596"/><xsl:text>)
            __class__._init_fields(self)
    #BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17626"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>: str = "Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true"
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)
            __class__._init_fields(self)
    #BuiltinCommonInstructions::Comment - //nodeId=17658 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD17658GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(17658)
            __class__._init_fields(self)
    #BuiltinCommonInstructions::Standard - //nodeId=17688 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD17688GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_17688", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_17688: str = "Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true"
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(17688)
            __class__._init_fields(self)
    #BuiltinCommonInstructions::ForEach - //nodeId=17859 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD17859GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_17859", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_17859: str = "Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(17859)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processStats")
            gdGameLayerList: BasicArrayList = self.globals.BackgroundGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return self.process()
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processGDStats", gameLayerArray)
            gdGameLayerList: BasicArrayList = self.globals.BackgroundGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processList(self, gdGameLayerList: BasicArrayList) -&gt; None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            BackgroundGDGameLayer: GDGameLayer = None
            index: int = 0
            while index &lt; gdGameLayerList.size():
                initialSize: int = gdGameLayerList.size()
                BackgroundGDGameLayer = gdGameLayerList.get(index)
                self.gameGlobals.tempGameLayerArray[8] = BackgroundGDGameLayer
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17864].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17885].processGD(self.gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size():
                    index = index - 1 if index != -2147483648 else 2147483647
                index = index + 1 if index != 2147483647 else -2147483648
    #BuiltinCommonInstructions::Standard - //nodeId=17956 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD17956GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_17956", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_17956: str = "Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(17956)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17961].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17979].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17961].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17979].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17961].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17979].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17961].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17979].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17961].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_17979].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::While - //nodeId=17979 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD17979GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("gdStrings", None)
            vars(self).setdefault("EVENT_AS_STRING_17979", None)
            vars(self).setdefault("iterationTotal", 0)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.game.layout.GDStrings import GDStrings
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.gdStrings: GDStrings = GDStrings.getInstance()
            self.EVENT_AS_STRING_17979: str = "Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable="
            if "iterationTotal" not in vars(self): self.iterationTotal: int = 0
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(17979)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            self.iterationTotal = 0
            while self.gameGlobals.nodeArray[self.gameGlobals.NODE_17981].process():
                self.iterationTotal = self.iterationTotal + 1 if self.iterationTotal != 9223372036854775807 else -9223372036854775808
                if java_irem(self.iterationTotal, 10000) == 0:
                    self.logUtil.putF((self.EVENT_AS_STRING_17979 if self.EVENT_AS_STRING_17979 is not None else "null") + java_str(self.gdStrings.LONG_RUNNING_WHILE_LOOP) + str(self.iterationTotal), self, self.commonStrings.PROCESS)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18027].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18045].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18067].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18085].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18107].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18045].processEnd()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18085].processEnd()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            self.iterationTotal = 0
            while self.gameGlobals.nodeArray[self.gameGlobals.NODE_17981].processIndex(index3):
                self.iterationTotal = self.iterationTotal + 1 if self.iterationTotal != 9223372036854775807 else -9223372036854775808
                if java_irem(self.iterationTotal, 10000) == 0:
                    self.logUtil.putF((self.EVENT_AS_STRING_17979 if self.EVENT_AS_STRING_17979 is not None else "null") + java_str(self.gdStrings.LONG_RUNNING_WHILE_LOOP) + str(self.iterationTotal), self, self.commonStrings.PROCESS)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18027].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18045].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18067].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18085].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18107].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18045].processEnd()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18085].processEnd()
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            self.iterationTotal = 0
            while self.gameGlobals.nodeArray[self.gameGlobals.NODE_17981].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.iterationTotal = self.iterationTotal + 1 if self.iterationTotal != 9223372036854775807 else -9223372036854775808
                if java_irem(self.iterationTotal, 10000) == 0:
                    self.logUtil.putF((self.EVENT_AS_STRING_17979 if self.EVENT_AS_STRING_17979 is not None else "null") + java_str(self.gdStrings.LONG_RUNNING_WHILE_LOOP) + str(self.iterationTotal), self, self.commonStrings.PROCESS)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18027].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18045].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18067].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18085].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18107].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18045].processEnd()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18085].processEnd()
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            self.iterationTotal = 0
            while self.gameGlobals.nodeArray[self.gameGlobals.NODE_17981].processGD(gameLayerArray):
                self.iterationTotal = self.iterationTotal + 1 if self.iterationTotal != 9223372036854775807 else -9223372036854775808
                if java_irem(self.iterationTotal, 10000) == 0:
                    self.logUtil.putF((self.EVENT_AS_STRING_17979 if self.EVENT_AS_STRING_17979 is not None else "null") + java_str(self.gdStrings.LONG_RUNNING_WHILE_LOOP) + str(self.iterationTotal), self, self.commonStrings.PROCESS)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18027].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18045].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18067].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18085].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18107].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18045].processEnd()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18085].processEnd()
            return True
    #BuiltinCommonInstructions::Standard - //nodeId=18127 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD18127GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_18127", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_18127: str = "Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18127)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18132].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18150].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18168].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18132].processIndex(index3)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18150].processIndex(index3)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18168].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18132].processMotion(motionGestureEvent, lastMotionGestureInput)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18150].processMotion(motionGestureEvent, lastMotionGestureInput)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18168].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18132].processGD(gameLayerArray)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18150].processGD(gameLayerArray)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18168].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18132].processReleased()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18150].processReleased()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18168].processReleased()
            return False
    #BuiltinCommonInstructions::Group - //nodeId=18188 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD18188GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_18188", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_18188: str = "Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18188)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            return True
    #BuiltinCommonInstructions::Standard - //nodeId=18375 - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>    @java_inherited_overloads
    class GD18375GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_18375", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_18375: str = "Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18375)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18380].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18397].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18551].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18711].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18890].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18965].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19166].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18380].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18397].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18551].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18711].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18890].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18965].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19166].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18380].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18397].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18551].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18711].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18890].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18965].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19166].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18380].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18397].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18551].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18711].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18890].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18965].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19166].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18380].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18397].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18551].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18711].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18890].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18965].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19166].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::ForEach - //nodeId=18397 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD18397GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_18397", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_18397: str = "Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18397)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processStats")
            gdGameLayerList: BasicArrayList = self.globals.Invader1GDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return self.process()
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processGDStats", gameLayerArray)
            gdGameLayerList: BasicArrayList = self.globals.Invader1GDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processList(self, gdGameLayerList: BasicArrayList) -&gt; None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            Invader1GDGameLayer: GDGameLayer = None
            index: int = 0
            while index &lt; gdGameLayerList.size():
                initialSize: int = gdGameLayerList.size()
                Invader1GDGameLayer = gdGameLayerList.get(index)
                self.gameGlobals.tempGameLayerArray[4] = Invader1GDGameLayer
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18402].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18420].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18438].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18456].processGD(self.gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size():
                    index = index - 1 if index != -2147483648 else 2147483647
                index = index + 1 if index != 2147483647 else -2147483648
    #BuiltinCommonInstructions::Standard - //nodeId=18456 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD18456GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_18456", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_18456: str = "Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18456)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18461].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18461].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18461].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18461].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18461].processReleased()
            return False
    #BuiltinCommonInstructions::Comment - //nodeId=18935 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD18935GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18935)
            __class__._init_fields(self)
    #BuiltinCommonInstructions::ForEach - //nodeId=18965 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD18965GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_18965", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_18965: str = "Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(18965)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processStats")
            size3: int = self.globals.EnemyGDGameLayerListOfList.size()
            for index3 in range(0, size3):
                gdGameLayerList: BasicArrayList = self.globals.EnemyGDGameLayerListOfList.get(index3)
                self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return self.process()
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processGDStats", gameLayerArray)
            size3: int = self.globals.EnemyGDGameLayerListOfList.size()
            for index3 in range(0, size3):
                gdGameLayerList: BasicArrayList = self.globals.EnemyGDGameLayerListOfList.get(index3)
                self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processList(self, gdGameLayerList: BasicArrayList) -&gt; None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            EnemyGDGameLayer: GDGameLayer = None
            index: int = 0
            while index &lt; gdGameLayerList.size():
                initialSize: int = gdGameLayerList.size()
                EnemyGDGameLayer = gdGameLayerList.get(index)
                self.gameGlobals.tempGameLayerArray[0] = EnemyGDGameLayer
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_18970].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19072].processGD(self.gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size():
                    index = index - 1 if index != -2147483648 else 2147483647
                index = index + 1 if index != 2147483647 else -2147483648
    #BuiltinCommonInstructions::Standard - //nodeId=19029 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19029GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19029", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19029: str = "Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19029)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19034].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19052].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19034].processIndex(index3):
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19052].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19034].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19052].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19034].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19052].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19034].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19052].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Comment - //nodeId=19136 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19136GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19136)
            __class__._init_fields(self)
    #BuiltinCommonInstructions::Standard - //nodeId=19166 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19166GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19166", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19166: str = "Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19166)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19171].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19190].processGD(self.gameGlobals.tempGameLayerArray)
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19171].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19190].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19171].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19190].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19171].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19190].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19171].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19190].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Comment - //nodeId=19206 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19206GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19206)
            __class__._init_fields(self)
    #BuiltinCommonInstructions::Standard - //nodeId=19236 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19236GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19236", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19236: str = "Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19236)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19241].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19259].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19277].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19241].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19259].processIndex(index3)
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19277].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19241].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19259].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19277].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19241].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19259].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19277].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19241].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19259].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19277].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=19296 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19296GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19296", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19296: str = "Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19296)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19301].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19319].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19337].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19301].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19319].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19337].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19301].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19319].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19337].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19301].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19319].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19337].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19301].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19319].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19337].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=19356 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19356GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19356", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19356: str = "Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19356)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19361].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19379].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19397].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19361].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19379].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19397].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19361].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19379].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19397].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19361].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19379].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19397].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19361].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19379].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19397].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=19416 - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>    @java_inherited_overloads
    class GD19416GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19416", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19416: str = "Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19416)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19421].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19439].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19457].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19421].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19439].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19457].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19421].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19439].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19457].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19421].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19439].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19457].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19421].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19439].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19457].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=19476 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19476GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19476", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19476: str = "Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19476)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19481].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19499].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19517].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19481].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19499].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19517].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19481].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19499].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19517].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19481].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19499].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19517].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19481].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19499].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19517].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node19536"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>: str = "Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(</xsl:text><xsl:value-of select="$node19536"/><xsl:text>)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            return True
    #BuiltinCommonInstructions::Standard - //nodeId=19559 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19559GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19559", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19559: str = "Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19559)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19564].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19578].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19592].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19606].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19620].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19634].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19652].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19719].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19786].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19564].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19578].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19592].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19606].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19620].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19634].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19652].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19719].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19786].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19564].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19578].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19592].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19606].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19620].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19634].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19652].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19719].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19786].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=19676 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19676GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19676", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19676: str = "Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19676)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19681].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19699].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19681].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19699].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19681].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19699].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19681].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19699].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19681].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19699].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=19719 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19719GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19719", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19719: str = "Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19719)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19724].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19743].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19724].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19743].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19724].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19743].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=19786 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19786GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19786", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19786: str = "Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19786)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19791].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19810].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19791].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19810].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19791].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19810].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=19906 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19906GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19906", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19906: str = "Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19906)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19911].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19925].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19911].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19925].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19911].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19925].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=19925 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19925GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>            vars(self).setdefault("EVENT_AS_STRING_19925", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19925: str = "Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19925)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19930].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19948].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19930].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19948].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19930].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19948].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19930].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19948].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19930].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19948].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=19968 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19968GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19968", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19968: str = "Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19968)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19973].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19987].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19973].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19987].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19973].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19987].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=19987 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD19987GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_19987", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_19987: str = "Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(19987)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19992].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20010].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19992].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20010].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19992].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20010].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19992].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20010].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19992].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20010].processReleased()
                return True
            return False
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>    #BuiltinCommonInstructions::Standard - //nodeId=20049 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20049GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20049", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20049: str = "Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20049)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20054].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20072].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20094].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20072].processEnd()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20054].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20072].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20094].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20072].processEnd()
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20054].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20072].processCreate()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20094].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20072].processEnd()
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20054].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20072].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20094].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20072].processEnd()
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20054].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20094].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20072].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=20258 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20258GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20258", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20258: str = "Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20258)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20263].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20282].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20296].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20328].processGD(self.gameGlobals.tempGameLayerArray)
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20263].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20282].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20296].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20328].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20263].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20282].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20296].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20328].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20263].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20282].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20296].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20328].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20263].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20282].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20296].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20328].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=20455 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20455GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20455", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20455: str = "Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20455)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20460].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20478].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20460].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20478].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20460].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20478].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20460].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20478].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20460].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20478].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Group - //nodeId=20497 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20497GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20497", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20497: str = "Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20497)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            return True
    #BuiltinCommonInstructions::Group - //nodeId=20699 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20699GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20699", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20699: str = "Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20699)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            return True
    #BuiltinCommonInstructions::ForEach - //nodeId=20805 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20805GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20805", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20805: str = "Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20805)
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processStats")
            gdGameLayerList: BasicArrayList = self.globals.UFOGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return self.process()
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            java_super_call(super(), "processGDStats", gameLayerArray)
            gdGameLayerList: BasicArrayList = self.globals.UFOGDGameLayerList
            self.processList(gdGameLayerList)
            return True
        

        # throws Exception
        def processList(self, gdGameLayerList: BasicArrayList) -&gt; None:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            from org.allbinary.util.BasicArrayList import BasicArrayList
            UFOGDGameLayer: GDGameLayer = None
            index: int = 0
            while index &lt; gdGameLayerList.size():
                initialSize: int = gdGameLayerList.size()
                UFOGDGameLayer = gdGameLayerList.get(index)
                self.gameGlobals.tempGameLayerArray[15] = UFOGDGameLayer
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20810].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20828].processGD(self.gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size():
                    index = index - 1 if index != -2147483648 else 2147483647
                index = index + 1 if index != 2147483647 else -2147483648
    #BuiltinCommonInstructions::Standard - //nodeId=20828 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20828GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20828", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20828: str = "Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20828)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20833].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20847].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20833].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20847].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20833].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20847].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20833].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20847].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20833].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20847].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=20877 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD20877GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_20877", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_20877: str = "Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(20877)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20882].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20901].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20915].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20929].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20947].processGD(self.gameGlobals.tempGameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20965].processGD(self.gameGlobals.tempGameLayerArray)
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20882].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20901].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20915].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20929].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20947].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20965].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20882].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20901].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20915].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20929].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20947].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20965].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20882].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20901].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20915].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20929].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20947].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20965].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20882].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20901].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20915].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20929].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20947].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_20965].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=21095 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD21095GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_21095", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_21095: str = "Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(21095)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21100].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21100].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21100].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21100].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21100].processReleased()
            return False
    #BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node21119"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>: str = "Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(</xsl:text><xsl:value-of select="$node21119"/><xsl:text>)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            return True
    #BuiltinCommonInstructions::Standard - //nodeId=21267 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD21267GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_21267", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_21267: str = "Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(21267)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21272].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21290].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21272].processIndex(index3)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21290].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21272].processMotion(motionGestureEvent, lastMotionGestureInput)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21290].processMotion(motionGestureEvent, lastMotionGestureInput)
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21272].processGD(gameLayerArray)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21290].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21272].processReleased()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21290].processReleased()
            return False

    def _init_fields(self) -&gt; None:
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationImageResources import GD0SpecialAnimationImageResources
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.imageResources: GD0SpecialAnimationImageResources = GD0SpecialAnimationImageResources.getInstance()
        self.NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode)
        self.NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode)
        self.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode)
        self.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode)
        self.NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode)
        self.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode)
        self.NODE_17658: GD17658GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD17658GDNode)
        self.NODE_17688: GD17688GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD17688GDNode)
        self.NODE_17859: GD17859GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD17859GDNode)
        self.NODE_17956: GD17956GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD17956GDNode)
        self.NODE_17979: GD17979GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD17979GDNode)
        self.NODE_18127: GD18127GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD18127GDNode)
        self.NODE_18188: GD18188GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD18188GDNode)
        self.NODE_18375: GD18375GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD18375GDNode)
        self.NODE_18397: GD18397GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD18397GDNode)
        self.NODE_18456: GD18456GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD18456GDNode)
        self.NODE_18935: GD18935GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD18935GDNode)
        self.NODE_18965: GD18965GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD18965GDNode)
        self.NODE_19029: GD19029GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19029GDNode)
        self.NODE_19136: GD19136GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19136GDNode)
        self.NODE_19166: GD19166GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19166GDNode)
        self.NODE_19206: GD19206GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19206GDNode)
        self.NODE_19236: GD19236GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19236GDNode)
        self.NODE_19296: GD19296GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19296GDNode)
        self.NODE_19356: GD19356GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19356GDNode)
        self.NODE_19416: GD19416GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19416GDNode)
        self.NODE_19476: GD19476GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19476GDNode)
        self.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode)
        self.NODE_19559: GD19559GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19559GDNode)
        self.NODE_19676: GD19676GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19676GDNode)
        self.NODE_19719: GD19719GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19719GDNode)
        self.NODE_19786: GD19786GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19786GDNode)
        self.NODE_19906: GD19906GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19906GDNode)
        self.NODE_19925: GD19925GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19925GDNode)
        self.NODE_19968: GD19968GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19968GDNode)
        self.NODE_19987: GD19987GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD19987GDNode)
        self.NODE_20049: GD20049GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD20049GDNode)
        self.NODE_20258: GD20258GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD20258GDNode)
        self.NODE_20455: GD20455GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD20455GDNode)
        self.NODE_20497: GD20497GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD20497GDNode)
        self.NODE_20699: GD20699GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD20699GDNode)
        self.NODE_20805: GD20805GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD20805GDNode)
        self.NODE_20828: GD20828GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD20828GDNode)
        self.NODE_20877: GD20877GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD20877GDNode)
        self.NODE_21095: GD21095GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD21095GDNode)
        self.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>: GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode)
        self.NODE_21267: GD21267GDNode = java_new_inner(self, GD0BuiltIn1GDNodes.GD21267GDNode)
    

    @staticmethod
    def getInstance() -&gt; GD0BuiltIn1GDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0BuiltIn1GDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0BuiltIn1GDNodes.instance = GD0BuiltIn1GDNodes()
        return GD0BuiltIn1GDNodes.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
# from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
# from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory
# from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
# from org.allbinary.game.canvas.GD0SpecialAnimationImageResources import GD0SpecialAnimationImageResources
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layout.GDStrings import GDStrings
# from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.io.file.FileSystem import FileSystem
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text># from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.game.layout.GDUtil import GDUtil


def _GD0BuiltIn1GDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0BuiltIn1GDNodes, "instance", _GD0BuiltIn1GDNodes_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layout.GDNode import GDNode


#selectedNodeIdSet=4
class GD1BuiltIn0GDNodes:
    instance: object = None
    #BuiltinCommonInstructions::Standard - //nodeId=22250 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD22250GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_22250", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_22250: str = "Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(22250)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22255].process():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22266].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22284].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22302].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22320].process()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22338].process()
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22255].processIndex(index3):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22266].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22284].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22302].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22320].processIndex(index3)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22338].processIndex(index3)
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22255].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22266].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22284].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22302].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22320].processMotion(motionGestureEvent, lastMotionGestureInput)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22338].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22255].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22266].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22284].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22302].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22320].processGD(gameLayerArray)
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22338].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22255].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22266].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22284].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22302].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22320].processReleased()
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22338].processReleased()
                return True
            return False
    #BuiltinCommonInstructions::Standard - //nodeId=22424 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD22424GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_22424", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_22424: str = "Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(22424)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22429].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22440].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22429].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22440].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22429].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22440].processReleased()
                return True
            return False

    def _init_fields(self) -&gt; None:
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory
        from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
        from org.allbinary.game.canvas.GD1SpecialAnimationImageResources import GD1SpecialAnimationImageResources
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.gdObjectsFactory: GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance()
        self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        self.imageResources: GD1SpecialAnimationImageResources = GD1SpecialAnimationImageResources.getInstance()
        self.NODE_22250: GD22250GDNode = java_new_inner(self, GD1BuiltIn0GDNodes.GD22250GDNode)
        self.NODE_22424: GD22424GDNode = java_new_inner(self, GD1BuiltIn0GDNodes.GD22424GDNode)
    

    @staticmethod
    def getInstance() -&gt; GD1BuiltIn0GDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1BuiltIn0GDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1BuiltIn0GDNodes.instance = GD1BuiltIn0GDNodes()
        return GD1BuiltIn0GDNodes.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
# from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
# from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory
# from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
# from org.allbinary.game.canvas.GD1SpecialAnimationImageResources import GD1SpecialAnimationImageResources
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layout.GDStrings import GDStrings
# from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.game.layout.GDUtil import GDUtil


def _GD1BuiltIn0GDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1BuiltIn0GDNodes, "instance", _GD1BuiltIn0GDNodes_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layout.GDNode import GDNode


#selectedNodeIdSet=7
class GD1BuiltIn1GDNodes:
    instance: object = None
    #BuiltinCommonInstructions::Comment - //nodeId=22357 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD22357GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(22357)
            __class__._init_fields(self)
    #BuiltinCommonInstructions::Standard - //nodeId=22387 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    @java_inherited_overloads
    class GD22387GDNode(GDNode):
        def _java_defaults(self):
            vars(self).setdefault("nullUtil", None)
            vars(self).setdefault("gdUtil", None)
            vars(self).setdefault("gameGlobals", None)
            vars(self).setdefault("gdExtensionGDNodes", None)
            vars(self).setdefault("globals", None)
            vars(self).setdefault("EVENT_AS_STRING_22387", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
            from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
            from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.game.layout.GDUtil import GDUtil
            self.nullUtil: NullUtil = NullUtil.getInstance()
            self.gdUtil: GDUtil = GDUtil.getInstance()
            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
            self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
            self.EVENT_AS_STRING_22387: str = "Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        

        def __init__(self) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(22387)
            __class__._init_fields(self)
        

        # throws Exception
        def process(self) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processIndex(self, index3: int) -&gt; bool:
            java_super_call(super(), "processStats")
            return True
        

        # throws Exception
        def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
            from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
            from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
            java_super_call(super(), "processMotionStats", motionGestureEvent)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22392].processMotion(motionGestureEvent, lastMotionGestureInput):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22406].processMotion(motionGestureEvent, lastMotionGestureInput)
            return True
        

        # throws Exception
        def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
            from org.allbinary.game.layer.GDGameLayer import GDGameLayer
            java_super_call(super(), "processGDStats", gameLayerArray)
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22392].processGD(gameLayerArray):
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22406].processGD(gameLayerArray)
            return True
        

        # throws Exception
        def processReleased(self) -&gt; bool:
            java_super_call(super(), "processReleasedStats")
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22392].processReleased():
                self.gameGlobals.nodeArray[self.gameGlobals.NODE_22406].processReleased()
                return True
            return False

    def _init_fields(self) -&gt; None:
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory
        from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
        from org.allbinary.game.canvas.GD1SpecialAnimationImageResources import GD1SpecialAnimationImageResources
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.gdObjectsFactory: GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance()
        self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        self.imageResources: GD1SpecialAnimationImageResources = GD1SpecialAnimationImageResources.getInstance()
        self.NODE_22357: GD22357GDNode = java_new_inner(self, GD1BuiltIn1GDNodes.GD22357GDNode)
        self.NODE_22387: GD22387GDNode = java_new_inner(self, GD1BuiltIn1GDNodes.GD22387GDNode)
    

    @staticmethod
    def getInstance() -&gt; GD1BuiltIn1GDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1BuiltIn1GDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1BuiltIn1GDNodes.instance = GD1BuiltIn1GDNodes()
        return GD1BuiltIn1GDNodes.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
# from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
# from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory
# from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
# from org.allbinary.game.canvas.GD1SpecialAnimationImageResources import GD1SpecialAnimationImageResources
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layout.GDStrings import GDStrings
# from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.game.layout.GDUtil import GDUtil


def _GD1BuiltIn1GDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1BuiltIn1GDNodes, "instance", _GD1BuiltIn1GDNodes_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
