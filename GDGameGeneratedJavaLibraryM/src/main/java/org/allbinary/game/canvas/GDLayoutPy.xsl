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
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#layoutName=Phase1
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.canvas.GDSpecialAnimation import GDSpecialAnimation


#Layout name=Phase1
@java_inherited_overloads
class GD0SpecialAnimation(GDSpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("nullUtil", None)
        vars(self).setdefault("arrayUtil", None)
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("rectangleCollisionUtil", None)
        vars(self).setdefault("gameTickTimeDelayHelper", None)
        vars(self).setdefault("gdNodeStatsFactory", None)
        vars(self).setdefault("stringBuilder", None)
        vars(self).setdefault("gdNodes", None)
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("gdExtensionGDNodes", None)
        vars(self).setdefault("gdGlobalsSpecialAnimation", None)
        vars(self).setdefault("globals", None)
        vars(self).setdefault("builder", None)
        vars(self).setdefault("touchMotionGestureFactory", None)
        vars(self).setdefault("clear", False)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.game.layout.GDNodeUtil import GDNodeUtil
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
        from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.rectangleCollisionUtil: RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        self.gameTickTimeDelayHelper: GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        self.gdNodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
        self.stringBuilder: StringMaker = StringMaker()
        self.gdNodes: GDNodes = GDNodeUtil.getInstance().getOrCreateInstance(0)
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.gdGlobalsSpecialAnimation: GDGlobalsSpecialAnimation = GDGlobalsSpecialAnimation.getInstance()
        if "globals" not in vars(self): self.globals: GD0SpecialAnimationGlobals = None
        if "builder" not in vars(self): self.builder: GD0SpecialAnimationBuilder = None
        self.touchMotionGestureFactory: TouchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        self.clear: bool = False
    

    # throws Exception
    @staticmethod
    def getInstance_j2(abCanvas: MyCanvas, allBinaryGameLayerManager: AllBinaryGameLayerManager) -&gt; GD0SpecialAnimation:
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
        from org.allbinary.logic.NullUtil import NullUtil
        abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
        abToGBUtil.abCanvas = abCanvas
        abToGBUtil.allBinaryGameLayerManager = allBinaryGameLayerManager
        if GD0SpecialAnimation.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0SpecialAnimation.instance = GD0SpecialAnimation()
        else:
            myInstance: GD0SpecialAnimation = GD0SpecialAnimation.instance
            myInstance.reinitInstances()
        return GD0SpecialAnimation.instance
    

    @staticmethod
    def getInstance_j0() -&gt; GD0SpecialAnimation:
        return GD0SpecialAnimation.instance

    @staticmethod
    def getInstance(*args):
        return getattr(GD0SpecialAnimation, "getInstance_j" + str(len(args)))(*args)
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory
        from org.allbinary.game.canvas.GD0SpecialAnimationBuilder import GD0SpecialAnimationBuilder
        super().__init__()
        __class__._init_fields(self)
        self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        scale: float = GD0LayoutUtil.getInstance().scale
        scaleLayout: int = 1
        scaleTouchButtons: float = 1.0
        self.gdNodeStatsFactory.reset()
        self.globals = GD0SpecialAnimationGlobals.getInstanceOrCreate()
        GD0GDObjectsFactory.getInstanceOrCreate()
        self.builder = GD0SpecialAnimationBuilder()
        self.gdNodeStatsFactory.log(self.stringBuilder, self)
        self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    

    # throws Exception
    def processMotionEvents(self) -&gt; None:
        from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
        from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
        from org.allbinary.util.BasicArrayList import BasicArrayList
        motionEventList: BasicArrayList = self.globals.motionEventListOfList[self.globals.processingMotionEventListIndex]
        motionEventSize: int = motionEventList.size()
        motionGestureEvent: MotionGestureEvent = None
        motionGestureInput: MotionGestureInput = None
        pressedAlready: bool = False
        index = 0
        while index &lt; motionEventSize:
            motionGestureEvent = motionEventList.get(index)
            motionGestureInput = motionGestureEvent.getMotionGesture()
            if motionGestureInput is self.touchMotionGestureFactory.PRESSED:
                self.globals.lastMotionGestureInput = motionGestureInput
                pressedAlready = True
            elif motionGestureInput is self.touchMotionGestureFactory.RELEASED:
                if pressedAlready:
                    motionEventSize = index
                    break
                self.globals.lastMotionGestureInput = motionGestureInput
            self.globals.lastPointGDNode.processMotion(motionGestureEvent, self.globals.lastMotionGestureInput)
            self.globals.mouseButtonGDNode_19564.processMotion(motionGestureEvent, self.globals.lastMotionGestureInput)
            if motionGestureInput is self.touchMotionGestureFactory.RELEASED:
                self.globals.mouseButtonGDNode_19564.processReleased()
            index += 1
        for index in range(0, motionEventSize):
            motionEventList.removeAt(0)
        scrollingMotionEventList: BasicArrayList = self.globals.scrollingMotionEventListOfList[self.globals.processingMotionEventListIndex]
        motionEventSize = scrollingMotionEventList.size()
        pressedAlready = False
        index = 0
        while index &lt; motionEventSize:
            motionGestureEvent = scrollingMotionEventList.get(index)
            motionGestureInput = motionGestureEvent.getMotionGesture()
            if motionGestureInput is self.touchMotionGestureFactory.PRESSED:
                self.globals.lastMotionGestureInput = motionGestureInput
                pressedAlready = True
            elif motionGestureInput is self.touchMotionGestureFactory.RELEASED:
                if pressedAlready:
                    motionEventSize = index
                    break
                self.globals.lastScrollingMotionGestureInput = motionGestureInput
            index += 1
        for index in range(0, motionEventSize):
            scrollingMotionEventList.removeAt(0)
    

    def process(self) -&gt; None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        try:
            self.gdUtil.globalsGameTickTimeDelayHelper.loop()
            if self.globals.processingMotionEventListIndex == 0:
                self.globals.processingMotionEventListIndex = 1
                self.globals.inUseMotionEventListIndex = 0
            else:
                self.globals.processingMotionEventListIndex = 0
                self.globals.inUseMotionEventListIndex = 1
            if self.globals.processingScrollingMotionEventListIndex == 0:
                self.globals.processingScrollingMotionEventListIndex = 1
                self.globals.inUseScrollingMotionEventListIndex = 0
            else:
                self.globals.processingScrollingMotionEventListIndex = 0
                self.globals.inUseScrollingMotionEventListIndex = 1
            self.processMotionEvents()
            self.gdNodes.process()
            self.gdGlobalsSpecialAnimation.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18188].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18241].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18301].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_18375].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19236].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19296].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19356].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19416].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19476].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>].process()
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19559].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19883].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19906].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_19968].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20030].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20121].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20144].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20258].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20354].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20432].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20497].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20520].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20603].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20699].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20722].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20805].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20877].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_20991].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21014].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21072].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21095].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21172].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21241].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_21267].process()
            size: int = 0
            if self.globals.Invader1GDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.Invader1GDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.Invader1GDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.Invader2GDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.Invader2GDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.Invader2GDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.Invader3GDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.Invader3GDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.Invader3GDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.ShipGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.ShipGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.ShipGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.BackgroundGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.BackgroundGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.BackgroundGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.BulletGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                removeList: BasicArrayList = BasicArrayListD()
                size = self.globals.BulletGDGameLayerList.size()
                for index in range(0, size):
                    if self.globals.destroyOutsideBehavior.process(self.globals.BulletGDGameLayerList, index, self.globals.graphics):
                        removeList.add(self.globals.BulletGDGameLayerList.get(index))
                gdGameLayer: GDGameLayer = None
                for index in range(0, removeList.size()):
                    gdGameLayer = removeList.get(index)
                    gdGameLayer.setDestroyed(True)
                size = self.globals.BulletGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.BulletGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.LeftGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.LeftGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.LeftGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.RightGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.RightGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.RightGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.FireGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.FireGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.FireGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.ScoreTEXTGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.ScoreTEXTGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.ScoreTEXTGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.ScoreNUMGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.ScoreNUMGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.ScoreNUMGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.UFOGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                removeList: BasicArrayList = BasicArrayListD()
                size = self.globals.UFOGDGameLayerList.size()
                for index in range(0, size):
                    if self.globals.destroyOutsideBehavior.process(self.globals.UFOGDGameLayerList, index, self.globals.graphics):
                        removeList.add(self.globals.UFOGDGameLayerList.get(index))
                gdGameLayer: GDGameLayer = None
                for index in range(0, removeList.size()):
                    gdGameLayer = removeList.get(index)
                    gdGameLayer.setDestroyed(True)
                size = self.globals.UFOGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.UFOGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.BombGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.BombGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.BombGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.CountGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.CountGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.CountGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.BombTextNUMGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.BombTextNUMGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.BombTextNUMGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            if self.globals.BaseGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.BaseGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.BaseGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            self.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime = self.gameTickTimeDelayHelper.startTime
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
    

    def paint(self, graphics: Graphics, x: int, y: int) -&gt; None:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil
        basicColorUtil: BasicColorSetUtil = BasicColorSetUtil.getInstance()
        basicColorUtil.setBasicColorP3(graphics, BasicColorFactory.getInstance().RED, int(BasicColorFactory.getInstance().RED))
        self.textObjectText5(x, y)
        self.textObjectText6(x, y)
        self.textObjectText7(x, y)
        self.textObjectText8(x, y)
    

    def textObjectText5(self, x: int, y: int) -&gt; None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.Rectangle import Rectangle
        CountSize: int = self.globals.CountRectangleList.size()
        if CountSize != 0:
            CountGDGameLayer: GDGameLayer = self.globals.CountGDGameLayerList.get(0)
            CountGDobject: Count = CountGDGameLayer.gdObject
            CountX: int = x + CountGDobject.xP
            CountY: int = y + CountGDobject.yP
            CountRectangle: Rectangle = Rectangle(self.pointFactory.createXY(CountX, CountY), CountGDobject.Width(self.globals.graphics), CountGDobject.Height(self.globals.graphics))
            self.globals.CountRectangleList.add(CountRectangle)
    

    def textObjectText6(self, x: int, y: int) -&gt; None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.Rectangle import Rectangle
        ScoreNUMSize: int = self.globals.ScoreNUMRectangleList.size()
        if ScoreNUMSize != 0:
            ScoreNUMGDGameLayer: GDGameLayer = self.globals.ScoreNUMGDGameLayerList.get(0)
            ScoreNUMGDobject: ScoreNUM = ScoreNUMGDGameLayer.gdObject
            ScoreNUMX: int = x + ScoreNUMGDobject.xP
            ScoreNUMY: int = y + ScoreNUMGDobject.yP
            ScoreNUMRectangle: Rectangle = Rectangle(self.pointFactory.createXY(ScoreNUMX, ScoreNUMY), ScoreNUMGDobject.Width(self.globals.graphics), ScoreNUMGDobject.Height(self.globals.graphics))
            self.globals.ScoreNUMRectangleList.add(ScoreNUMRectangle)
    

    def textObjectText7(self, x: int, y: int) -&gt; None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.Rectangle import Rectangle
        ScoreTEXTSize: int = self.globals.ScoreTEXTRectangleList.size()
        if ScoreTEXTSize != 0:
            ScoreTEXTGDGameLayer: GDGameLayer = self.globals.ScoreTEXTGDGameLayerList.get(0)
            ScoreTEXTGDobject: ScoreTEXT = ScoreTEXTGDGameLayer.gdObject
            ScoreTEXTX: int = x + ScoreTEXTGDobject.xP
            ScoreTEXTY: int = y + ScoreTEXTGDobject.yP
            ScoreTEXTRectangle: Rectangle = Rectangle(self.pointFactory.createXY(ScoreTEXTX, ScoreTEXTY), ScoreTEXTGDobject.Width(self.globals.graphics), ScoreTEXTGDobject.Height(self.globals.graphics))
            self.globals.ScoreTEXTRectangleList.add(ScoreTEXTRectangle)
    

    def textObjectText8(self, x: int, y: int) -&gt; None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.Rectangle import Rectangle
        BombTextNUMSize: int = self.globals.BombTextNUMRectangleList.size()
        if BombTextNUMSize != 0:
            BombTextNUMGDGameLayer: GDGameLayer = self.globals.BombTextNUMGDGameLayerList.get(0)
            BombTextNUMGDobject: BombTextNUM = BombTextNUMGDGameLayer.gdObject
            BombTextNUMX: int = x + BombTextNUMGDobject.xP
            BombTextNUMY: int = y + BombTextNUMGDobject.yP
            BombTextNUMRectangle: Rectangle = Rectangle(self.pointFactory.createXY(BombTextNUMX, BombTextNUMY), BombTextNUMGDobject.Width(self.globals.graphics), BombTextNUMGDobject.Height(self.globals.graphics))
            self.globals.BombTextNUMRectangleList.add(BombTextNUMRectangle)
    

    def open(self) -&gt; None:
        from org.allbinary.game.layer.form.GDFormInputProcessor import GDFormInputProcessor
        from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
        from org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler import MovedMotionGesturesHandler
        from org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler import ScrolledMotionGesturesHandler
        BasicMotionGesturesHandler.getInstance().addListenerInterface(self.globals.eventListenerInterfaceLastPoint)
        MovedMotionGesturesHandler.getInstance().addListenerInterface(self.globals.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance().addListenerInterface(self.globals.eventListenerInterfaceLastPoint)
        GDFormInputProcessor.getInstance().open()
    

    def close(self) -&gt; None:
        from org.allbinary.game.layer.form.GDFormInputProcessor import GDFormInputProcessor
        from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
        from org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler import MovedMotionGesturesHandler
        from org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler import ScrolledMotionGesturesHandler
        from org.allbinary.util.BasicArrayList import BasicArrayList
        GDFormInputProcessor.getInstance().close()
        MovedMotionGesturesHandler.getInstance().removeListener(self.globals.eventListenerInterfaceLastPoint)
        BasicMotionGesturesHandler.getInstance().removeListener(self.globals.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance().removeListener(self.globals.eventListenerInterfaceLastPoint)
        motionEventListOfList: list[BasicArrayList] = self.globals.motionEventListOfList
        size: int = len(motionEventListOfList)
        for index in range(0, size):
            motionEventList: BasicArrayList = motionEventListOfList[index]
            motionEventList.clear()
        self.globals.lastMotionGestureInput = self.touchMotionGestureFactory.NO_MOTION
    

    # throws Exception
    def reinitInstances(self) -&gt; None:
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.clear):
            return
        self.globals.reset()
        abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
        allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        size: int = 0
        gameLayer: GDGameLayer = None
        size = self.globals.ShipGDInstanceGDGameLayerList.size()
        for index in range(0, size):
            gameLayer = self.globals.ShipGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
        self.globals.ShipGDGameLayerList.addAllList(self.globals.ShipGDInstanceGDGameLayerList)
        size = self.globals.BackgroundGDInstanceGDGameLayerList.size()
        for index in range(0, size):
            gameLayer = self.globals.BackgroundGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
        self.globals.BackgroundGDGameLayerList.addAllList(self.globals.BackgroundGDInstanceGDGameLayerList)
        size = self.globals.LeftGDInstanceGDGameLayerList.size()
        for index in range(0, size):
            gameLayer = self.globals.LeftGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
        self.globals.LeftGDGameLayerList.addAllList(self.globals.LeftGDInstanceGDGameLayerList)
        size = self.globals.RightGDInstanceGDGameLayerList.size()
        for index in range(0, size):
            gameLayer = self.globals.RightGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
        self.globals.RightGDGameLayerList.addAllList(self.globals.RightGDInstanceGDGameLayerList)
        size = self.globals.FireGDInstanceGDGameLayerList.size()
        for index in range(0, size):
            gameLayer = self.globals.FireGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
        self.globals.FireGDGameLayerList.addAllList(self.globals.FireGDInstanceGDGameLayerList)
        size = self.globals.ScoreTEXTGDInstanceGDGameLayerList.size()
        for index in range(0, size):
            gameLayer = self.globals.ScoreTEXTGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
        self.globals.ScoreTEXTGDGameLayerList.addAllList(self.globals.ScoreTEXTGDInstanceGDGameLayerList)
        size = self.globals.ScoreNUMGDInstanceGDGameLayerList.size()
        for index in range(0, size):
            gameLayer = self.globals.ScoreNUMGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
        self.globals.ScoreNUMGDGameLayerList.addAllList(self.globals.ScoreNUMGDInstanceGDGameLayerList)
        size = self.globals.CountGDInstanceGDGameLayerList.size()
        for index in range(0, size):
            gameLayer = self.globals.CountGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
        self.globals.CountGDGameLayerList.addAllList(self.globals.CountGDInstanceGDGameLayerList)
        size = self.globals.BombTextNUMGDInstanceGDGameLayerList.size()
        for index in range(0, size):
            gameLayer = self.globals.BombTextNUMGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
        self.globals.BombTextNUMGDGameLayerList.addAllList(self.globals.BombTextNUMGDInstanceGDGameLayerList)
        self.builder.build()
        self.logUtil.putF("This layout should not be the highscore layout", self, self.commonStrings.PROCESS)
        self.globals.highscoreSubmissionComplete = False
        self.clear = False
    

    def reset(self) -&gt; None:
        from org.allbinary.game.layer.form.GDFormInputProcessor import GDFormInputProcessor
        self.clear = True
        GDFormInputProcessor.getInstance().reset()
        self.globals.Invader1GDGameLayerList.clear()
        self.globals.Invader1CacheGDGameLayerList.clear()
        self.globals.Invader2GDGameLayerList.clear()
        self.globals.Invader2CacheGDGameLayerList.clear()
        self.globals.Invader3GDGameLayerList.clear()
        self.globals.Invader3CacheGDGameLayerList.clear()
        self.globals.ShipGDGameLayerList.clear()
        self.globals.ShipCacheGDGameLayerList.clear()
        self.globals.BackgroundGDGameLayerList.clear()
        self.globals.BackgroundCacheGDGameLayerList.clear()
        self.globals.BulletGDGameLayerList.clear()
        self.globals.BulletCacheGDGameLayerList.clear()
        self.globals.LeftGDGameLayerList.clear()
        self.globals.LeftCacheGDGameLayerList.clear()
        self.globals.RightGDGameLayerList.clear()
        self.globals.RightCacheGDGameLayerList.clear()
        self.globals.FireGDGameLayerList.clear()
        self.globals.FireCacheGDGameLayerList.clear()
        self.globals.ScoreTEXTGDGameLayerList.clear()
        self.globals.ScoreTEXTRectangleList.clear()
        self.globals.ScoreTEXTCacheGDGameLayerList.clear()
        self.globals.ScoreNUMGDGameLayerList.clear()
        self.globals.ScoreNUMRectangleList.clear()
        self.globals.ScoreNUMCacheGDGameLayerList.clear()
        self.globals.UFOGDGameLayerList.clear()
        self.globals.UFOCacheGDGameLayerList.clear()
        self.globals.BombGDGameLayerList.clear()
        self.globals.BombCacheGDGameLayerList.clear()
        self.globals.CountGDGameLayerList.clear()
        self.globals.CountRectangleList.clear()
        self.globals.CountCacheGDGameLayerList.clear()
        self.globals.BombTextNUMGDGameLayerList.clear()
        self.globals.BombTextNUMRectangleList.clear()
        self.globals.BombTextNUMCacheGDGameLayerList.clear()
        self.globals.BaseGDGameLayerList.clear()
        self.globals.BaseCacheGDGameLayerList.clear()
        self.gdNodes.clear()
    

    def getGlobals(self) -&gt; GDSceneGlobals:
        return self.globals
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.input.event.RawKeyEventHandler import RawKeyEventHandler
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.form.GDFormInputProcessor import GDFormInputProcessor
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layout.GDNodes import GDNodes
# from org.allbinary.game.layout.GDNodeUtil import GDNodeUtil
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil
# from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
# from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler import MovedMotionGesturesHandler
# from org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler import ScrolledMotionGesturesHandler
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
# from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GDGlobalsSpecialAnimation import GDGlobalsSpecialAnimation


def _GD0SpecialAnimation_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0SpecialAnimation, "instance", _GD0SpecialAnimation_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>#layoutName=Title
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.canvas.GDSpecialAnimation import GDSpecialAnimation


#Layout name=Title
@java_inherited_overloads
class GD1SpecialAnimation(GDSpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("nullUtil", None)
        vars(self).setdefault("arrayUtil", None)
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("rectangleCollisionUtil", None)
        vars(self).setdefault("gameTickTimeDelayHelper", None)
        vars(self).setdefault("gdNodeStatsFactory", None)
        vars(self).setdefault("stringBuilder", None)
        vars(self).setdefault("gdNodes", None)
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("gdExtensionGDNodes", None)
        vars(self).setdefault("gdGlobalsSpecialAnimation", None)
        vars(self).setdefault("globals", None)
        vars(self).setdefault("builder", None)
        vars(self).setdefault("touchMotionGestureFactory", None)
        vars(self).setdefault("clear", False)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.game.layout.GDNodeUtil import GDNodeUtil
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
        from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.rectangleCollisionUtil: RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        self.gameTickTimeDelayHelper: GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        self.gdNodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
        self.stringBuilder: StringMaker = StringMaker()
        self.gdNodes: GDNodes = GDNodeUtil.getInstance().getOrCreateInstance(1)
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.gdGlobalsSpecialAnimation: GDGlobalsSpecialAnimation = GDGlobalsSpecialAnimation.getInstance()
        if "globals" not in vars(self): self.globals: GD1SpecialAnimationGlobals = None
        if "builder" not in vars(self): self.builder: GD1SpecialAnimationBuilder = None
        self.touchMotionGestureFactory: TouchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        self.clear: bool = False
    

    # throws Exception
    @staticmethod
    def getInstance_j2(abCanvas: MyCanvas, allBinaryGameLayerManager: AllBinaryGameLayerManager) -&gt; GD1SpecialAnimation:
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
        from org.allbinary.logic.NullUtil import NullUtil
        abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
        abToGBUtil.abCanvas = abCanvas
        abToGBUtil.allBinaryGameLayerManager = allBinaryGameLayerManager
        if GD1SpecialAnimation.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1SpecialAnimation.instance = GD1SpecialAnimation()
        else:
            myInstance: GD1SpecialAnimation = GD1SpecialAnimation.instance
            myInstance.reinitInstances()
        return GD1SpecialAnimation.instance
    

    @staticmethod
    def getInstance_j0() -&gt; GD1SpecialAnimation:
        return GD1SpecialAnimation.instance

    @staticmethod
    def getInstance(*args):
        return getattr(GD1SpecialAnimation, "getInstance_j" + str(len(args)))(*args)
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
        from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory
        from org.allbinary.game.canvas.GD1SpecialAnimationBuilder import GD1SpecialAnimationBuilder
        from org.allbinary.game.layout.GDConfig import GDConfig
        super().__init__()
        __class__._init_fields(self)
        self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        scale: float = GD1LayoutUtil.getInstance().scale
        scaleLayout: int = 1
        scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        self.gdNodeStatsFactory.reset()
        self.globals = GD1SpecialAnimationGlobals.getInstanceOrCreate()
        GD1GDObjectsFactory.getInstanceOrCreate()
        self.builder = GD1SpecialAnimationBuilder()
        self.gdNodeStatsFactory.log(self.stringBuilder, self)
        self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    

    # throws Exception
    def processMotionEvents(self) -&gt; None:
        from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
        from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
        from org.allbinary.util.BasicArrayList import BasicArrayList
        motionEventList: BasicArrayList = self.globals.motionEventListOfList[self.globals.processingMotionEventListIndex]
        motionEventSize: int = motionEventList.size()
        motionGestureEvent: MotionGestureEvent = None
        motionGestureInput: MotionGestureInput = None
        pressedAlready: bool = False
        index = 0
        while index &lt; motionEventSize:
            motionGestureEvent = motionEventList.get(index)
            motionGestureInput = motionGestureEvent.getMotionGesture()
            if motionGestureInput is self.touchMotionGestureFactory.PRESSED:
                self.globals.lastMotionGestureInput = motionGestureInput
                pressedAlready = True
            elif motionGestureInput is self.touchMotionGestureFactory.RELEASED:
                if pressedAlready:
                    motionEventSize = index
                    break
                self.globals.lastMotionGestureInput = motionGestureInput
            self.globals.lastPointGDNode.processMotion(motionGestureEvent, self.globals.lastMotionGestureInput)
            self.globals.mouseButtonGDNode_22392.processMotion(motionGestureEvent, self.globals.lastMotionGestureInput)
            if motionGestureInput is self.touchMotionGestureFactory.RELEASED:
                self.globals.mouseButtonGDNode_22392.processReleased()
            index += 1
        for index in range(0, motionEventSize):
            motionEventList.removeAt(0)
        scrollingMotionEventList: BasicArrayList = self.globals.scrollingMotionEventListOfList[self.globals.processingMotionEventListIndex]
        motionEventSize = scrollingMotionEventList.size()
        pressedAlready = False
        index = 0
        while index &lt; motionEventSize:
            motionGestureEvent = scrollingMotionEventList.get(index)
            motionGestureInput = motionGestureEvent.getMotionGesture()
            if motionGestureInput is self.touchMotionGestureFactory.PRESSED:
                self.globals.lastMotionGestureInput = motionGestureInput
                pressedAlready = True
            elif motionGestureInput is self.touchMotionGestureFactory.RELEASED:
                if pressedAlready:
                    motionEventSize = index
                    break
                self.globals.lastScrollingMotionGestureInput = motionGestureInput
            index += 1
        for index in range(0, motionEventSize):
            scrollingMotionEventList.removeAt(0)
    

    def process(self) -&gt; None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        try:
            self.gdUtil.globalsGameTickTimeDelayHelper.loop()
            if self.globals.processingMotionEventListIndex == 0:
                self.globals.processingMotionEventListIndex = 1
                self.globals.inUseMotionEventListIndex = 0
            else:
                self.globals.processingMotionEventListIndex = 0
                self.globals.inUseMotionEventListIndex = 1
            if self.globals.processingScrollingMotionEventListIndex == 0:
                self.globals.processingScrollingMotionEventListIndex = 1
                self.globals.inUseScrollingMotionEventListIndex = 0
            else:
                self.globals.processingScrollingMotionEventListIndex = 0
                self.globals.inUseScrollingMotionEventListIndex = 1
            self.processMotionEvents()
            self.gdNodes.process()
            self.gdGlobalsSpecialAnimation.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_22250].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_22387].process()
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_22424].process()
            size: int = 0
            if self.globals.BackgroundGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.BackgroundGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.BackgroundGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.TitleGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.TitleGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                    gameLayer = (self.globals.TitleGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.Instruction1GDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.Instruction1GDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.Instruction1GDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.Instruction2GDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.Instruction2GDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.Instruction2GDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            if self.globals.Instruction1bGDGameLayerList.objectArray is not self.nullUtil.NULL_OBJECT_ARRAY:
                size = self.globals.Instruction1bGDGameLayerList.size()
                gameLayer: GDGameLayer = None
                for index in range(0, size):
                    gameLayer = (self.globals.Instruction1bGDGameLayerList.get(index))
                    gameLayer.process(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            self.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime = self.gameTickTimeDelayHelper.startTime
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
    

    def paint(self, graphics: Graphics, x: int, y: int) -&gt; None:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil
        basicColorUtil: BasicColorSetUtil = BasicColorSetUtil.getInstance()
        basicColorUtil.setBasicColorP3(graphics, BasicColorFactory.getInstance().RED, int(BasicColorFactory.getInstance().RED))
        self.textObjectText1(x, y)
        self.textObjectText2(x, y)
        self.textObjectText4(x, y)
        self.textObjectText5(x, y)
    

    def textObjectText1(self, x: int, y: int) -&gt; None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.Rectangle import Rectangle
        TitleSize: int = self.globals.TitleRectangleList.size()
        if TitleSize != 0:
            TitleGDGameLayer: GDGameLayer = self.globals.TitleGDGameLayerList.get(0)
            TitleGDobject: Title = TitleGDGameLayer.gdObject
            TitleX: int = x + TitleGDobject.xP
            TitleY: int = y + TitleGDobject.yP
            TitleRectangle: Rectangle = Rectangle(self.pointFactory.createXY(TitleX, TitleY), TitleGDobject.Width(self.globals.graphics), TitleGDobject.Height(self.globals.graphics))
            self.globals.TitleRectangleList.add(TitleRectangle)
    

    def textObjectText2(self, x: int, y: int) -&gt; None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.Rectangle import Rectangle
        Instruction2Size: int = self.globals.Instruction2RectangleList.size()
        if Instruction2Size != 0:
            Instruction2GDGameLayer: GDGameLayer = self.globals.Instruction2GDGameLayerList.get(0)
            Instruction2GDobject: Instruction2 = Instruction2GDGameLayer.gdObject
            Instruction2X: int = x + Instruction2GDobject.xP
            Instruction2Y: int = y + Instruction2GDobject.yP
            Instruction2Rectangle: Rectangle = Rectangle(self.pointFactory.createXY(Instruction2X, Instruction2Y), Instruction2GDobject.Width(self.globals.graphics), Instruction2GDobject.Height(self.globals.graphics))
            self.globals.Instruction2RectangleList.add(Instruction2Rectangle)
    

    def textObjectText4(self, x: int, y: int) -&gt; None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.Rectangle import Rectangle
        Instruction1Size: int = self.globals.Instruction1RectangleList.size()
        if Instruction1Size != 0:
            Instruction1GDGameLayer: GDGameLayer = self.globals.Instruction1GDGameLayerList.get(0)
            Instruction1GDobject: Instruction1 = Instruction1GDGameLayer.gdObject
            Instruction1X: int = x + Instruction1GDobject.xP
            Instruction1Y: int = y + Instruction1GDobject.yP
            Instruction1Rectangle: Rectangle = Rectangle(self.pointFactory.createXY(Instruction1X, Instruction1Y), Instruction1GDobject.Width(self.globals.graphics), Instruction1GDobject.Height(self.globals.graphics))
            self.globals.Instruction1RectangleList.add(Instruction1Rectangle)
    

    def textObjectText5(self, x: int, y: int) -&gt; None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.graphics.Rectangle import Rectangle
        Instruction1bSize: int = self.globals.Instruction1bRectangleList.size()
        if Instruction1bSize != 0:
            Instruction1bGDGameLayer: GDGameLayer = self.globals.Instruction1bGDGameLayerList.get(0)
            Instruction1bGDobject: Instruction1b = Instruction1bGDGameLayer.gdObject
            Instruction1bX: int = x + Instruction1bGDobject.xP
            Instruction1bY: int = y + Instruction1bGDobject.yP
            Instruction1bRectangle: Rectangle = Rectangle(self.pointFactory.createXY(Instruction1bX, Instruction1bY), Instruction1bGDobject.Width(self.globals.graphics), Instruction1bGDobject.Height(self.globals.graphics))
            self.globals.Instruction1bRectangleList.add(Instruction1bRectangle)
    

    def open(self) -&gt; None:
        from org.allbinary.game.layer.form.GDFormInputProcessor import GDFormInputProcessor
        from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
        from org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler import MovedMotionGesturesHandler
        from org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler import ScrolledMotionGesturesHandler
        BasicMotionGesturesHandler.getInstance().addListenerInterface(self.globals.eventListenerInterfaceLastPoint)
        MovedMotionGesturesHandler.getInstance().addListenerInterface(self.globals.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance().addListenerInterface(self.globals.eventListenerInterfaceLastPoint)
        GDFormInputProcessor.getInstance().open()
    

    def close(self) -&gt; None:
        from org.allbinary.game.layer.form.GDFormInputProcessor import GDFormInputProcessor
        from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
        from org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler import MovedMotionGesturesHandler
        from org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler import ScrolledMotionGesturesHandler
        from org.allbinary.util.BasicArrayList import BasicArrayList
        GDFormInputProcessor.getInstance().close()
        MovedMotionGesturesHandler.getInstance().removeListener(self.globals.eventListenerInterfaceLastPoint)
        BasicMotionGesturesHandler.getInstance().removeListener(self.globals.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance().removeListener(self.globals.eventListenerInterfaceLastPoint)
        motionEventListOfList: list[BasicArrayList] = self.globals.motionEventListOfList
        size: int = len(motionEventListOfList)
        for index in range(0, size):
            motionEventList: BasicArrayList = motionEventListOfList[index]
            motionEventList.clear()
        self.globals.lastMotionGestureInput = self.touchMotionGestureFactory.NO_MOTION
    

    # throws Exception
    def reinitInstances(self) -&gt; None:
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.clear):
            return
        self.globals.reset()
        abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
        allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        size: int = 0
        gameLayer: GDGameLayer = None
        size = self.globals.BackgroundGDInstanceGDGameLayerList.size()
        for index in range(0, size):
            gameLayer = self.globals.BackgroundGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
        self.globals.BackgroundGDGameLayerList.addAllList(self.globals.BackgroundGDInstanceGDGameLayerList)
        size = self.globals.TitleGDInstanceGDGameLayerList.size()
        for index in range(0, size):
            gameLayer = self.globals.TitleGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
        self.globals.TitleGDGameLayerList.addAllList(self.globals.TitleGDInstanceGDGameLayerList)
        size = self.globals.Instruction1GDInstanceGDGameLayerList.size()
        for index in range(0, size):
            gameLayer = self.globals.Instruction1GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
        self.globals.Instruction1GDGameLayerList.addAllList(self.globals.Instruction1GDInstanceGDGameLayerList)
        size = self.globals.Instruction2GDInstanceGDGameLayerList.size()
        for index in range(0, size):
            gameLayer = self.globals.Instruction2GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
        self.globals.Instruction2GDGameLayerList.addAllList(self.globals.Instruction2GDInstanceGDGameLayerList)
        size = self.globals.Instruction1bGDInstanceGDGameLayerList.size()
        for index in range(0, size):
            gameLayer = self.globals.Instruction1bGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
        self.globals.Instruction1bGDGameLayerList.addAllList(self.globals.Instruction1bGDInstanceGDGameLayerList)
        self.builder.build()
        self.logUtil.putF("This layout should not be the highscore layout", self, self.commonStrings.PROCESS)
        self.globals.highscoreSubmissionComplete = False
        self.clear = False
    

    def reset(self) -&gt; None:
        from org.allbinary.game.layer.form.GDFormInputProcessor import GDFormInputProcessor
        self.clear = True
        GDFormInputProcessor.getInstance().reset()
        self.globals.BackgroundGDGameLayerList.clear()
        self.globals.BackgroundCacheGDGameLayerList.clear()
        self.globals.TitleGDGameLayerList.clear()
        self.globals.TitleRectangleList.clear()
        self.globals.TitleCacheGDGameLayerList.clear()
        self.globals.Instruction1GDGameLayerList.clear()
        self.globals.Instruction1RectangleList.clear()
        self.globals.Instruction1CacheGDGameLayerList.clear()
        self.globals.Instruction2GDGameLayerList.clear()
        self.globals.Instruction2RectangleList.clear()
        self.globals.Instruction2CacheGDGameLayerList.clear()
        self.globals.Instruction1bGDGameLayerList.clear()
        self.globals.Instruction1bRectangleList.clear()
        self.globals.Instruction1bCacheGDGameLayerList.clear()
        self.gdNodes.clear()
    

    def getGlobals(self) -&gt; GDSceneGlobals:
        return self.globals
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.input.event.RawKeyEventHandler import RawKeyEventHandler
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.form.GDFormInputProcessor import GDFormInputProcessor
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layout.GDNodes import GDNodes
# from org.allbinary.game.layout.GDNodeUtil import GDNodeUtil
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil
# from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
# from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler import MovedMotionGesturesHandler
# from org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler import ScrolledMotionGesturesHandler
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
# from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GDGlobalsSpecialAnimation import GDGlobalsSpecialAnimation


def _GD1SpecialAnimation_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1SpecialAnimation, "instance", _GD1SpecialAnimation_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
