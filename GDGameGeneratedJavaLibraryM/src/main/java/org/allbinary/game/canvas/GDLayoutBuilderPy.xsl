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
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
from org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener import GDMotionGestureEventListener


#LayoutBuilder name=Phase1
@java_inherited_overloads
class GD0SpecialAnimationBuilder(SpecialAnimation):
    def _java_defaults(self):
        vars(self).setdefault("nullUtil", None)
        vars(self).setdefault("arrayUtil", None)
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("basicColorUtil", None)
        vars(self).setdefault("smallBasicColorCacheFactory", None)
        vars(self).setdefault("gameTickDisplayInfoSingleton", None)
        vars(self).setdefault("smallIntegerSingletonFactory", None)
        vars(self).setdefault("gameGlobalsFactory", None)
        vars(self).setdefault("objectStrings", None)
        vars(self).setdefault("gdNodeStatsFactory", None)
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("gdExtensionGDNodes", None)
        vars(self).setdefault("globals", None)
        vars(self).setdefault("gdGlobalsObjectsFactory", None)
        vars(self).setdefault("gdObjectsFactory", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
        from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.basicColorUtil: BasicColorUtil = BasicColorUtil.getInstance()
        self.smallBasicColorCacheFactory: SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
        self.objectStrings: GDObjectStrings = GDObjectStrings.getInstance()
        self.gdNodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdGlobalsObjectsFactory: GDGlobalsGDObjectsFactory = GDGlobalsGDObjectsFactory.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
    

    def createSpecialAnimationImageResources(self) -&gt; GD0SpecialAnimationImageResources:
        from org.allbinary.game.canvas.GD0SpecialAnimationImageResources import GD0SpecialAnimationImageResources
        try:
            return GD0SpecialAnimationImageResources.getInstanceOrCreate()
        except Exception as e:
            self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + "GD0SpecialAnimationImageResources", self, self.commonStrings.CONSTRUCTOR, e)
        return None
    

    def createSpecialAnimationTouchImageResources(self) -&gt; GD0SpecialAnimationTouchImageResources:
        from org.allbinary.game.canvas.GD0SpecialAnimationTouchImageResources import GD0SpecialAnimationTouchImageResources
        try:
            return GD0SpecialAnimationTouchImageResources.getInstanceOrCreate()
        except Exception as e:
            self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + "GD0SpecialAnimationTouchImageResources", self, self.commonStrings.CONSTRUCTOR, e)
        return None
    

    def createSpecialAnimationGDResources(self) -&gt; GD0SpecialAnimationGDResources:
        from org.allbinary.game.canvas.GD0SpecialAnimationGDResources import GD0SpecialAnimationGDResources
        try:
            return GD0SpecialAnimationGDResources.getInstanceOrCreate()
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        return None
    

    def createGlobalSpecialAnimationImageResources(self) -&gt; GDGlobalSpecialAnimationImageResources:
        from org.allbinary.game.canvas.GDGlobalSpecialAnimationImageResources import GDGlobalSpecialAnimationImageResources
        try:
            return GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()
        except Exception as e:
            self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + "GDGlobalSpecialAnimationImageResources", self, self.commonStrings.CONSTRUCTOR, e)
        return None
    

    def createGlobalsSpecialAnimationGDResources(self) -&gt; GDGlobalsGDResources:
        from org.allbinary.game.canvas.GDGlobalsGDResources import GDGlobalsGDResources
        try:
            return GDGlobalsGDResources.getInstanceOrCreate()
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        return None
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationExternalEventGDNodes import GD0SpecialAnimationExternalEventGDNodes
        from org.allbinary.game.canvas.GD0SpecialAnimationExternalLayoutGDNodes import GD0SpecialAnimationExternalLayoutGDNodes
        from org.allbinary.game.canvas.GD0SpecialAnimationExternalActionGDNodes import GD0SpecialAnimationExternalActionGDNodes
        from org.allbinary.game.canvas.GD0SpecialAnimationExternalConditionGDNodes import GD0SpecialAnimationExternalConditionGDNodes
        from org.allbinary.game.canvas.GD0SpecialAnimationExternalOtherEventGDNodes import GD0SpecialAnimationExternalOtherEventGDNodes
        from org.allbinary.game.canvas.GD0SpecialAnimationExternalObjectEventGDNodes import GD0SpecialAnimationExternalObjectEventGDNodes
        from org.allbinary.game.canvas.GD0SpecialAnimationActionGDNodes import GD0SpecialAnimationActionGDNodes
        from org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes import GD0SpecialAnimationConditionGDNodes
        from org.allbinary.game.canvas.GD0SpecialAnimationOtherEventGDNodes import GD0SpecialAnimationOtherEventGDNodes
        from org.allbinary.game.canvas.GD0SpecialAnimationObjectEventGDNodes import GD0SpecialAnimationObjectEventGDNodes
        from org.allbinary.game.canvas.GD0Game0CreateInstance import GD0Game0CreateInstance
        from org.allbinary.game.canvas.GD0Game1CreateInstance import GD0Game1CreateInstance
        from org.allbinary.game.canvas.GD0Game2CreateInstance import GD0Game2CreateInstance
        from org.allbinary.game.canvas.GD0Game3CreateInstance import GD0Game3CreateInstance
        from org.allbinary.game.canvas.GD0Game4CreateInstance import GD0Game4CreateInstance
        from org.allbinary.game.canvas.GD0Game5CreateInstance import GD0Game5CreateInstance
        from org.allbinary.game.canvas.GD0Game6CreateInstance import GD0Game6CreateInstance
        from org.allbinary.game.canvas.GD0Game7CreateInstance import GD0Game7CreateInstance
        from org.allbinary.game.canvas.GD0Game8CreateInstance import GD0Game8CreateInstance
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.game.layout.GDNode import GDNode
        from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
        from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
        from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.game.layout.GDUtil import GDUtil
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        scale: float = GD0LayoutUtil.getInstance().scale
        scaleLayout: int = 1
        scaleTouchButtons: float = 1.0
        self.logUtil.putF(str(StringMaker().append(self.commonStrings.START).append(":GD0SpecialAnimationBuilder scale: ").appendfloat(scale)), self, self.commonStrings.CONSTRUCTOR)
        @java_inherited_overloads
        class MouseBaseMotionGestureEventListener(GDMotionGestureEventListener):
            def _java_defaults(self):
                vars(self).setdefault("gameGlobalsFactory", None)
                vars(self).setdefault("globals", None)

            def _init_fields(self) -&gt; None:
                from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
                self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
                self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>
            def __init__(self) -&gt; None:
                __class__._java_defaults(self)
                super().__init__()
                __class__._init_fields(self)
            

            def onMotionGestureEvent(self, motionGestureEvent: MotionGestureEvent) -&gt; None:
                from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                from org.allbinary.logic.communication.log.LogUtil import LogUtil
                from org.allbinary.string.CommonStrings import CommonStrings
                try:
                    if not (self.initialized):
                        return
                    setattr(self.gameGlobalsFactory, "point", motionGestureEvent.getCurrentPoint())
                    self.globals.motionEventListOfList[self.globals.inUseMotionEventListIndex].add(motionGestureEvent)
                except Exception as e:
                    logUtil: LogUtil = LogUtil.getInstance()
                    commonStrings: CommonStrings = CommonStrings.getInstance()
                    logUtil.put(commonStrings.EXCEPTION, self, commonStrings.PROCESS, e)
            

            def onScrolledMotionGestureEvent(self, motionGestureEvent: MotionGestureEvent) -&gt; None:
                from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                self.globals.scrollingMotionEventListOfList[self.globals.inUseScrollingMotionEventListIndex].add(motionGestureEvent)
        setattr(self.globals, "eventListenerInterfaceLastPoint", java_new_inner(self, MouseBaseMotionGestureEventListener))
        _java_listener_owner = self
        class _JavaListenerN69867(GDNode):
            
            def __init__(self, *_java_args) -&gt; None:
                super().__init__(*_java_args)
                self.touchMotionGestureFactory: TouchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
                self.gdUtil: GDUtil = GDUtil.getInstance()
                self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            

            # throws Exception
            def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                return True
        setattr(self.globals, "lastPointGDNode", _JavaListenerN69867(-14489)
            )
        _java_listener_owner = self
        class _JavaListenerN70168(GDNode):
            
            def __init__(self, *_java_args) -&gt; None:
                super().__init__(*_java_args)
                self.gdUtil: GDUtil = GDUtil.getInstance()
                self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            

            # throws Exception
            def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                return self.gameGlobals.nodeArray[self.gameGlobals.NODE_19564].processMotion(motionGestureEvent, lastMotionGestureInput)
            

            # throws Exception
            def processReleased(self) -&gt; bool:
                return self.gameGlobals.nodeArray[self.gameGlobals.NODE_19564].processReleased()
        setattr(self.globals, "mouseButtonGDNode_19564", _JavaListenerN70168(-19564)
            )
        externalEventNodes: GD0SpecialAnimationExternalEventGDNodes = None
        externalLayoutNodes: GD0SpecialAnimationExternalLayoutGDNodes = None
        externalActionNodes: GD0SpecialAnimationExternalActionGDNodes = None
        externalConditionNodes: GD0SpecialAnimationExternalConditionGDNodes = None
        externalOtherEventNodes: GD0SpecialAnimationExternalOtherEventGDNodes = None
        externalObjectEventNodes: GD0SpecialAnimationExternalObjectEventGDNodes = None
        actionNodes: GD0SpecialAnimationActionGDNodes = None
        conditionNodes: GD0SpecialAnimationConditionGDNodes = None
        otherEventNodes: GD0SpecialAnimationOtherEventGDNodes = None
        objectEventNodes: GD0SpecialAnimationObjectEventGDNodes = None
        nodeArray: list[GDNode] = self.gameGlobals.nodeArray
        size: int = len(nodeArray)
        globalImageResources: GDGlobalSpecialAnimationImageResources = self.createGlobalSpecialAnimationImageResources()
        imageResources: GD0SpecialAnimationImageResources = self.createSpecialAnimationImageResources()
        touchImageResources: GD0SpecialAnimationTouchImageResources = self.createSpecialAnimationTouchImageResources()
        globalResources: GDGlobalsGDResources = self.createGlobalsSpecialAnimationGDResources()
        resources: GD0SpecialAnimationGDResources = self.createSpecialAnimationGDResources()
        externalEventNodes = GD0SpecialAnimationExternalEventGDNodes.getInstance()
        externalLayoutNodes = GD0SpecialAnimationExternalLayoutGDNodes.getInstance()
        externalActionNodes = GD0SpecialAnimationExternalActionGDNodes.getInstance()
        externalConditionNodes = GD0SpecialAnimationExternalConditionGDNodes.getInstance()
        externalOtherEventNodes = GD0SpecialAnimationExternalOtherEventGDNodes.getInstance()
        externalObjectEventNodes = GD0SpecialAnimationExternalObjectEventGDNodes.getInstance()
        actionNodes = GD0SpecialAnimationActionGDNodes.getInstance()
        conditionNodes = GD0SpecialAnimationConditionGDNodes.getInstance()
        otherEventNodes = GD0SpecialAnimationOtherEventGDNodes.getInstance()
        objectEventNodes = GD0SpecialAnimationObjectEventGDNodes.getInstance()
        try:
            GD0Game0CreateInstance.getInstance().init(imageResources, resources)
            GD0Game1CreateInstance.getInstance().init(imageResources, resources)
            GD0Game2CreateInstance.getInstance().init(imageResources, resources)
            GD0Game3CreateInstance.getInstance().init(imageResources, resources)
            GD0Game4CreateInstance.getInstance().init(imageResources, resources)
            GD0Game5CreateInstance.getInstance().init(imageResources, resources)
            GD0Game6CreateInstance.getInstance().init(imageResources, resources)
            GD0Game7CreateInstance.getInstance().init(imageResources, resources)
            GD0Game8CreateInstance.getInstance().init(imageResources, resources)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        self.build()
        self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    

    def build(self) -&gt; None:
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.input.GameInputProcessorUtil import GameInputProcessorUtil
        from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
        from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        try:
            self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.PROCESS)
            scale: float = GD0LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = 1.0
            tempGameLayerUtil: TempGameLayerUtil = TempGameLayerUtil.getInstance()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>].process()
            nodeList19171: BasicArrayList = BasicArrayListD()
            nodeList20149: BasicArrayList = BasicArrayListD()
            nodeList20263: BasicArrayList = BasicArrayListD()
            nodeList20359: BasicArrayList = BasicArrayListD()
            nodeList20608: BasicArrayList = BasicArrayListD()
            nodeList20882: BasicArrayList = BasicArrayListD()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19911].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19973].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20035].process()
            if self.globals.anyKeyProcessorArray[0] is None:
                self.globals.anyKeyProcessorArray.__setitem__(0, GameInputProcessor.getInstance())
            GameInputProcessorUtil.init(self.globals.inputProcessorArray)
            GameInputProcessorUtil.init(self.globals.unmappedInputProcessorArray)
            self.logUtil.putF("DepartScene - completed newCanvas is now false", self, self.commonStrings.PROCESS)
            self.gameGlobalsFactory.newCanvas = False
            self.globals.eventListenerInterfaceLastPoint.initialized = True
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.PROCESS)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.input.GameInputProcessorUtil import GameInputProcessorUtil
# from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
# from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent
# from org.allbinary.graphics.displayable.event.DisplayChangeEventHandler import DisplayChangeEventHandler
# from org.allbinary.graphics.displayable.event.DisplayChangeEventListener import DisplayChangeEventListener
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDInitialVariables import GDInitialVariables
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text># from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
# from org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener import BaseMotionGestureEventListener
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
# from org.allbinary.thread.NullRunnable import NullRunnable
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.game.layout.GDUtil import GDUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
from org.allbinary.game.canvas.GDGlobalsGDObjectsFactory import GDGlobalsGDObjectsFactory
from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
from org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener import GDMotionGestureEventListener


