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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


#LayoutCondition name=Phase1
@java_inherited_overloads
class GD0SpecialAnimationConditionGDNodes(SpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("nullUtil", None)
        vars(self).setdefault("arrayUtil", None)
        vars(self).setdefault("stringUtil", None)
        vars(self).setdefault("EMPTY_STRING", None)
        vars(self).setdefault("touchScreenFactory", None)
        vars(self).setdefault("touchMotionGestureFactory", None)
        vars(self).setdefault("rectangleCollisionUtil", None)
        vars(self).setdefault("smallIntegerSingletonFactory", None)
        vars(self).setdefault("groupLayerManagerListener", None)
        vars(self).setdefault("gameGlobalsFactory", None)
        vars(self).setdefault("gdNodes", None)
        vars(self).setdefault("objectStrings", None)
        vars(self).setdefault("gdNodeStatsFactory", None)
        vars(self).setdefault("gameTickTimeDelayHelper", None)
        vars(self).setdefault("gameTickDisplayInfoSingleton", None)
        vars(self).setdefault("gdBehaviorUtil", None)
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("gdExtensionGDNodes", None)
        vars(self).setdefault("globals", None)
        vars(self).setdefault("gdObjectsFactory", None)
        vars(self).setdefault("imageResources", None)
        vars(self).setdefault("resources", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.game.layout.GDNodeUtil import GDNodeUtil
        from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
        from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
        from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.input.motion.button.TouchScreenFactory import TouchScreenFactory
        from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
        from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.EMPTY_STRING: str = self.stringUtil.EMPTY_STRING
        self.touchScreenFactory: TouchScreenFactory = TouchScreenFactory.getInstance()
        self.touchMotionGestureFactory: TouchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        self.rectangleCollisionUtil: RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.groupLayerManagerListener: GroupLayerManagerListener = GroupLayerManagerListener.getInstance()
        self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
        self.gdNodes: GDNodes = GDNodeUtil.getInstance().getOrCreateInstance(0)
        self.objectStrings: GDObjectStrings = GDObjectStrings.getInstance()
        self.gdNodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
        self.gameTickTimeDelayHelper: GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.gdBehaviorUtil: GDBehaviorUtil = GDBehaviorUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
        self.imageResources: GD0SpecialAnimationImageResources = GD0SpecialAnimationImageResources.getInstance()
        self.resources: GD0SpecialAnimationGDResources = GD0SpecialAnimationGDResources.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD0SpecialAnimationConditionGDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0SpecialAnimationConditionGDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0SpecialAnimationConditionGDNodes.instance = GD0SpecialAnimationConditionGDNodes()
        return GD0SpecialAnimationConditionGDNodes.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGDResources import GD0SpecialAnimationGDResources
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGDResources import GD0SpecialAnimationGDResources
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from javax.microedition.lcdui.Canvas import Canvas
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.game.input.GDRGameInputProcessor import GDRGameInputProcessor
        from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
        from org.allbinary.game.input.InputFactory import InputFactory
        from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDNode import GDNode
        from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
        from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
        from org.allbinary.graphics.GPoint import GPoint
        from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
        from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
        from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
        from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
        from org.allbinary.thread.NullRunnable import NullRunnable
        from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
        from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.thread.ABRunnable import ABRunnable
        from org.allbinary.game.layout.GDUtil import GDUtil
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        try:
            self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            scale: float = GD0LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = 1.0
            _java_listener_owner = self
            class _JavaListenerN69197(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
                    self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>: str = "Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if self.gameGlobalsFactory.newCanvas:
                        self.logUtil.putF(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>, self, self.commonStrings.PROCESS)
                        return True
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>), self, self.commonStrings.PROCESS, e)
                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>: GDNode = _JavaListenerN69197(</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>] is not None:
                raise RuntimeError("</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            _java_listener_owner = self
            class _JavaListenerN70384(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_17961: str = "Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: "
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if self.globals.invader1Count &lt; 9:
                        java_super_call(super(), "processStatsE")
                        return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        if self.globals.invader1Count &lt; 9:
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_17961), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_17961: GDNode = _JavaListenerN70384(17961)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17961] is not None:
                raise RuntimeError("17961")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_17961] = NODE_17961
            _java_listener_owner = self
            class _JavaListenerN71695(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_17981: str = "Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: "
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if self.globals.invader1Count &lt; 9:
                        java_super_call(super(), "processStatsE")
                        return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        if self.globals.invader1Count &lt; 9:
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_17981), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_17981: GDNode = _JavaListenerN71695(17981)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_17981] is not None:
                raise RuntimeError("17981")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_17981] = NODE_17981
            _java_listener_owner = self
            class _JavaListenerN73006(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gameTickTimeDelayHelper: GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_18246: str = "Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    result: bool = False
                    if self.gameGlobals.controlsTimeoutTime == -1:
                        result = True
                    else:
                        pass
                    java_super_call(super(), "processStatsE")
                    return result
                

                # throws Exception
                def processIndex(self, index: int) -&gt; bool:
                    java_super_call(super(), "processIndexStats", index)
                    return self.process()
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_18246), self, self.commonStrings.PROCESS, e)
                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_18246: GDNode = _JavaListenerN73006(18246)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18246] is not None:
                raise RuntimeError("18246")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18246] = NODE_18246
            _java_listener_owner = self
            class _JavaListenerN74534(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gameTickTimeDelayHelper: GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_18306: str = "Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    result: bool = False
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                    if self.gameGlobals.controlsTimeoutTime &lt; (_jw if (_jw := self.gameTickTimeDelayHelper.startTime - 3000) &lt;= 1073741823 and _jw &gt;= -1073741823 else ((_jw + 0x8000000000000000) &amp; 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000):
                        result = True
                    else:
                        pass
                    java_super_call(super(), "processStatsE")
                    return result
                

                # throws Exception
                def processIndex(self, index: int) -&gt; bool:
                    java_super_call(super(), "processIndexStats", index)
                    return self.process()
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_18306), self, self.commonStrings.PROCESS, e)
                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_18306: GDNode = _JavaListenerN74534(18306)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18306] is not None:
                raise RuntimeError("18306")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18306] = NODE_18306
            _java_listener_owner = self
            class _JavaListenerN76078(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gameTickTimeDelayHelper: GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.resources: GD0SpecialAnimationGDResources = GD0SpecialAnimationGDResources.getInstance()
                    self.EVENT_AS_STRING_18375: str = "Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable="
                    self.CONDITION_AS_STRING_18380: str = "Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    setattr(self.globals.InvaderTimerTimeDelayHelper, "delay", int((java_divide(1000 * self.gdUtil.Variable(self.globals.delayNominator), self.gdUtil.GlobalVariable(self.gameGlobals.defaultDenominator)))))
                    if self.globals.InvaderTimerTimeDelayHelper.isTime(self.gameTickTimeDelayHelper.startTime):
                        return True
                    else:
                        return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_18380), self, self.commonStrings.PROCESS, e)
                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_18380: GDNode = _JavaListenerN76078(18380)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18380] is not None:
                raise RuntimeError("18380")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18380] = NODE_18380
            _java_listener_owner = self
            class _JavaListenerN77637(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_18461: str = "Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters="
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    result: bool = True
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18463].process()):
                        result = False
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18481].process()):
                        result = False
                    if result:
                        self.processSub()
                    return result
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    result: bool = True
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18463].processMotion(motionGestureEvent, lastMotionGestureInput)):
                        result = False
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18481].processMotion(motionGestureEvent, lastMotionGestureInput)):
                        result = False
                    if result:
                        self.processMotionSub(motionGestureEvent, lastMotionGestureInput)
                    return result
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    result: bool = True
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18463].processGD(gameLayerArray)):
                        result = False
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18481].processGD(gameLayerArray)):
                        result = False
                    if result:
                        self.processArraySub(gameLayerArray)
                    return result
                

                # throws Exception
                def processSub(self) -&gt; None:
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18506].processCreate()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18528].process()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18506].processEnd()
                

                # throws Exception
                def processMotionSub(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; None:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18506].processCreate()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18528].processMotion(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18506].processEnd()
                

                # throws Exception
                def processArraySub(self, gameLayerArray: list[GDGameLayer]) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18506].processGD(self.gameGlobals.tempGameLayerArray)
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18528].processGD(gameLayerArray)
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18506].processEnd()
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_18461: GDNode = _JavaListenerN77637(18461)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18461] is not None:
                raise RuntimeError("18461")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18461] = NODE_18461
            _java_listener_owner = self
            class _JavaListenerN80293(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_18463: str = "Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if self.globals.bombCount &lt; self.gdUtil.Variable(self.globals.BOMB_MAX):
                        java_super_call(super(), "processStatsE")
                        return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        Invader1GDGameLayer: GDGameLayer = gameLayerArray[4]
                        Invader1: Invader1 = Invader1GDGameLayer.gdObject
                        if self.globals.bombCount &lt; self.gdUtil.Variable(self.globals.BOMB_MAX):
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_18463), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_18463: GDNode = _JavaListenerN80293(18463)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18463] is not None:
                raise RuntimeError("18463")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18463] = NODE_18463
            _java_listener_owner = self
            class _JavaListenerN81810(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_18481: str = "Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if self.globals.randomValue &lt; self.gdUtil.Variable(self.globals.bombFrequency):
                        java_super_call(super(), "processStatsE")
                        return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        Invader1GDGameLayer: GDGameLayer = gameLayerArray[4]
                        Invader1: Invader1 = Invader1GDGameLayer.gdObject
                        if self.globals.randomValue &lt; self.gdUtil.Variable(self.globals.bombFrequency):
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_18481), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_18481: GDNode = _JavaListenerN81810(18481)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18481] is not None:
                raise RuntimeError("18481")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18481] = NODE_18481
            _java_listener_owner = self
            class _JavaListenerN83327(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_18615: str = "Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters="
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    result: bool = True
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18617].process()):
                        result = False
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18635].process()):
                        result = False
                    if result:
                        self.processSub()
                    return result
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    result: bool = True
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18617].processMotion(motionGestureEvent, lastMotionGestureInput)):
                        result = False
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18635].processMotion(motionGestureEvent, lastMotionGestureInput)):
                        result = False
                    if result:
                        self.processMotionSub(motionGestureEvent, lastMotionGestureInput)
                    return result
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    result: bool = True
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18617].processGD(gameLayerArray)):
                        result = False
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18635].processGD(gameLayerArray)):
                        result = False
                    if result:
                        self.processArraySub(gameLayerArray)
                    return result
                

                # throws Exception
                def processSub(self) -&gt; None:
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18660].processCreate()
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18682].process()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18660].processEnd()
                

                # throws Exception
                def processMotionSub(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; None:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18660].processCreate()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18682].processMotion(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18660].processEnd()
                

                # throws Exception
                def processArraySub(self, gameLayerArray: list[GDGameLayer]) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18660].processGD(self.gameGlobals.tempGameLayerArray)
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18682].processGD(gameLayerArray)
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18660].processEnd()
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_18615: GDNode = _JavaListenerN83327(18615)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18615] is not None:
                raise RuntimeError("18615")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18615] = NODE_18615
            _java_listener_owner = self
            class _JavaListenerN85983(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_18617: str = "Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if self.globals.bombCount &lt; self.gdUtil.Variable(self.globals.BOMB_MAX):
                        java_super_call(super(), "processStatsE")
                        return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        Invader2GDGameLayer: GDGameLayer = gameLayerArray[5]
                        Invader2: Invader2 = Invader2GDGameLayer.gdObject
                        if self.globals.bombCount &lt; self.gdUtil.Variable(self.globals.BOMB_MAX):
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_18617), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_18617: GDNode = _JavaListenerN85983(18617)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18617] is not None:
                raise RuntimeError("18617")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18617] = NODE_18617
            _java_listener_owner = self
            class _JavaListenerN87500(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_18635: str = "Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if self.globals.randomValue &lt; self.gdUtil.Variable(self.globals.bombFrequency):
                        java_super_call(super(), "processStatsE")
                        return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        Invader2GDGameLayer: GDGameLayer = gameLayerArray[5]
                        Invader2: Invader2 = Invader2GDGameLayer.gdObject
                        if self.globals.randomValue &lt; self.gdUtil.Variable(self.globals.bombFrequency):
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_18635), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_18635: GDNode = _JavaListenerN87500(18635)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18635] is not None:
                raise RuntimeError("18635")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18635] = NODE_18635
            _java_listener_owner = self
            class _JavaListenerN89017(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_18775: str = "Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters="
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    result: bool = True
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18777].process()):
                        result = False
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18795].process()):
                        result = False
                    if result:
                        self.processSub()
                    return result
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    result: bool = True
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18777].processMotion(motionGestureEvent, lastMotionGestureInput)):
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                        result = False
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18795].processMotion(motionGestureEvent, lastMotionGestureInput)):
                        result = False
                    if result:
                        self.processMotionSub(motionGestureEvent, lastMotionGestureInput)
                    return result
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    result: bool = True
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18777].processGD(gameLayerArray)):
                        result = False
                    if not (self.gameGlobals.nodeArray[self.gameGlobals.NODE_18795].processGD(gameLayerArray)):
                        result = False
                    if result:
                        self.processArraySub(gameLayerArray)
                    return result
                

                # throws Exception
                def processSub(self) -&gt; None:
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processCreate()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18842].process()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18860].process()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processEnd()
                

                # throws Exception
                def processMotionSub(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; None:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processCreate()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18842].processMotion(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18860].processMotion(motionGestureEvent, lastMotionGestureInput)
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processEnd()
                

                # throws Exception
                def processArraySub(self, gameLayerArray: list[GDGameLayer]) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processGD(self.gameGlobals.tempGameLayerArray)
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18842].processGD(gameLayerArray)
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_18860].processGD(gameLayerArray)
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processEnd()
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_18775: GDNode = _JavaListenerN89017(18775)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18775] is not None:
                raise RuntimeError("18775")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18775] = NODE_18775
            _java_listener_owner = self
            class _JavaListenerN91877(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_18777: str = "Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if self.globals.bombCount &lt; self.gdUtil.Variable(self.globals.BOMB_MAX):
                        java_super_call(super(), "processStatsE")
                        return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        Invader3GDGameLayer: GDGameLayer = gameLayerArray[6]
                        Invader3: Invader3 = Invader3GDGameLayer.gdObject
                        if self.globals.bombCount &lt; self.gdUtil.Variable(self.globals.BOMB_MAX):
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_18777), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_18777: GDNode = _JavaListenerN91877(18777)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18777] is not None:
                raise RuntimeError("18777")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18777] = NODE_18777
            _java_listener_owner = self
            class _JavaListenerN93394(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_18795: str = "Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if self.globals.randomValue &lt; self.gdUtil.Variable(self.globals.bombFrequency):
                        java_super_call(super(), "processStatsE")
                        return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        Invader3GDGameLayer: GDGameLayer = gameLayerArray[6]
                        Invader3: Invader3 = Invader3GDGameLayer.gdObject
                        if self.globals.randomValue &lt; self.gdUtil.Variable(self.globals.bombFrequency):
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_18795), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_18795: GDNode = _JavaListenerN93394(18795)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18795] is not None:
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                raise RuntimeError("18795")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18795] = NODE_18795
            _java_listener_owner = self
            class _JavaListenerN94911(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_18975: str = "Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        EnemyGDGameLayer: GDGameLayer = gameLayerArray[0]
                        Enemy: Enemy = EnemyGDGameLayer.gdObject
                        if EnemyGDGameLayer.getXP() &lt; 60:
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_18975), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_18975: GDNode = _JavaListenerN94911(18975)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_18975] is not None:
                raise RuntimeError("18975")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18975] = NODE_18975
            _java_listener_owner = self
            class _JavaListenerN96335(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19034: str = "Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: "
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if float(self.globals.delayNominator) &gt; 0.1:
                        java_super_call(super(), "processStatsE")
                        return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        EnemyGDGameLayer: GDGameLayer = gameLayerArray[0]
                        Enemy: Enemy = EnemyGDGameLayer.gdObject
                        if float(self.globals.delayNominator) &gt; 0.1:
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19034), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19034: GDNode = _JavaListenerN96335(19034)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19034] is not None:
                raise RuntimeError("19034")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19034] = NODE_19034
            _java_listener_owner = self
            class _JavaListenerN97778(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19077: str = "Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),"
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        EnemyGDGameLayer: GDGameLayer = gameLayerArray[0]
                        Enemy: Enemy = EnemyGDGameLayer.gdObject
                        if EnemyGDGameLayer.getXP() &gt; self.gdUtil.SceneWindowWidth():
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19077), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19077: GDNode = _JavaListenerN97778(19077)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19077] is not None:
                raise RuntimeError("19077")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19077] = NODE_19077
            _java_listener_owner = self
            class _JavaListenerN99217(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19171: str = "Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    EnemySize2: int = self.globals.EnemyGDGameLayerListOfList.size()
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                    for EnemyIndex2 in range(0, EnemySize2):
                        gdGameLayerList2: BasicArrayList = (self.globals.EnemyGDGameLayerListOfList.get(EnemyIndex2))
                        gdGameLayerList: BasicArrayList = self.globals.BaseGDGameLayerList
                        index2: int = 0
                        while index2 &lt; gdGameLayerList2.size():
                            initialSize2: int = gdGameLayerList2.size()
                            gameLayer2: GDGameLayer = gdGameLayerList2.get(index2)
                            index: int = 0
                            while index &lt; gdGameLayerList.size():
                                initialSize: int = gdGameLayerList.size()
                                gameLayer: GDGameLayer = gdGameLayerList.get(index)
                                if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                                    if java_predicate(gameLayer2, "isDestroyed"):
                                        self.logUtil.putF(java_str(self.CONDITION_AS_STRING_19171) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                        return result
                                    self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                                    self.gameGlobals.tempGameLayerArray[1] = gameLayer
                                    self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                                    self.gameGlobals.tempGameLayerArray[44] = gameLayer
                                    result = True
                                if initialSize &gt; gdGameLayerList.size():
                                    index = index - 1 if index != -2147483648 else 2147483647
                                index = index + 1 if index != 2147483647 else -2147483648
                            if initialSize2 &gt; gdGameLayerList2.size():
                                index2 = index2 - 1 if index2 != -2147483648 else 2147483647
                            index2 = index2 + 1 if index2 != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

                # throws Exception
                def processIndex(self, index3: int) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    EnemySize2: int = self.globals.EnemyGDGameLayerListOfList.size()
                    for EnemyIndex2 in range(0, EnemySize2):
                        gdGameLayerList2: BasicArrayList = (self.globals.EnemyGDGameLayerListOfList.get(EnemyIndex2))
                        gdGameLayerList: BasicArrayList = self.globals.BaseGDGameLayerList
                        gameLayer2: GDGameLayer = gdGameLayerList2.get(index3)
                        index: int = 0
                        while index &lt; gdGameLayerList.size():
                            initialSize: int = gdGameLayerList.size()
                            gameLayer: GDGameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                                if java_predicate(gameLayer2, "isDestroyed"):
                                    self.logUtil.putF(java_str(self.CONDITION_AS_STRING_19171) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                    return result
                                self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[1] = gameLayer
                                self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[44] = gameLayer
                                result = True
                            if initialSize &gt; gdGameLayerList.size():
                                index = index - 1 if index != -2147483648 else 2147483647
                            index = index + 1 if index != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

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
                    result: bool = False
                    try:
                        BaseGDGameLayerList: BasicArrayList = self.globals.BaseGDGameLayerList
                        if BaseGDGameLayerList.size() == 0:
                            return False
                        BaseGDGameLayer25: GDGameLayer = BaseGDGameLayerList.get(0)
                        Base25: Base = BaseGDGameLayer25.gdObject
                        sizeG: int = self.globals.EnemyGDGameLayerListOfList.size()
                        for indexG in range(0, sizeG):
                            EnemyGDGameLayerList: BasicArrayList = self.globals.EnemyGDGameLayerListOfList.get(indexG)
                            if EnemyGDGameLayerList.size() == 0:
                                return False
                            EnemyGDGameLayer: GDGameLayer = EnemyGDGameLayerList.get(0)
                            Enemy: Enemy = EnemyGDGameLayer.gdObject
                            if BaseGDGameLayer25.getCollidableInferface().isCollision(BaseGDGameLayer25, EnemyGDGameLayer):
                                if java_predicate(BaseGDGameLayer25, "isDestroyed"):
                                    self.logUtil.putF(java_str(self.CONDITION_AS_STRING_19171) + " GD Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                    return result
                                gameLayerArray[0] = EnemyGDGameLayer
                                gameLayerArray[44] = BaseGDGameLayer25
                                result = True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19171), self, self.commonStrings.PROCESS, e)
                    return result
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19171: GDNode = _JavaListenerN99217(19171)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19171] is not None:
                raise RuntimeError("19171")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19171] = NODE_19171
            _java_listener_owner = self
            class _JavaListenerN103682(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19241: str = "Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: "
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if self.globals.enemyCount &lt; 3:
                        java_super_call(super(), "processStatsE")
                        return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        if self.globals.enemyCount &lt; 3:
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19241), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19241: GDNode = _JavaListenerN103682(19241)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19241] is not None:
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                raise RuntimeError("19241")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19241] = NODE_19241
            _java_listener_owner = self
            class _JavaListenerN104993(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19301: str = "Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: "
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if self.globals.enemyCount &lt; 7:
                        java_super_call(super(), "processStatsE")
                        return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        if self.globals.enemyCount &lt; 7:
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19301), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19301: GDNode = _JavaListenerN104993(19301)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19301] is not None:
                raise RuntimeError("19301")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19301] = NODE_19301
            _java_listener_owner = self
            class _JavaListenerN106304(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19361: str = "Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: "
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if self.globals.enemyCount &lt; 12:
                        java_super_call(super(), "processStatsE")
                        return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        if self.globals.enemyCount &lt; 12:
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19361), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19361: GDNode = _JavaListenerN106304(19361)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19361] is not None:
                raise RuntimeError("19361")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19361] = NODE_19361
            _java_listener_owner = self
            class _JavaListenerN107615(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19421: str = "Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: "
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if self.globals.enemyCount &lt; 18:
                        java_super_call(super(), "processStatsE")
                        return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        if self.globals.enemyCount &lt; 18:
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19421), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19421: GDNode = _JavaListenerN107615(19421)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19421] is not None:
                raise RuntimeError("19421")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19421] = NODE_19421
            _java_listener_owner = self
            class _JavaListenerN108926(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19481: str = "Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: "
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if self.globals.enemyCount &lt; 23:
                        java_super_call(super(), "processStatsE")
                        return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        if self.globals.enemyCount &lt; 23:
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19481), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19481: GDNode = _JavaListenerN108926(19481)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19481] is not None:
                raise RuntimeError("19481")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19481] = NODE_19481
            _java_listener_owner = self
            class _JavaListenerN110237(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.touchMotionGestureFactory: TouchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19564: str = "Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,"
                    self.released: bool = True
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19578].process()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19592].process()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19606].process()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19620].process()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19634].process()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19652].process()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19719].process()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19786].process()
                    return True
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    if motionGestureEvent.getMotionGesture() is self.touchMotionGestureFactory.RELEASED:
                        self.released = True
                        return False
                    if motionGestureEvent.getMotionGesture() is self.touchMotionGestureFactory.PRESSED:
                        self.released = False
                    if self.released:
                        return False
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
                def processReleased(self) -&gt; bool:
                    self.processReleasedStats()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19578].processReleased()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19592].processReleased()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19606].processReleased()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19620].processReleased()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19634].processReleased()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19652].processReleased()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19719].processReleased()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_19786].processReleased()
                    return True
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19564), self, self.commonStrings.PROCESS, e)
                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19564: GDNode = _JavaListenerN110237(19564)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19564] is not None:
                raise RuntimeError("19564")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19564] = NODE_19564
            _java_listener_owner = self
            class _JavaListenerN113263(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.touchMotionGestureFactory: TouchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
                    self.rectangleCollisionUtil: RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19657: str = "Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,"
                    _java_listener_owner = self
                    class _JavaListenerN113587(ABRunnable):
                
                        def __init__(self, *_java_args) -&gt; None:
                            super().__init__(*_java_args)
                            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                            self.logUtil: LogUtil = LogUtil.getInstance()
                            self.commonStrings: CommonStrings = CommonStrings.getInstance()
                            self.gdNodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
                            self.gdUtil: GDUtil = GDUtil.getInstance()
                            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()


                        def run(self) -&gt; None:
                            try:
                                self.gdNodeStatsFactory.push(0, 19657)
                                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19676].process()
                                self.gdNodeStatsFactory.push(1, 19657)
                            except Exception as e:
                                self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + "Runnable", self, self.commonStrings.RUN, e)
                    self.runnable: object = _JavaListenerN113587()
            
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    self.currentRunnable = self.runnable
                    return True
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.graphics.GPoint import GPoint
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    size: int = self.globals.LeftGDGameLayerList.size()
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>                    gameLayer: GDGameLayer = None
                    for index in range(0, size):
                        gameLayer = self.globals.LeftGDGameLayerList.get(index)
                        point: GPoint = motionGestureEvent.getCurrentPoint()
                        if self.rectangleCollisionUtil.isInside(gameLayer.getXP(), gameLayer.getYP() - 2, gameLayer.getX2(), gameLayer.getY2() + 2, point.getX(), point.getY()):
                            if lastMotionGestureInput is self.touchMotionGestureFactory.PRESSED:
                                return self.process()
                            elif lastMotionGestureInput is self.touchMotionGestureFactory.RELEASED:
                                self.processReleased()
                        else:
                            self.processReleased()
                    return False
                

                # throws Exception
                def processReleased(self) -&gt; bool:
                    from org.allbinary.thread.NullRunnable import NullRunnable
                    java_super_call(super(), "processReleasedStats")
                    if self.currentRunnable != NullRunnable.getInstance():
                        self.currentRunnable = NullRunnable.getInstance()
                        self.gameGlobals.nodeArray[self.gameGlobals.NODE_19676].processReleased()
                    else:
                        pass
                    return True
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19657), self, self.commonStrings.PROCESS, e)
                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            _java_listener_owner = self
            class _JavaListenerN113587(ABRunnable):
            
                    def __init__(self, *_java_args) -&gt; None:
                        super().__init__(*_java_args)
                        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                        self.logUtil: LogUtil = LogUtil.getInstance()
                        self.commonStrings: CommonStrings = CommonStrings.getInstance()
                        self.gdNodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
                        self.gdUtil: GDUtil = GDUtil.getInstance()
                        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    

                    def run(self) -&gt; None:
                        try:
                            self.gdNodeStatsFactory.push(0, 19657)
                            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19676].process()
                            self.gdNodeStatsFactory.push(1, 19657)
                        except Exception as e:
                            self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + "Runnable", self, self.commonStrings.RUN, e)
            NODE_19657: GDNode = _JavaListenerN113263(19657)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19657] is not None:
                raise RuntimeError("19657")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19657] = NODE_19657
            self.gdNodes.runnableList.add(self.gameGlobals.nodeArray[self.gameGlobals.NODE_19657])
            _java_listener_owner = self
            class _JavaListenerN116121(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19681: str = "Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    java_super_call(super(), "processStats")
                    size: int = self.globals.ShipGDGameLayerList.size()
                    ShipGDGameLayer: GDGameLayer = None
                    Ship: GDObject = None
                    for index in range(0, size):
                        ShipGDGameLayer = self.globals.ShipGDGameLayerList.get(index)
                        Ship = ShipGDGameLayer.gdObject
                        if ShipGDGameLayer.getXP() &gt; 50:
                            return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        if True:
                            raise RuntimeError()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19681), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19681: GDNode = _JavaListenerN116121(19681)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19681] is not None:
                raise RuntimeError("19681")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19681] = NODE_19681
            _java_listener_owner = self
            class _JavaListenerN117726(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.touchMotionGestureFactory: TouchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
                    self.rectangleCollisionUtil: RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19724: str = "Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,"
                    _java_listener_owner = self
                    class _JavaListenerN118050(ABRunnable):
                
                        def __init__(self, *_java_args) -&gt; None:
                            super().__init__(*_java_args)
                            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                            self.logUtil: LogUtil = LogUtil.getInstance()
                            self.commonStrings: CommonStrings = CommonStrings.getInstance()
                            self.gdNodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
                            self.gdUtil: GDUtil = GDUtil.getInstance()
                            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()


                        def run(self) -&gt; None:
                            try:
                                self.gdNodeStatsFactory.push(0, 19724)
                                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19743].process()
                                self.gdNodeStatsFactory.push(1, 19724)
                            except Exception as e:
                                self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + "Runnable", self, self.commonStrings.RUN, e)
                    self.runnable: object = _JavaListenerN118050()
            
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    self.currentRunnable = self.runnable
                    return True
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.graphics.GPoint import GPoint
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    size: int = self.globals.RightGDGameLayerList.size()
                    gameLayer: GDGameLayer = None
                    for index in range(0, size):
                        gameLayer = self.globals.RightGDGameLayerList.get(index)
                        point: GPoint = motionGestureEvent.getCurrentPoint()
                        if self.rectangleCollisionUtil.isInside(gameLayer.getXP(), gameLayer.getYP() - 2, gameLayer.getX2(), gameLayer.getY2() + 2, point.getX(), point.getY()):
                            if lastMotionGestureInput is self.touchMotionGestureFactory.PRESSED:
                                return self.process()
                            elif lastMotionGestureInput is self.touchMotionGestureFactory.RELEASED:
                                self.processReleased()
                        else:
                            self.processReleased()
                    return False
                

                # throws Exception
                def processReleased(self) -&gt; bool:
                    from org.allbinary.thread.NullRunnable import NullRunnable
                    java_super_call(super(), "processReleasedStats")
                    if self.currentRunnable != NullRunnable.getInstance():
                        self.currentRunnable = NullRunnable.getInstance()
                        self.gameGlobals.nodeArray[self.gameGlobals.NODE_19743].processReleased()
                    else:
                        pass
                    return True
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19724), self, self.commonStrings.PROCESS, e)
                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            _java_listener_owner = self
            class _JavaListenerN118050(ABRunnable):
            
                    def __init__(self, *_java_args) -&gt; None:
                        super().__init__(*_java_args)
                        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                        self.logUtil: LogUtil = LogUtil.getInstance()
                        self.commonStrings: CommonStrings = CommonStrings.getInstance()
                        self.gdNodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
                        self.gdUtil: GDUtil = GDUtil.getInstance()
                        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    

                    def run(self) -&gt; None:
                        try:
                            self.gdNodeStatsFactory.push(0, 19724)
                            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19743].process()
                            self.gdNodeStatsFactory.push(1, 19724)
                        except Exception as e:
                            self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + "Runnable", self, self.commonStrings.RUN, e)
            NODE_19724: GDNode = _JavaListenerN117726(19724)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19724] is not None:
                raise RuntimeError("19724")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19724] = NODE_19724
            self.gdNodes.runnableList.add(self.gameGlobals.nodeArray[self.gameGlobals.NODE_19724])
            _java_listener_owner = self
            class _JavaListenerN120584(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19748: str = "Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    java_super_call(super(), "processStats")
                    size: int = self.globals.ShipGDGameLayerList.size()
                    ShipGDGameLayer: GDGameLayer = None
                    Ship: GDObject = None
                    for index in range(0, size):
                        ShipGDGameLayer = self.globals.ShipGDGameLayerList.get(index)
                        Ship = ShipGDGameLayer.gdObject
                        if ShipGDGameLayer.getXP() &lt; self.gdUtil.SceneWindowWidth():
                            return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        if True:
                            raise RuntimeError()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19748), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19748: GDNode = _JavaListenerN120584(19748)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19748] is not None:
                raise RuntimeError("19748")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19748] = NODE_19748
            _java_listener_owner = self
            class _JavaListenerN122204(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.touchMotionGestureFactory: TouchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
                    self.rectangleCollisionUtil: RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19791: str = "Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,"
                    _java_listener_owner = self
                    class _JavaListenerN122528(ABRunnable):
                
                        def __init__(self, *_java_args) -&gt; None:
                            super().__init__(*_java_args)
                            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                            self.logUtil: LogUtil = LogUtil.getInstance()
                            self.commonStrings: CommonStrings = CommonStrings.getInstance()
                            self.gdNodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
                            self.gdUtil: GDUtil = GDUtil.getInstance()
                            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()


                        def run(self) -&gt; None:
                            try:
                                self.gdNodeStatsFactory.push(0, 19791)
                                self.gameGlobals.nodeArray[self.gameGlobals.NODE_19810].process()
                                self.gdNodeStatsFactory.push(1, 19791)
                            except Exception as e:
                                self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + "Runnable", self, self.commonStrings.RUN, e)
                    self.runnable: object = _JavaListenerN122528()
            
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    self.currentRunnable = self.runnable
                    return True
                

                # throws Exception
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.graphics.GPoint import GPoint
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    size: int = self.globals.FireGDGameLayerList.size()
                    gameLayer: GDGameLayer = None
                    for index in range(0, size):
                        gameLayer = self.globals.FireGDGameLayerList.get(index)
                        point: GPoint = motionGestureEvent.getCurrentPoint()
                        if self.rectangleCollisionUtil.isInside(gameLayer.getXP(), gameLayer.getYP() - 2, gameLayer.getX2(), gameLayer.getY2() + 2, point.getX(), point.getY()):
                            if lastMotionGestureInput is self.touchMotionGestureFactory.PRESSED:
                                return self.process()
                            elif lastMotionGestureInput is self.touchMotionGestureFactory.RELEASED:
                                self.processReleased()
                        else:
                            self.processReleased()
                    return False
                

                # throws Exception
                def processReleased(self) -&gt; bool:
                    from org.allbinary.thread.NullRunnable import NullRunnable
                    java_super_call(super(), "processReleasedStats")
                    if self.currentRunnable != NullRunnable.getInstance():
                        self.currentRunnable = NullRunnable.getInstance()
                        self.gameGlobals.nodeArray[self.gameGlobals.NODE_19810].processReleased()
                    else:
                        pass
                    return True
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19791), self, self.commonStrings.PROCESS, e)
                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            _java_listener_owner = self
            class _JavaListenerN122528(ABRunnable):
            
                    def __init__(self, *_java_args) -&gt; None:
                        super().__init__(*_java_args)
                        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                        self.logUtil: LogUtil = LogUtil.getInstance()
                        self.commonStrings: CommonStrings = CommonStrings.getInstance()
                        self.gdNodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
                        self.gdUtil: GDUtil = GDUtil.getInstance()
                        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    

                    def run(self) -&gt; None:
                        try:
                            self.gdNodeStatsFactory.push(0, 19791)
                            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19810].process()
                            self.gdNodeStatsFactory.push(1, 19791)
                        except Exception as e:
                            self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + "Runnable", self, self.commonStrings.RUN, e)
            NODE_19791: GDNode = _JavaListenerN122204(19791)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19791] is not None:
                raise RuntimeError("19791")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19791] = NODE_19791
            self.gdNodes.runnableList.add(self.gameGlobals.nodeArray[self.gameGlobals.NODE_19791])
            _java_listener_owner = self
            class _JavaListenerN125062(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.groupLayerManagerListener: GroupLayerManagerListener = GroupLayerManagerListener.getInstance()
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19815: str = "Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    result: bool = self.processC()
                    java_super_call(super(), "processStatsE")
                    return result
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19815), self, self.commonStrings.PROCESS, e)
                    return True
                

                # throws Exception
                def processC(self) -&gt; bool:
                    size: int = self.groupLayerManagerListener.getGroupSize(self.globals.BulletGroupInterface)
                    if size &lt; 1:
                        return True
                    else:
                        return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19815: GDNode = _JavaListenerN125062(19815)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19815] is not None:
                raise RuntimeError("19815")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19815] = NODE_19815
            _java_listener_owner = self
            class _JavaListenerN126552(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19911: str = "Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
                    from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
                    from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
                    from javax.microedition.lcdui.Canvas import Canvas
                    from org.allbinary.game.input.GDRGameInputProcessor import GDRGameInputProcessor
                    from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
                    from org.allbinary.game.input.InputFactory import InputFactory
                    from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
                    from org.allbinary.game.layout.GDNode import GDNode
                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                    from org.allbinary.game.layout.GDUtil import GDUtil
                    java_super_call(super(), "processStats")
                    self.logUtil.putF(self.CONDITION_AS_STRING_19911, self, self.commonStrings.PROCESS)
                    class _JavaListenerN126881(GDRGameInputProcessor):
            
                        def __init__(self, *_java_args) -&gt; None:
                            super().__init__(*_java_args)
                            self.gdUtil: GDUtil = GDUtil.getInstance()
                            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                            self.hasPressed: bool = False
                        

                        # throws Exception
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>                        def processEvent(self, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) -&gt; None:
                            from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
                            from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                            self.releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent)
                            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19925].process()
                        

                        # throws Exception
                        def processReleasedEvent(self, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) -&gt; None:
                            from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
                            from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19925].processReleased()
                            self.releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                    self.globals.inputProcessorArray.__setitem__(Canvas.LEFT, _JavaListenerN126881()
            )
                    size: int = InputFactory.getInstance().MAX
                    for index in range(0, size):
                        if index != Canvas.LEFT:
                            class _JavaListenerN127615(GameInputProcessor):
            
                                def __init__(self, *_java_args) -&gt; None:
                                    super().__init__(*_java_args)
                                    self.gdUtil: GDUtil = GDUtil.getInstance()
                                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                                    self.hasPressed: bool = False
                                

                                # throws Exception
                                def processEvent(self, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) -&gt; None:
                                    from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
                                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                                    pass
                                

                                # throws Exception
                                def processReleasedEvent(self, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) -&gt; None:
                                    from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
                                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                                    pass
                                

                                # throws Exception
                                def process(self, allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: int) -&gt; None:
                                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                                    pass
                                

                                # throws Exception
                                def processReleased(self, allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: int) -&gt; None:
                                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                                    pass
                            self.globals.unmappedInputProcessorArray.__setitem__(index, _JavaListenerN127615()
            )
                    self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19911, GDNode(19911))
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
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19911), self, self.commonStrings.PROCESS, e)
                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19911: GDNode = _JavaListenerN126552(19911)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19911] is not None:
                raise RuntimeError("19911")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19911] = NODE_19911
            _java_listener_owner = self
            class _JavaListenerN129236(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19930: str = "Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    java_super_call(super(), "processStats")
                    size: int = self.globals.ShipGDGameLayerList.size()
                    ShipGDGameLayer: GDGameLayer = None
                    Ship: GDObject = None
                    for index in range(0, size):
                        ShipGDGameLayer = self.globals.ShipGDGameLayerList.get(index)
                        Ship = ShipGDGameLayer.gdObject
                        if ShipGDGameLayer.getXP() &gt; 50:
                            return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        if True:
                            raise RuntimeError()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19930), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19930: GDNode = _JavaListenerN129236(19930)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19930] is not None:
                raise RuntimeError("19930")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19930] = NODE_19930
            _java_listener_owner = self
            class _JavaListenerN130841(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19973: str = "Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
                    from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
                    from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
                    from javax.microedition.lcdui.Canvas import Canvas
                    from org.allbinary.game.input.GDRGameInputProcessor import GDRGameInputProcessor
                    from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
                    from org.allbinary.game.input.InputFactory import InputFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                    from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
                    from org.allbinary.game.layout.GDNode import GDNode
                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                    from org.allbinary.game.layout.GDUtil import GDUtil
                    java_super_call(super(), "processStats")
                    self.logUtil.putF(self.CONDITION_AS_STRING_19973, self, self.commonStrings.PROCESS)
                    class _JavaListenerN131170(GDRGameInputProcessor):
            
                        def __init__(self, *_java_args) -&gt; None:
                            super().__init__(*_java_args)
                            self.gdUtil: GDUtil = GDUtil.getInstance()
                            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                            self.hasPressed: bool = False
                        

                        # throws Exception
                        def processEvent(self, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) -&gt; None:
                            from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
                            from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                            self.releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent)
                            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19987].process()
                        

                        # throws Exception
                        def processReleasedEvent(self, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) -&gt; None:
                            from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
                            from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19987].processReleased()
                            self.releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                    self.globals.inputProcessorArray.__setitem__(Canvas.RIGHT, _JavaListenerN131170()
            )
                    size: int = InputFactory.getInstance().MAX
                    for index in range(0, size):
                        if index != Canvas.RIGHT:
                            class _JavaListenerN131904(GameInputProcessor):
            
                                def __init__(self, *_java_args) -&gt; None:
                                    super().__init__(*_java_args)
                                    self.gdUtil: GDUtil = GDUtil.getInstance()
                                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                                    self.hasPressed: bool = False
                                

                                # throws Exception
                                def processEvent(self, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) -&gt; None:
                                    from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
                                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                                    pass
                                

                                # throws Exception
                                def processReleasedEvent(self, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) -&gt; None:
                                    from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
                                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                                    pass
                                

                                # throws Exception
                                def process(self, allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: int) -&gt; None:
                                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                                    pass
                                

                                # throws Exception
                                def processReleased(self, allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: int) -&gt; None:
                                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                                    pass
                            self.globals.unmappedInputProcessorArray.__setitem__(index, _JavaListenerN131904()
            )
                    self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_19973, GDNode(19973))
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
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19973), self, self.commonStrings.PROCESS, e)
                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19973: GDNode = _JavaListenerN130841(19973)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19973] is not None:
                raise RuntimeError("19973")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19973] = NODE_19973
            _java_listener_owner = self
            class _JavaListenerN133525(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_19992: str = "Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    java_super_call(super(), "processStats")
                    size: int = self.globals.ShipGDGameLayerList.size()
                    ShipGDGameLayer: GDGameLayer = None
                    Ship: GDObject = None
                    for index in range(0, size):
                        ShipGDGameLayer = self.globals.ShipGDGameLayerList.get(index)
                        Ship = ShipGDGameLayer.gdObject
                        if ShipGDGameLayer.getXP() &lt; self.gdUtil.SceneWindowWidth() - 50:
                            return True
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        if True:
                            raise RuntimeError()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_19992), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_19992: GDNode = _JavaListenerN133525(19992)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_19992] is not None:
                raise RuntimeError("19992")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19992] = NODE_19992
            _java_listener_owner = self
            class _JavaListenerN135154(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_20035: str = "Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
                    from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
                    from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
                    from javax.microedition.lcdui.Canvas import Canvas
                    from org.allbinary.game.input.GDRGameInputProcessor import GDRGameInputProcessor
                    from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
                    from org.allbinary.game.input.InputFactory import InputFactory
                    from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
                    from org.allbinary.game.layout.GDNode import GDNode
                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                    from org.allbinary.game.layout.GDUtil import GDUtil
                    java_super_call(super(), "processStats")
                    self.logUtil.putF(self.CONDITION_AS_STRING_20035, self, self.commonStrings.PROCESS)
                    class _JavaListenerN135483(GDRGameInputProcessor):
            
                        def __init__(self, *_java_args) -&gt; None:
                            super().__init__(*_java_args)
                            self.gdUtil: GDUtil = GDUtil.getInstance()
                            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                            self.hasPressed: bool = False
                        

                        # throws Exception
                        def processEvent(self, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) -&gt; None:
                            from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
                            from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                            self.releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent)
                            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20049].process()
                        

                        # throws Exception
                        def processReleasedEvent(self, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) -&gt; None:
                            from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
                            from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20049].processReleased()
                            self.releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                    self.globals.inputProcessorArray.__setitem__(Canvas.KEY_NUM0, _JavaListenerN135483()
            )
                    size: int = InputFactory.getInstance().MAX
                    for index in range(0, size):
                        if index != Canvas.KEY_NUM0:
                            class _JavaListenerN136217(GameInputProcessor):
            
                                def __init__(self, *_java_args) -&gt; None:
                                    super().__init__(*_java_args)
                                    self.gdUtil: GDUtil = GDUtil.getInstance()
                                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                                    self.hasPressed: bool = False
                                

                                # throws Exception
                                def processEvent(self, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) -&gt; None:
                                    from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
                                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                                    pass
                                

                                # throws Exception
                                def processReleasedEvent(self, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) -&gt; None:
                                    from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
                                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                                    pass
                                

                                # throws Exception
                                def process(self, allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: int) -&gt; None:
                                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                                    pass
                                

                                # throws Exception
                                def processReleased(self, allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: int) -&gt; None:
                                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                                    pass
                            self.globals.unmappedInputProcessorArray.__setitem__(index, _JavaListenerN136217()
            )
                    self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_20035, GDNode(20035))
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
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_20035), self, self.commonStrings.PROCESS, e)
                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_20035: GDNode = _JavaListenerN135154(20035)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20035] is not None:
                raise RuntimeError("20035")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20035] = NODE_20035
            _java_listener_owner = self
            class _JavaListenerN137838(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.groupLayerManagerListener: GroupLayerManagerListener = GroupLayerManagerListener.getInstance()
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_20054: str = "Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    result: bool = self.processC()
                    java_super_call(super(), "processStatsE")
                    return result
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_20054), self, self.commonStrings.PROCESS, e)
                    return True
                

                # throws Exception
                def processC(self) -&gt; bool:
                    size: int = self.groupLayerManagerListener.getGroupSize(self.globals.BulletGroupInterface)
                    if size &lt; 1:
                        return True
                    else:
                        return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_20054: GDNode = _JavaListenerN137838(20054)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20054] is not None:
                raise RuntimeError("20054")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20054] = NODE_20054
            _java_listener_owner = self
            class _JavaListenerN139328(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_20149: str = "Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    gdGameLayerList2: BasicArrayList = self.globals.BulletGDGameLayerList
                    EnemySize3: int = self.globals.EnemyGDGameLayerListOfList.size()
                    for EnemyIndex3 in range(0, EnemySize3):
                        gdGameLayerList: BasicArrayList = (self.globals.EnemyGDGameLayerListOfList.get(EnemyIndex3))
                        index2: int = 0
                        while index2 &lt; gdGameLayerList2.size():
                            initialSize2: int = gdGameLayerList2.size()
                            gameLayer2: GDGameLayer = gdGameLayerList2.get(index2)
                            index: int = 0
                            while index &lt; gdGameLayerList.size():
                                initialSize: int = gdGameLayerList.size()
                                gameLayer: GDGameLayer = gdGameLayerList.get(index)
                                if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                                    if java_predicate(gameLayer2, "isDestroyed"):
                                        self.logUtil.putF(java_str(self.CONDITION_AS_STRING_20149) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                        return result
                                    self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                                    self.gameGlobals.tempGameLayerArray[1] = gameLayer
                                    self.gameGlobals.tempGameLayerArray[9] = gameLayer2
                                    self.gameGlobals.tempGameLayerArray[25] = gameLayer
                                    result = True
                                if initialSize &gt; gdGameLayerList.size():
                                    index = index - 1 if index != -2147483648 else 2147483647
                                index = index + 1 if index != 2147483647 else -2147483648
                            if initialSize2 &gt; gdGameLayerList2.size():
                                index2 = index2 - 1 if index2 != -2147483648 else 2147483647
                            index2 = index2 + 1 if index2 != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

                # throws Exception
                def processIndex(self, index3: int) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    gdGameLayerList2: BasicArrayList = self.globals.BulletGDGameLayerList
                    EnemySize3: int = self.globals.EnemyGDGameLayerListOfList.size()
                    for EnemyIndex3 in range(0, EnemySize3):
                        gdGameLayerList: BasicArrayList = (self.globals.EnemyGDGameLayerListOfList.get(EnemyIndex3))
                        gameLayer2: GDGameLayer = gdGameLayerList2.get(index3)
                        index: int = 0
                        while index &lt; gdGameLayerList.size():
                            initialSize: int = gdGameLayerList.size()
                            gameLayer: GDGameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                                if java_predicate(gameLayer2, "isDestroyed"):
                                    self.logUtil.putF(java_str(self.CONDITION_AS_STRING_20149) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                    return result
                                self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[1] = gameLayer
                                self.gameGlobals.tempGameLayerArray[9] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[25] = gameLayer
                                result = True
                            if initialSize &gt; gdGameLayerList.size():
                                index = index - 1 if index != -2147483648 else 2147483647
                            index = index + 1 if index != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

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
                    result: bool = False
                    try:
                        BulletGDGameLayerList: BasicArrayList = self.globals.BulletGDGameLayerList
                        if BulletGDGameLayerList.size() == 0:
                            return False
                        BulletGDGameLayer: GDGameLayer = BulletGDGameLayerList.get(0)
                        Bullet: Bullet = BulletGDGameLayer.gdObject
                        sizeG25: int = self.globals.EnemyGDGameLayerListOfList.size()
                        for indexG25 in range(0, sizeG25):
                            EnemyGDGameLayerList25: BasicArrayList = self.globals.EnemyGDGameLayerListOfList.get(indexG25)
                            if EnemyGDGameLayerList25.size() == 0:
                                return False
                            EnemyGDGameLayer25: GDGameLayer = EnemyGDGameLayerList25.get(0)
                            Enemy25: Enemy = EnemyGDGameLayer25.gdObject
                            if EnemyGDGameLayer25.getCollidableInferface().isCollision(EnemyGDGameLayer25, BulletGDGameLayer):
                                if java_predicate(EnemyGDGameLayer25, "isDestroyed"):
                                    self.logUtil.putF(java_str(self.CONDITION_AS_STRING_20149) + " GD Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                    return result
                                gameLayerArray[9] = BulletGDGameLayer
                                gameLayerArray[25] = EnemyGDGameLayer25
                                result = True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_20149), self, self.commonStrings.PROCESS, e)
                    return result
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_20149: GDNode = _JavaListenerN139328(20149)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20149] is not None:
                raise RuntimeError("20149")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20149] = NODE_20149
            _java_listener_owner = self
            class _JavaListenerN143793(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_20263: str = "Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    gdGameLayerList2: BasicArrayList = self.globals.BulletGDGameLayerList
                    gdGameLayerList: BasicArrayList = self.globals.BombGDGameLayerList
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>                    index2: int = 0
                    while index2 &lt; gdGameLayerList2.size():
                        initialSize2: int = gdGameLayerList2.size()
                        gameLayer2: GDGameLayer = gdGameLayerList2.get(index2)
                        index: int = 0
                        while index &lt; gdGameLayerList.size():
                            initialSize: int = gdGameLayerList.size()
                            gameLayer: GDGameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                                if java_predicate(gameLayer2, "isDestroyed"):
                                    self.logUtil.putF(java_str(self.CONDITION_AS_STRING_20263) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                    return result
                                self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[1] = gameLayer
                                self.gameGlobals.tempGameLayerArray[9] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[41] = gameLayer
                                result = True
                            if initialSize &gt; gdGameLayerList.size():
                                index = index - 1 if index != -2147483648 else 2147483647
                            index = index + 1 if index != 2147483647 else -2147483648
                        if initialSize2 &gt; gdGameLayerList2.size():
                            index2 = index2 - 1 if index2 != -2147483648 else 2147483647
                        index2 = index2 + 1 if index2 != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

                # throws Exception
                def processIndex(self, index3: int) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    gdGameLayerList2: BasicArrayList = self.globals.BulletGDGameLayerList
                    gdGameLayerList: BasicArrayList = self.globals.BombGDGameLayerList
                    gameLayer2: GDGameLayer = gdGameLayerList2.get(index3)
                    index: int = 0
                    while index &lt; gdGameLayerList.size():
                        initialSize: int = gdGameLayerList.size()
                        gameLayer: GDGameLayer = gdGameLayerList.get(index)
                        if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                            if java_predicate(gameLayer2, "isDestroyed"):
                                self.logUtil.putF(java_str(self.CONDITION_AS_STRING_20263) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                return result
                            self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[1] = gameLayer
                            self.gameGlobals.tempGameLayerArray[9] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[41] = gameLayer
                            result = True
                        if initialSize &gt; gdGameLayerList.size():
                            index = index - 1 if index != -2147483648 else 2147483647
                        index = index + 1 if index != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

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
                    result: bool = False
                    try:
                        BulletGDGameLayerList: BasicArrayList = self.globals.BulletGDGameLayerList
                        if BulletGDGameLayerList.size() == 0:
                            return False
                        BulletGDGameLayer: GDGameLayer = BulletGDGameLayerList.get(0)
                        Bullet: Bullet = BulletGDGameLayer.gdObject
                        BombGDGameLayerList: BasicArrayList = self.globals.BombGDGameLayerList
                        if BombGDGameLayerList.size() == 0:
                            return False
                        BombGDGameLayer25: GDGameLayer = BombGDGameLayerList.get(0)
                        Bomb25: Bomb = BombGDGameLayer25.gdObject
                        if BombGDGameLayer25.getCollidableInferface().isCollision(BombGDGameLayer25, BulletGDGameLayer):
                            if java_predicate(BombGDGameLayer25, "isDestroyed"):
                                self.logUtil.putF(java_str(self.CONDITION_AS_STRING_20263) + " GD Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                return result
                            gameLayerArray[9] = BulletGDGameLayer
                            gameLayerArray[41] = BombGDGameLayer25
                            result = True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_20263), self, self.commonStrings.PROCESS, e)
                    return result
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_20263: GDNode = _JavaListenerN143793(20263)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20263] is not None:
                raise RuntimeError("20263")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20263] = NODE_20263
            _java_listener_owner = self
            class _JavaListenerN147756(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_20359: str = "Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    gdGameLayerList2: BasicArrayList = self.globals.BulletGDGameLayerList
                    gdGameLayerList: BasicArrayList = self.globals.BaseGDGameLayerList
                    index2: int = 0
                    while index2 &lt; gdGameLayerList2.size():
                        initialSize2: int = gdGameLayerList2.size()
                        gameLayer2: GDGameLayer = gdGameLayerList2.get(index2)
                        index: int = 0
                        while index &lt; gdGameLayerList.size():
                            initialSize: int = gdGameLayerList.size()
                            gameLayer: GDGameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                                if java_predicate(gameLayer2, "isDestroyed"):
                                    self.logUtil.putF(java_str(self.CONDITION_AS_STRING_20359) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                    return result
                                self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[1] = gameLayer
                                self.gameGlobals.tempGameLayerArray[9] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[44] = gameLayer
                                result = True
                            if initialSize &gt; gdGameLayerList.size():
                                index = index - 1 if index != -2147483648 else 2147483647
                            index = index + 1 if index != 2147483647 else -2147483648
                        if initialSize2 &gt; gdGameLayerList2.size():
                            index2 = index2 - 1 if index2 != -2147483648 else 2147483647
                        index2 = index2 + 1 if index2 != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

                # throws Exception
                def processIndex(self, index3: int) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    gdGameLayerList2: BasicArrayList = self.globals.BulletGDGameLayerList
                    gdGameLayerList: BasicArrayList = self.globals.BaseGDGameLayerList
                    gameLayer2: GDGameLayer = gdGameLayerList2.get(index3)
                    index: int = 0
                    while index &lt; gdGameLayerList.size():
                        initialSize: int = gdGameLayerList.size()
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>                        gameLayer: GDGameLayer = gdGameLayerList.get(index)
                        if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                            if java_predicate(gameLayer2, "isDestroyed"):
                                self.logUtil.putF(java_str(self.CONDITION_AS_STRING_20359) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                return result
                            self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[1] = gameLayer
                            self.gameGlobals.tempGameLayerArray[9] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[44] = gameLayer
                            result = True
                        if initialSize &gt; gdGameLayerList.size():
                            index = index - 1 if index != -2147483648 else 2147483647
                        index = index + 1 if index != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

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
                    result: bool = False
                    try:
                        BulletGDGameLayerList: BasicArrayList = self.globals.BulletGDGameLayerList
                        if BulletGDGameLayerList.size() == 0:
                            return False
                        BulletGDGameLayer: GDGameLayer = BulletGDGameLayerList.get(0)
                        Bullet: Bullet = BulletGDGameLayer.gdObject
                        BaseGDGameLayerList: BasicArrayList = self.globals.BaseGDGameLayerList
                        if BaseGDGameLayerList.size() == 0:
                            return False
                        BaseGDGameLayer25: GDGameLayer = BaseGDGameLayerList.get(0)
                        Base25: Base = BaseGDGameLayer25.gdObject
                        if BaseGDGameLayer25.getCollidableInferface().isCollision(BaseGDGameLayer25, BulletGDGameLayer):
                            if java_predicate(BaseGDGameLayer25, "isDestroyed"):
                                self.logUtil.putF(java_str(self.CONDITION_AS_STRING_20359) + " GD Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                return result
                            gameLayerArray[9] = BulletGDGameLayer
                            gameLayerArray[44] = BaseGDGameLayer25
                            result = True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_20359), self, self.commonStrings.PROCESS, e)
                    return result
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_20359: GDNode = _JavaListenerN147756(20359)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20359] is not None:
                raise RuntimeError("20359")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20359] = NODE_20359
            _java_listener_owner = self
            class _JavaListenerN151719(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_20460: str = "Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),"
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        BulletGDGameLayer: GDGameLayer = gameLayerArray[9]
                        Bullet: Bullet = BulletGDGameLayer.gdObject
                        if BulletGDGameLayer.getYP() &lt; -Bullet.Height(None):
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_20460), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_20460: GDNode = _JavaListenerN151719(20460)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20460] is not None:
                raise RuntimeError("20460")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20460] = NODE_20460
            _java_listener_owner = self
            class _JavaListenerN153166(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_20548: str = "Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),"
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    java_super_call(super(), "processStatsE")
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        BombGDGameLayer: GDGameLayer = gameLayerArray[16]
                        Bomb: Bomb = BombGDGameLayer.gdObject
                        if BombGDGameLayer.getYP() &gt; self.gdUtil.SceneWindowHeight():
                            return True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_20548), self, self.commonStrings.PROCESS, e)
                    return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_20548: GDNode = _JavaListenerN153166(20548)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20548] is not None:
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>                raise RuntimeError("20548")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20548] = NODE_20548
            _java_listener_owner = self
            class _JavaListenerN154605(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_20608: str = "Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    gdGameLayerList2: BasicArrayList = self.globals.BombGDGameLayerList
                    gdGameLayerList: BasicArrayList = self.globals.BaseGDGameLayerList
                    index2: int = 0
                    while index2 &lt; gdGameLayerList2.size():
                        initialSize2: int = gdGameLayerList2.size()
                        gameLayer2: GDGameLayer = gdGameLayerList2.get(index2)
                        index: int = 0
                        while index &lt; gdGameLayerList.size():
                            initialSize: int = gdGameLayerList.size()
                            gameLayer: GDGameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                                if java_predicate(gameLayer2, "isDestroyed"):
                                    self.logUtil.putF(java_str(self.CONDITION_AS_STRING_20608) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                    return result
                                self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[1] = gameLayer
                                self.gameGlobals.tempGameLayerArray[16] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[44] = gameLayer
                                result = True
                            if initialSize &gt; gdGameLayerList.size():
                                index = index - 1 if index != -2147483648 else 2147483647
                            index = index + 1 if index != 2147483647 else -2147483648
                        if initialSize2 &gt; gdGameLayerList2.size():
                            index2 = index2 - 1 if index2 != -2147483648 else 2147483647
                        index2 = index2 + 1 if index2 != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

                # throws Exception
                def processIndex(self, index3: int) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    gdGameLayerList2: BasicArrayList = self.globals.BombGDGameLayerList
                    gdGameLayerList: BasicArrayList = self.globals.BaseGDGameLayerList
                    gameLayer2: GDGameLayer = gdGameLayerList2.get(index3)
                    index: int = 0
                    while index &lt; gdGameLayerList.size():
                        initialSize: int = gdGameLayerList.size()
                        gameLayer: GDGameLayer = gdGameLayerList.get(index)
                        if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                            if java_predicate(gameLayer2, "isDestroyed"):
                                self.logUtil.putF(java_str(self.CONDITION_AS_STRING_20608) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                return result
                            self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[1] = gameLayer
                            self.gameGlobals.tempGameLayerArray[16] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[44] = gameLayer
                            result = True
                        if initialSize &gt; gdGameLayerList.size():
                            index = index - 1 if index != -2147483648 else 2147483647
                        index = index + 1 if index != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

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
                    result: bool = False
                    try:
                        BombGDGameLayerList: BasicArrayList = self.globals.BombGDGameLayerList
                        if BombGDGameLayerList.size() == 0:
                            return False
                        BombGDGameLayer: GDGameLayer = BombGDGameLayerList.get(0)
                        Bomb: Bomb = BombGDGameLayer.gdObject
                        BaseGDGameLayerList: BasicArrayList = self.globals.BaseGDGameLayerList
                        if BaseGDGameLayerList.size() == 0:
                            return False
                        BaseGDGameLayer25: GDGameLayer = BaseGDGameLayerList.get(0)
                        Base25: Base = BaseGDGameLayer25.gdObject
                        if BaseGDGameLayer25.getCollidableInferface().isCollision(BaseGDGameLayer25, BombGDGameLayer):
                            if java_predicate(BaseGDGameLayer25, "isDestroyed"):
                                self.logUtil.putF(java_str(self.CONDITION_AS_STRING_20608) + " GD Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                return result
                            gameLayerArray[16] = BombGDGameLayer
                            gameLayerArray[44] = BaseGDGameLayer25
                            result = True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_20608), self, self.commonStrings.PROCESS, e)
                    return result
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_20608: GDNode = _JavaListenerN154605(20608)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20608] is not None:
                raise RuntimeError("20608")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20608] = NODE_20608
            _java_listener_owner = self
            class _JavaListenerN158568(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gameTickTimeDelayHelper: GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.resources: GD0SpecialAnimationGDResources = GD0SpecialAnimationGDResources.getInstance()
                    self.EVENT_AS_STRING_20722: str = "Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable="
                    self.CONDITION_AS_STRING_20727: str = "Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    self.globals.UFOTimerTimeDelayHelper.delay = (1000 * 15)
                    if self.globals.UFOTimerTimeDelayHelper.isTime(self.gameTickTimeDelayHelper.startTime):
                        return True
                    else:
                        return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_20727), self, self.commonStrings.PROCESS, e)
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_20727: GDNode = _JavaListenerN158568(20727)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20727] is not None:
                raise RuntimeError("20727")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20727] = NODE_20727
            _java_listener_owner = self
            class _JavaListenerN160044(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.groupLayerManagerListener: GroupLayerManagerListener = GroupLayerManagerListener.getInstance()
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_20749: str = "Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    result: bool = self.processC()
                    java_super_call(super(), "processStatsE")
                    return result
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_20749), self, self.commonStrings.PROCESS, e)
                    return True
                

                # throws Exception
                def processC(self) -&gt; bool:
                    size: int = self.groupLayerManagerListener.getGroupSize(self.globals.UFOGroupInterface)
                    if size &lt; 1:
                        return True
                    else:
                        return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_20749: GDNode = _JavaListenerN160044(20749)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20749] is not None:
                raise RuntimeError("20749")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20749] = NODE_20749
            _java_listener_owner = self
            class _JavaListenerN161534(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.CONDITION_AS_STRING_20833: str = "Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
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
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_20833), self, self.commonStrings.PROCESS, e)
                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_20833: GDNode = _JavaListenerN161534(20833)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20833] is not None:
                raise RuntimeError("20833")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20833] = NODE_20833
            _java_listener_owner = self
            class _JavaListenerN162578(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_20882: str = "Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    gdGameLayerList2: BasicArrayList = self.globals.UFOGDGameLayerList
                    gdGameLayerList: BasicArrayList = self.globals.BulletGDGameLayerList
                    index2: int = 0
                    while index2 &lt; gdGameLayerList2.size():
                        initialSize2: int = gdGameLayerList2.size()
                        gameLayer2: GDGameLayer = gdGameLayerList2.get(index2)
                        index: int = 0
                        while index &lt; gdGameLayerList.size():
                            initialSize: int = gdGameLayerList.size()
                            gameLayer: GDGameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                                if java_predicate(gameLayer2, "isDestroyed"):
                                    self.logUtil.putF(java_str(self.CONDITION_AS_STRING_20882) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                    return result
                                self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[1] = gameLayer
                                self.gameGlobals.tempGameLayerArray[15] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[34] = gameLayer
                                result = True
                            if initialSize &gt; gdGameLayerList.size():
                                index = index - 1 if index != -2147483648 else 2147483647
                            index = index + 1 if index != 2147483647 else -2147483648
                        if initialSize2 &gt; gdGameLayerList2.size():
                            index2 = index2 - 1 if index2 != -2147483648 else 2147483647
                        index2 = index2 + 1 if index2 != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

                # throws Exception
                def processIndex(self, index3: int) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    gdGameLayerList2: BasicArrayList = self.globals.UFOGDGameLayerList
                    gdGameLayerList: BasicArrayList = self.globals.BulletGDGameLayerList
                    gameLayer2: GDGameLayer = gdGameLayerList2.get(index3)
                    index: int = 0
                    while index &lt; gdGameLayerList.size():
                        initialSize: int = gdGameLayerList.size()
                        gameLayer: GDGameLayer = gdGameLayerList.get(index)
                        if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                            if java_predicate(gameLayer2, "isDestroyed"):
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>                                self.logUtil.putF(java_str(self.CONDITION_AS_STRING_20882) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                return result
                            self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[1] = gameLayer
                            self.gameGlobals.tempGameLayerArray[15] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[34] = gameLayer
                            result = True
                        if initialSize &gt; gdGameLayerList.size():
                            index = index - 1 if index != -2147483648 else 2147483647
                        index = index + 1 if index != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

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
                    result: bool = False
                    try:
                        BulletGDGameLayerList: BasicArrayList = self.globals.BulletGDGameLayerList
                        if BulletGDGameLayerList.size() == 0:
                            return False
                        BulletGDGameLayer25: GDGameLayer = BulletGDGameLayerList.get(0)
                        Bullet25: Bullet = BulletGDGameLayer25.gdObject
                        UFOGDGameLayerList: BasicArrayList = self.globals.UFOGDGameLayerList
                        if UFOGDGameLayerList.size() == 0:
                            return False
                        UFOGDGameLayer: GDGameLayer = UFOGDGameLayerList.get(0)
                        UFO: UFO = UFOGDGameLayer.gdObject
                        if BulletGDGameLayer25.getCollidableInferface().isCollision(BulletGDGameLayer25, UFOGDGameLayer):
                            if java_predicate(BulletGDGameLayer25, "isDestroyed"):
                                self.logUtil.putF(java_str(self.CONDITION_AS_STRING_20882) + " GD Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                return result
                            gameLayerArray[15] = UFOGDGameLayer
                            gameLayerArray[34] = BulletGDGameLayer25
                            result = True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_20882), self, self.commonStrings.PROCESS, e)
                    return result
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_20882: GDNode = _JavaListenerN162578(20882)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_20882] is not None:
                raise RuntimeError("20882")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20882] = NODE_20882
            _java_listener_owner = self
            class _JavaListenerN166541(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.groupLayerManagerListener: GroupLayerManagerListener = GroupLayerManagerListener.getInstance()
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_21019: str = "Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    result: bool = self.processC()
                    java_super_call(super(), "processStatsE")
                    return result
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_21019), self, self.commonStrings.PROCESS, e)
                    return True
                

                # throws Exception
                def processC(self) -&gt; bool:
                    size: int = self.groupLayerManagerListener.getGroupSize(self.globals.EnemyGroupInterface)
                    if size == 0:
                        return True
                    else:
                        return False
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_21019: GDNode = _JavaListenerN166541(21019)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21019] is not None:
                raise RuntimeError("21019")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21019] = NODE_21019
            _java_listener_owner = self
            class _JavaListenerN168031(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_21177: str = "Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters="
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    result: bool = False
                    if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21179].process():
                        result = True
                    if result:
                        self.processSub()
                        return result
                    if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21198].process():
                        result = True
                    if result:
                        self.processSub()
                        return result
                    return result
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21179].processMotion(motionGestureEvent, lastMotionGestureInput):
                        self.processMotionSub(motionGestureEvent, lastMotionGestureInput)
                        return True
                    if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21198].processMotion(motionGestureEvent, lastMotionGestureInput):
                        self.processMotionSub(motionGestureEvent, lastMotionGestureInput)
                        return True
                    return False
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21179].processGD(gameLayerArray):
                        self.processArraySub(gameLayerArray)
                        return True
                    if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21198].processGD(gameLayerArray):
                        self.processArraySub(gameLayerArray)
                        return True
                    return False
                

                # throws Exception
                def processSub(self) -&gt; None:
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_21224].process()
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>                

                # throws Exception
                def processMotionSub(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; None:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_21224].processMotion(motionGestureEvent, lastMotionGestureInput)
                

                # throws Exception
                def processArraySub(self, gameLayerArray: list[GDGameLayer]) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_21224].processGD(gameLayerArray)
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_21177: GDNode = _JavaListenerN168031(21177)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21177] is not None:
                raise RuntimeError("21177")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21177] = NODE_21177
            _java_listener_owner = self
            class _JavaListenerN170257(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_21179: str = "Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    gdGameLayerList2: BasicArrayList = self.globals.ShipGDGameLayerList
                    EnemySize3: int = self.globals.EnemyGDGameLayerListOfList.size()
                    for EnemyIndex3 in range(0, EnemySize3):
                        gdGameLayerList: BasicArrayList = (self.globals.EnemyGDGameLayerListOfList.get(EnemyIndex3))
                        index2: int = 0
                        while index2 &lt; gdGameLayerList2.size():
                            initialSize2: int = gdGameLayerList2.size()
                            gameLayer2: GDGameLayer = gdGameLayerList2.get(index2)
                            index: int = 0
                            while index &lt; gdGameLayerList.size():
                                initialSize: int = gdGameLayerList.size()
                                gameLayer: GDGameLayer = gdGameLayerList.get(index)
                                if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                                    if java_predicate(gameLayer2, "isDestroyed"):
                                        self.logUtil.putF(java_str(self.CONDITION_AS_STRING_21179) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                        return result
                                    self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                                    self.gameGlobals.tempGameLayerArray[1] = gameLayer
                                    self.gameGlobals.tempGameLayerArray[7] = gameLayer2
                                    self.gameGlobals.tempGameLayerArray[25] = gameLayer
                                    result = True
                                if initialSize &gt; gdGameLayerList.size():
                                    index = index - 1 if index != -2147483648 else 2147483647
                                index = index + 1 if index != 2147483647 else -2147483648
                            if initialSize2 &gt; gdGameLayerList2.size():
                                index2 = index2 - 1 if index2 != -2147483648 else 2147483647
                            index2 = index2 + 1 if index2 != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

                # throws Exception
                def processIndex(self, index3: int) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    gdGameLayerList2: BasicArrayList = self.globals.ShipGDGameLayerList
                    EnemySize3: int = self.globals.EnemyGDGameLayerListOfList.size()
                    for EnemyIndex3 in range(0, EnemySize3):
                        gdGameLayerList: BasicArrayList = (self.globals.EnemyGDGameLayerListOfList.get(EnemyIndex3))
                        gameLayer2: GDGameLayer = gdGameLayerList2.get(index3)
                        index: int = 0
                        while index &lt; gdGameLayerList.size():
                            initialSize: int = gdGameLayerList.size()
                            gameLayer: GDGameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                                if java_predicate(gameLayer2, "isDestroyed"):
                                    self.logUtil.putF(java_str(self.CONDITION_AS_STRING_21179) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                    return result
                                self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[1] = gameLayer
                                self.gameGlobals.tempGameLayerArray[7] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[25] = gameLayer
                                result = True
                            if initialSize &gt; gdGameLayerList.size():
                                index = index - 1 if index != -2147483648 else 2147483647
                            index = index + 1 if index != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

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
                    result: bool = False
                    try:
                        ShipGDGameLayerList: BasicArrayList = self.globals.ShipGDGameLayerList
                        if ShipGDGameLayerList.size() == 0:
                            return False
                        ShipGDGameLayer: GDGameLayer = ShipGDGameLayerList.get(0)
                        Ship: Ship = ShipGDGameLayer.gdObject
                        sizeG25: int = self.globals.EnemyGDGameLayerListOfList.size()
                        for indexG25 in range(0, sizeG25):
                            EnemyGDGameLayerList25: BasicArrayList = self.globals.EnemyGDGameLayerListOfList.get(indexG25)
                            if EnemyGDGameLayerList25.size() == 0:
                                return False
                            EnemyGDGameLayer25: GDGameLayer = EnemyGDGameLayerList25.get(0)
                            Enemy25: Enemy = EnemyGDGameLayer25.gdObject
                            if EnemyGDGameLayer25.getCollidableInferface().isCollision(EnemyGDGameLayer25, ShipGDGameLayer):
                                if java_predicate(EnemyGDGameLayer25, "isDestroyed"):
                                    self.logUtil.putF(java_str(self.CONDITION_AS_STRING_21179) + " GD Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                    return result
                                gameLayerArray[7] = ShipGDGameLayer
                                gameLayerArray[25] = EnemyGDGameLayer25
                                result = True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_21179), self, self.commonStrings.PROCESS, e)
                    return result
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_21179: GDNode = _JavaListenerN170257(21179)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21179] is not None:
                raise RuntimeError("21179")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21179] = NODE_21179
            _java_listener_owner = self
            class _JavaListenerN174722(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_21198: str = "Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    gdGameLayerList2: BasicArrayList = self.globals.ShipGDGameLayerList
                    gdGameLayerList: BasicArrayList = self.globals.BombGDGameLayerList
                    index2: int = 0
                    while index2 &lt; gdGameLayerList2.size():
                        initialSize2: int = gdGameLayerList2.size()
                        gameLayer2: GDGameLayer = gdGameLayerList2.get(index2)
                        index: int = 0
                        while index &lt; gdGameLayerList.size():
                            initialSize: int = gdGameLayerList.size()
                            gameLayer: GDGameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                                if java_predicate(gameLayer2, "isDestroyed"):
                                    self.logUtil.putF(java_str(self.CONDITION_AS_STRING_21198) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                    return result
                                self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[1] = gameLayer
                                self.gameGlobals.tempGameLayerArray[7] = gameLayer2
                                self.gameGlobals.tempGameLayerArray[41] = gameLayer
                                result = True
                            if initialSize &gt; gdGameLayerList.size():
                                index = index - 1 if index != -2147483648 else 2147483647
                            index = index + 1 if index != 2147483647 else -2147483648
                        if initialSize2 &gt; gdGameLayerList2.size():
                            index2 = index2 - 1 if index2 != -2147483648 else 2147483647
                        index2 = index2 + 1 if index2 != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

                # throws Exception
                def processIndex(self, index3: int) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.util.BasicArrayList import BasicArrayList
                    java_super_call(super(), "processStats")
                    result: bool = False
                    gdGameLayerList2: BasicArrayList = self.globals.ShipGDGameLayerList
                    gdGameLayerList: BasicArrayList = self.globals.BombGDGameLayerList
                    gameLayer2: GDGameLayer = gdGameLayerList2.get(index3)
                    index: int = 0
                    while index &lt; gdGameLayerList.size():
                        initialSize: int = gdGameLayerList.size()
                        gameLayer: GDGameLayer = gdGameLayerList.get(index)
                        if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer):
                            if java_predicate(gameLayer2, "isDestroyed"):
                                self.logUtil.putF(java_str(self.CONDITION_AS_STRING_21198) + " Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                return result
                            self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[1] = gameLayer
                            self.gameGlobals.tempGameLayerArray[7] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[41] = gameLayer
                            result = True
                        if initialSize &gt; gdGameLayerList.size():
                            index = index - 1 if index != -2147483648 else 2147483647
                        index = index + 1 if index != 2147483647 else -2147483648
                    java_super_call(super(), "processStatsE")
                    return result
                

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
                    result: bool = False
                    try:
                        ShipGDGameLayerList: BasicArrayList = self.globals.ShipGDGameLayerList
                        if ShipGDGameLayerList.size() == 0:
                            return False
                        ShipGDGameLayer: GDGameLayer = ShipGDGameLayerList.get(0)
                        Ship: Ship = ShipGDGameLayer.gdObject
                        BombGDGameLayerList: BasicArrayList = self.globals.BombGDGameLayerList
                        if BombGDGameLayerList.size() == 0:
                            return False
                        BombGDGameLayer25: GDGameLayer = BombGDGameLayerList.get(0)
                        Bomb25: Bomb = BombGDGameLayer25.gdObject
                        if BombGDGameLayer25.getCollidableInferface().isCollision(BombGDGameLayer25, ShipGDGameLayer):
                            if java_predicate(BombGDGameLayer25, "isDestroyed"):
                                self.logUtil.putF(java_str(self.CONDITION_AS_STRING_21198) + " GD Collision not allowed is already destroyed", self, self.commonStrings.PROCESS)
                                return result
                            gameLayerArray[7] = ShipGDGameLayer
                            gameLayerArray[41] = BombGDGameLayer25
                            result = True
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_21198), self, self.commonStrings.PROCESS, e)
                    return result
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_21198: GDNode = _JavaListenerN174722(21198)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_21198] is not None:
                raise RuntimeError("21198")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21198] = NODE_21198
            self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Canvas import Canvas
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.game.input.GDRGameInputProcessor import GDRGameInputProcessor
# from org.allbinary.game.score.HighScore import HighScore
# from org.allbinary.game.score.HighScores import HighScores
# from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
# from org.allbinary.game.input.InputFactory import InputFactory
# from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDCustomGameLayer import GDCustomGameLayer
# from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layout.GDNodes import GDNodes
# from org.allbinary.game.layout.GDNodeUtil import GDNodeUtil
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
# from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
# from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.graphics.displayable.screen.DisplayPointScalar import DisplayPointScalar
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text># from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.input.motion.button.TouchScreenFactory import TouchScreenFactory
# from org.allbinary.math.LayerDistanceUtil import LayerDistanceUtil
# from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
# from org.allbinary.thread.NullRunnable import NullRunnable
# from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
# from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
# from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.logic.system.os.GenericOperatingSystem import GenericOperatingSystem
# from org.allbinary.logic.system.os.OperatingSystemFactory import OperatingSystemFactory
# from org.allbinary.thread.ABRunnable import ABRunnable
# from org.allbinary.game.layout.GDUtil import GDUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory
from org.allbinary.game.canvas.GD0SpecialAnimationImageResources import GD0SpecialAnimationImageResources
from org.allbinary.game.canvas.GD0SpecialAnimationGDResources import GD0SpecialAnimationGDResources


def _GD0SpecialAnimationConditionGDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0SpecialAnimationConditionGDNodes, "instance", _GD0SpecialAnimationConditionGDNodes_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


#LayoutCondition name=Title
@java_inherited_overloads
class GD1SpecialAnimationConditionGDNodes(SpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("nullUtil", None)
        vars(self).setdefault("arrayUtil", None)
        vars(self).setdefault("stringUtil", None)
        vars(self).setdefault("EMPTY_STRING", None)
        vars(self).setdefault("touchScreenFactory", None)
        vars(self).setdefault("touchMotionGestureFactory", None)
        vars(self).setdefault("rectangleCollisionUtil", None)
        vars(self).setdefault("smallIntegerSingletonFactory", None)
        vars(self).setdefault("groupLayerManagerListener", None)
        vars(self).setdefault("gameGlobalsFactory", None)
        vars(self).setdefault("gdNodes", None)
        vars(self).setdefault("objectStrings", None)
        vars(self).setdefault("gdNodeStatsFactory", None)
        vars(self).setdefault("gameTickTimeDelayHelper", None)
        vars(self).setdefault("gameTickDisplayInfoSingleton", None)
        vars(self).setdefault("gdBehaviorUtil", None)
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("gdExtensionGDNodes", None)
        vars(self).setdefault("globals", None)
        vars(self).setdefault("gdObjectsFactory", None)
        vars(self).setdefault("imageResources", None)
        vars(self).setdefault("resources", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.game.layout.GDNodeUtil import GDNodeUtil
        from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
        from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
        from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.input.motion.button.TouchScreenFactory import TouchScreenFactory
        from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
        from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.EMPTY_STRING: str = self.stringUtil.EMPTY_STRING
        self.touchScreenFactory: TouchScreenFactory = TouchScreenFactory.getInstance()
        self.touchMotionGestureFactory: TouchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        self.rectangleCollisionUtil: RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.groupLayerManagerListener: GroupLayerManagerListener = GroupLayerManagerListener.getInstance()
        self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
        self.gdNodes: GDNodes = GDNodeUtil.getInstance().getOrCreateInstance(1)
        self.objectStrings: GDObjectStrings = GDObjectStrings.getInstance()
        self.gdNodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
        self.gameTickTimeDelayHelper: GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.gdBehaviorUtil: GDBehaviorUtil = GDBehaviorUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance()
        self.imageResources: GD1SpecialAnimationImageResources = GD1SpecialAnimationImageResources.getInstance()
        self.resources: GD1SpecialAnimationGDResources = GD1SpecialAnimationGDResources.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD1SpecialAnimationConditionGDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1SpecialAnimationConditionGDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1SpecialAnimationConditionGDNodes.instance = GD1SpecialAnimationConditionGDNodes()
        return GD1SpecialAnimationConditionGDNodes.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.game.input.GDRGameInputProcessor import GDRGameInputProcessor
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDNode import GDNode
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
        from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
        from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
        from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
        from org.allbinary.game.layout.GDUtil import GDUtil
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        try:
            self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            scale: float = GD1LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            _java_listener_owner = self
            class _JavaListenerN69232(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
                    self.CONDITION_AS_STRING_22255: str = "Condition nodeId=N87791 - 22255 type=DepartScene parameters=,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    if self.gameGlobalsFactory.newCanvas:
                        self.logUtil.putF(self.CONDITION_AS_STRING_22255, self, self.commonStrings.PROCESS)
                        return True
                    return False
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    return self.process()
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_22255), self, self.commonStrings.PROCESS, e)
                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_22255: GDNode = _JavaListenerN69232(22255)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22255] is not None:
                raise RuntimeError("22255")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_22255] = NODE_22255
            _java_listener_owner = self
            class _JavaListenerN70419(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>                    super().__init__(*_java_args)
                    self.touchMotionGestureFactory: TouchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_22392: str = "Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,"
                    self.released: bool = True
                

                # throws Exception
                def process(self) -&gt; bool:
                    java_super_call(super(), "processStats")
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_22406].process()
                    return True
                

                # throws Exception
                def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                    from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                    from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                    java_super_call(super(), "processMotionStats", motionGestureEvent)
                    if motionGestureEvent.getMotionGesture() is self.touchMotionGestureFactory.RELEASED:
                        self.released = True
                        return False
                    if motionGestureEvent.getMotionGesture() is self.touchMotionGestureFactory.PRESSED:
                        self.released = False
                    if self.released:
                        return False
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_22406].processMotion(motionGestureEvent, lastMotionGestureInput)
                    return True
                

                # throws Exception
                def processReleased(self) -&gt; bool:
                    self.processReleasedStats()
                    self.gameGlobals.nodeArray[self.gameGlobals.NODE_22406].processReleased()
                    return True
                

                # throws Exception
                def processGD(self, gameLayerArray: list[GDGameLayer]) -&gt; bool:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_22392), self, self.commonStrings.PROCESS, e)
                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_22392: GDNode = _JavaListenerN70419(22392)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22392] is not None:
                raise RuntimeError("22392")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_22392] = NODE_22392
            _java_listener_owner = self
            class _JavaListenerN72094(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.gdUtil: GDUtil = GDUtil.getInstance()
                    self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                    self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
                    self.CONDITION_AS_STRING_22429: str = "Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,"
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
                    from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
                    from org.allbinary.game.input.GDRGameInputProcessor import GDRGameInputProcessor
                    from org.allbinary.game.layout.GDNode import GDNode
                    from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                    from org.allbinary.game.layout.GDUtil import GDUtil
                    java_super_call(super(), "processStats")
                    self.logUtil.putF(self.CONDITION_AS_STRING_22429, self, self.commonStrings.PROCESS)
                    class _JavaListenerN72411(GDRGameInputProcessor):
            
                        def __init__(self, *_java_args) -&gt; None:
                            super().__init__(*_java_args)
                            self.gdUtil: GDUtil = GDUtil.getInstance()
                            self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
                            self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
                        

                        # throws Exception
                        def process(self, allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: int) -&gt; None:
                            from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                            self.releasedGameInputProcessor.process(allbinaryLayerManager, keyAsInteger)
                            self.gameGlobals.nodeArray[self.gameGlobals.NODE_22440].process()
                        

                        # throws Exception
                        def processReleased(self, allbinaryLayerManager: AllBinaryLayerManager, keyAsInteger: int) -&gt; None:
                            from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
                            self.gameGlobals.nodeArray[self.gameGlobals.NODE_22440].processReleased()
                            self.releasedGameInputProcessor.processReleased(allbinaryLayerManager, keyAsInteger)
                    self.globals.anyKeyProcessorArray.__setitem__(0, _JavaListenerN72411()
            )
                    self.gameGlobals.nodeArray.__setitem__(self.gameGlobals.NODE_22429, GDNode(22429))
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
                    java_super_call(super(), "processGDStats", gameLayerArray)
                    try:
                        return self.process()
                    except Exception as e:
                        self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + java_str(self.CONDITION_AS_STRING_22429), self, self.commonStrings.PROCESS, e)
                    return True
                

                def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layer.GDGameLayer import GDGameLayer
                    from org.allbinary.game.layout.GDObject import GDObject
                    gdObject: GDObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                

                def processGDObject(self, gdObject: GDObject, x: int, y: int) -&gt; None:
                    from org.allbinary.game.layout.GDObject import GDObject
                    raise RuntimeError()
            NODE_22429: GDNode = _JavaListenerN72094(22429)
            
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_22429] is not None:
                raise RuntimeError("22429")
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_22429] = NODE_22429
            self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Canvas import Canvas
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.game.input.GDRGameInputProcessor import GDRGameInputProcessor
# from org.allbinary.game.score.HighScore import HighScore
# from org.allbinary.game.score.HighScores import HighScores
# from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
# from org.allbinary.game.input.InputFactory import InputFactory
# from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDCustomGameLayer import GDCustomGameLayer
# from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layout.GDNodes import GDNodes
# from org.allbinary.game.layout.GDNodeUtil import GDNodeUtil
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text># from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
# from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
# from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.graphics.displayable.screen.DisplayPointScalar import DisplayPointScalar
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.input.motion.button.TouchScreenFactory import TouchScreenFactory
# from org.allbinary.math.LayerDistanceUtil import LayerDistanceUtil
# from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
# from org.allbinary.thread.NullRunnable import NullRunnable
# from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
# from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
# from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.logic.system.os.GenericOperatingSystem import GenericOperatingSystem
# from org.allbinary.logic.system.os.OperatingSystemFactory import OperatingSystemFactory
# from org.allbinary.thread.ABRunnable import ABRunnable
# from org.allbinary.game.layout.GDUtil import GDUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory
from org.allbinary.game.canvas.GD1SpecialAnimationImageResources import GD1SpecialAnimationImageResources
from org.allbinary.game.canvas.GD1SpecialAnimationGDResources import GD1SpecialAnimationGDResources


def _GD1SpecialAnimationConditionGDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1SpecialAnimationConditionGDNodes, "instance", _GD1SpecialAnimationConditionGDNodes_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