#LayoutBuilder name=Title
@java_inherited_overloads
class GD1SpecialAnimationBuilder(SpecialAnimation):
    def _java_defaults(self):
        vars(self).setdefault("nullUtil", None)
        vars(self).setdefault("arrayUtil", None)
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("basicColorUtil", None)
        vars(self).setdefault("smallBasicColorCacheFactory", None)
        vars(self).setdefault("gameTickDisplayInfoSingleton", None)
        vars(self).setdefault("smallIntegerSingletonFactory", None)
        vars(self).setdefault("gameGlobalsFactory", None)
        vars(self).setdefault("objectStrings", None)
        vars(self).setdefault("gdNodeStatsFactory", None)
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("gdExtensionGDNodes", None)
        vars(self).setdefault("globals", None)
        vars(self).setdefault("gdGlobalsObjectsFactory", None)
        vars(self).setdefault("gdObjectsFactory", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
        from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.basicColorUtil: BasicColorUtil = BasicColorUtil.getInstance()
        self.smallBasicColorCacheFactory: SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
        self.objectStrings: GDObjectStrings = GDObjectStrings.getInstance()
        self.gdNodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        self.gdGlobalsObjectsFactory: GDGlobalsGDObjectsFactory = GDGlobalsGDObjectsFactory.getInstance()
        self.gdObjectsFactory: GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance()
    

    def createSpecialAnimationImageResources(self) -&gt; GD1SpecialAnimationImageResources:
        from org.allbinary.game.canvas.GD1SpecialAnimationImageResources import GD1SpecialAnimationImageResources
        try:
            return GD1SpecialAnimationImageResources.getInstanceOrCreate()
        except Exception as e:
            self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + "GD1SpecialAnimationImageResources", self, self.commonStrings.CONSTRUCTOR, e)
        return None
    

    def createSpecialAnimationTouchImageResources(self) -&gt; GD1SpecialAnimationTouchImageResources:
        from org.allbinary.game.canvas.GD1SpecialAnimationTouchImageResources import GD1SpecialAnimationTouchImageResources
        try:
            return GD1SpecialAnimationTouchImageResources.getInstanceOrCreate()
        except Exception as e:
            self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + "GD1SpecialAnimationTouchImageResources", self, self.commonStrings.CONSTRUCTOR, e)
        return None
    

    def createSpecialAnimationGDResources(self) -&gt; GD1SpecialAnimationGDResources:
        from org.allbinary.game.canvas.GD1SpecialAnimationGDResources import GD1SpecialAnimationGDResources
        try:
            return GD1SpecialAnimationGDResources.getInstanceOrCreate()
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        return None
    

    def createGlobalSpecialAnimationImageResources(self) -&gt; GDGlobalSpecialAnimationImageResources:
        from org.allbinary.game.canvas.GDGlobalSpecialAnimationImageResources import GDGlobalSpecialAnimationImageResources
        try:
            return GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()
        except Exception as e:
            self.logUtil.put((self.commonStrings.EXCEPTION_LABEL if self.commonStrings.EXCEPTION_LABEL is not None else "null") + "GDGlobalSpecialAnimationImageResources", self, self.commonStrings.CONSTRUCTOR, e)
        return None
    

    def createGlobalsSpecialAnimationGDResources(self) -&gt; GDGlobalsGDResources:
        from org.allbinary.game.canvas.GDGlobalsGDResources import GDGlobalsGDResources
        try:
            return GDGlobalsGDResources.getInstanceOrCreate()
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        return None
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GD1SpecialAnimationExternalEventGDNodes import GD1SpecialAnimationExternalEventGDNodes
        from org.allbinary.game.canvas.GD1SpecialAnimationExternalLayoutGDNodes import GD1SpecialAnimationExternalLayoutGDNodes
        from org.allbinary.game.canvas.GD1SpecialAnimationExternalActionGDNodes import GD1SpecialAnimationExternalActionGDNodes
        from org.allbinary.game.canvas.GD1SpecialAnimationExternalConditionGDNodes import GD1SpecialAnimationExternalConditionGDNodes
        from org.allbinary.game.canvas.GD1SpecialAnimationExternalOtherEventGDNodes import GD1SpecialAnimationExternalOtherEventGDNodes
        from org.allbinary.game.canvas.GD1SpecialAnimationExternalObjectEventGDNodes import GD1SpecialAnimationExternalObjectEventGDNodes
        from org.allbinary.game.canvas.GD1SpecialAnimationActionGDNodes import GD1SpecialAnimationActionGDNodes
        from org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes import GD1SpecialAnimationConditionGDNodes
        from org.allbinary.game.canvas.GD1SpecialAnimationOtherEventGDNodes import GD1SpecialAnimationOtherEventGDNodes
        from org.allbinary.game.canvas.GD1SpecialAnimationObjectEventGDNodes import GD1SpecialAnimationObjectEventGDNodes
        from org.allbinary.game.canvas.GD1Game0CreateInstance import GD1Game0CreateInstance
        from org.allbinary.game.canvas.GD1Game1CreateInstance import GD1Game1CreateInstance
        from org.allbinary.game.canvas.GD1Game2CreateInstance import GD1Game2CreateInstance
        from org.allbinary.game.canvas.GD1Game3CreateInstance import GD1Game3CreateInstance
        from org.allbinary.game.canvas.GD1Game4CreateInstance import GD1Game4CreateInstance
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.game.layout.GDNode import GDNode
        from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
        from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
        from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.game.layout.GDUtil import GDUtil
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        scale: float = GD1LayoutUtil.getInstance().scale
        scaleLayout: int = 1
        scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        self.logUtil.putF(str(StringMaker().append(self.commonStrings.START).append(":GD1SpecialAnimationBuilder scale: ").appendfloat(scale)), self, self.commonStrings.CONSTRUCTOR)
        @java_inherited_overloads
        class MouseBaseMotionGestureEventListener(GDMotionGestureEventListener):
            def _java_defaults(self):
                vars(self).setdefault("gameGlobalsFactory", None)
                vars(self).setdefault("globals", None)

            def _init_fields(self) -&gt; None:
                from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
                self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
                self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()

            def __init__(self) -&gt; None:
                __class__._java_defaults(self)
                super().__init__()
                __class__._init_fields(self)
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            

            def onMotionGestureEvent(self, motionGestureEvent: MotionGestureEvent) -&gt; None:
                from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                from org.allbinary.logic.communication.log.LogUtil import LogUtil
                from org.allbinary.string.CommonStrings import CommonStrings
                try:
                    if not (self.initialized):
                        return
                    setattr(self.gameGlobalsFactory, "point", motionGestureEvent.getCurrentPoint())
                    self.globals.motionEventListOfList[self.globals.inUseMotionEventListIndex].add(motionGestureEvent)
                except Exception as e:
                    logUtil: LogUtil = LogUtil.getInstance()
                    commonStrings: CommonStrings = CommonStrings.getInstance()
                    logUtil.put(commonStrings.EXCEPTION, self, commonStrings.PROCESS, e)
            

            def onScrolledMotionGestureEvent(self, motionGestureEvent: MotionGestureEvent) -&gt; None:
                from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                self.globals.scrollingMotionEventListOfList[self.globals.inUseScrollingMotionEventListIndex].add(motionGestureEvent)
        setattr(self.globals, "eventListenerInterfaceLastPoint", java_new_inner(self, MouseBaseMotionGestureEventListener))
        _java_listener_owner = self
        class _JavaListenerN69902(GDNode):
            
            def __init__(self, *_java_args) -&gt; None:
                super().__init__(*_java_args)
                self.touchMotionGestureFactory: TouchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
                self.gdUtil: GDUtil = GDUtil.getInstance()
                self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            

            # throws Exception
            def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                return True
        setattr(self.globals, "lastPointGDNode", _JavaListenerN69902(-21310)
            )
        _java_listener_owner = self
        class _JavaListenerN70203(GDNode):
            
            def __init__(self, *_java_args) -&gt; None:
                super().__init__(*_java_args)
                self.gdUtil: GDUtil = GDUtil.getInstance()
                self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
            

            # throws Exception
            def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -&gt; bool:
                from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
                from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
                return self.gameGlobals.nodeArray[self.gameGlobals.NODE_22392].processMotion(motionGestureEvent, lastMotionGestureInput)
            

            # throws Exception
            def processReleased(self) -&gt; bool:
                return self.gameGlobals.nodeArray[self.gameGlobals.NODE_22392].processReleased()
        setattr(self.globals, "mouseButtonGDNode_22392", _JavaListenerN70203(-22392)
            )
        externalEventNodes: GD1SpecialAnimationExternalEventGDNodes = None
        externalLayoutNodes: GD1SpecialAnimationExternalLayoutGDNodes = None
        externalActionNodes: GD1SpecialAnimationExternalActionGDNodes = None
        externalConditionNodes: GD1SpecialAnimationExternalConditionGDNodes = None
        externalOtherEventNodes: GD1SpecialAnimationExternalOtherEventGDNodes = None
        externalObjectEventNodes: GD1SpecialAnimationExternalObjectEventGDNodes = None
        actionNodes: GD1SpecialAnimationActionGDNodes = None
        conditionNodes: GD1SpecialAnimationConditionGDNodes = None
        otherEventNodes: GD1SpecialAnimationOtherEventGDNodes = None
        objectEventNodes: GD1SpecialAnimationObjectEventGDNodes = None
        nodeArray: list[GDNode] = self.gameGlobals.nodeArray
        size: int = len(nodeArray)
        globalImageResources: GDGlobalSpecialAnimationImageResources = self.createGlobalSpecialAnimationImageResources()
        imageResources: GD1SpecialAnimationImageResources = self.createSpecialAnimationImageResources()
        touchImageResources: GD1SpecialAnimationTouchImageResources = self.createSpecialAnimationTouchImageResources()
        globalResources: GDGlobalsGDResources = self.createGlobalsSpecialAnimationGDResources()
        resources: GD1SpecialAnimationGDResources = self.createSpecialAnimationGDResources()
        externalEventNodes = GD1SpecialAnimationExternalEventGDNodes.getInstance()
        externalLayoutNodes = GD1SpecialAnimationExternalLayoutGDNodes.getInstance()
        externalActionNodes = GD1SpecialAnimationExternalActionGDNodes.getInstance()
        externalConditionNodes = GD1SpecialAnimationExternalConditionGDNodes.getInstance()
        externalOtherEventNodes = GD1SpecialAnimationExternalOtherEventGDNodes.getInstance()
        externalObjectEventNodes = GD1SpecialAnimationExternalObjectEventGDNodes.getInstance()
        actionNodes = GD1SpecialAnimationActionGDNodes.getInstance()
        conditionNodes = GD1SpecialAnimationConditionGDNodes.getInstance()
        otherEventNodes = GD1SpecialAnimationOtherEventGDNodes.getInstance()
        objectEventNodes = GD1SpecialAnimationObjectEventGDNodes.getInstance()
        try:
            GD1Game0CreateInstance.getInstance().init(imageResources, resources)
            GD1Game1CreateInstance.getInstance().init(imageResources, resources)
            GD1Game2CreateInstance.getInstance().init(imageResources, resources)
            GD1Game3CreateInstance.getInstance().init(imageResources, resources)
            GD1Game4CreateInstance.getInstance().init(imageResources, resources)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        self.build()
        self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    

    def build(self) -&gt; None:
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.game.input.GameInputProcessorUtil import GameInputProcessorUtil
        from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
        from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
        try:
            self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.PROCESS)
            scale: float = GD1LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            tempGameLayerUtil: TempGameLayerUtil = TempGameLayerUtil.getInstance()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_22250].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_22429].process()
            if self.globals.anyKeyProcessorArray[0] is None:
                self.globals.anyKeyProcessorArray.__setitem__(0, GameInputProcessor.getInstance())
            GameInputProcessorUtil.init(self.globals.inputProcessorArray)
            GameInputProcessorUtil.init(self.globals.unmappedInputProcessorArray)
            self.logUtil.putF("DepartScene - completed newCanvas is now false", self, self.commonStrings.PROCESS)
            self.gameGlobalsFactory.newCanvas = False
            self.globals.eventListenerInterfaceLastPoint.initialized = True
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.PROCESS)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.input.GameInputProcessorUtil import GameInputProcessorUtil
# from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
# from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent
# from org.allbinary.graphics.displayable.event.DisplayChangeEventHandler import DisplayChangeEventHandler
# from org.allbinary.graphics.displayable.event.DisplayChangeEventListener import DisplayChangeEventListener
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDInitialVariables import GDInitialVariables
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDObjectStrings import GDObjectStrings
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
# from org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener import BaseMotionGestureEventListener
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text># from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
# from org.allbinary.thread.NullRunnable import NullRunnable
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.game.layout.GDUtil import GDUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
from org.allbinary.game.canvas.GDGlobalsGDObjectsFactory import GDGlobalsGDObjectsFactory
from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory


</xsl:text>
</xsl:template>
</xsl:stylesheet>
