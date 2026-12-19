<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation
extends GDSpecialAnimation

const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = " "
const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation"
var nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var rectangleCollisionUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var gameTickTimeDelayHelper_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var stringBuilder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var gdGlobalsSpecialAnimation_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = false
static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = false
static func jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation():
    if jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation():
    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = NullUtil.getInstance_0()
    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = ArrayUtil.getInstance_0()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = PointFactory.getInstance_0()
    self.rectangleCollisionUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = RectangleCollisionUtil.getInstance_0()
    self.gameTickTimeDelayHelper_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GameTickTimeDelayHelperFactory.getInstance_0()
    self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDNodeStatsFactory.getInstance_0()
    self.stringBuilder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = StringMaker.new().jinit_StringMaker_0()
    self.gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDNodeUtil.getInstance_0().getOrCreateInstance_1(0)
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDUtil.getInstance_0()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDExtensionGDNodes.getInstance_0()
    self.gdGlobalsSpecialAnimation_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDGlobalsSpecialAnimation.getInstance_0()
    self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = TouchMotionGestureFactory.getInstance_0()
    return self

static func getInstance_2(abCanvas, allBinaryGameLayerManager):
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
    var abToGBUtil = ABToGBUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    abToGBUtil.abCanvas = abCanvas
    abToGBUtil.allBinaryGameLayerManager = allBinaryGameLayerManager
    if J.jsame(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        var myInstance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance
        myInstance.reinitInstances_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance

func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
    super.jinit_GDSpecialAnimation_0()
    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scaleLayout = 1
    var scaleTouchButtons = 1.0
    self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.reset_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstanceOrCreate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstanceOrCreate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.log_2(self.stringBuilder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processMotionEvents_0():
    var motionEventList = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.motionEventListOfList[self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex]
    var motionEventSize = motionEventList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var motionGestureEvent = null
    var motionGestureInput = null
    var pressedAlready = false
    if true:
        var index = 0
        while (index &lt; motionEventSize):
            motionGestureEvent = motionEventList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            motionGestureInput = motionGestureEvent.getMotionGesture_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.PRESSED):
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            elif J.jsame(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.RELEASED):
                if pressedAlready:
                    motionEventSize = index
                    break
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = motionGestureInput
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastPointGDNode.processMotion_2(motionGestureEvent, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>.processMotion_2(motionGestureEvent, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.RELEASED):
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>.processReleased_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; motionEventSize):
            motionEventList.removeAt_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var scrollingMotionEventList = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.scrollingMotionEventListOfList[self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex]
    motionEventSize = scrollingMotionEventList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    pressedAlready = false
    if true:
        var index = 0
        while (index &lt; motionEventSize):
            motionGestureEvent = scrollingMotionEventList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            motionGestureInput = motionGestureEvent.getMotionGesture_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.PRESSED):
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            elif J.jsame(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.RELEASED):
                if pressedAlready:
                    motionEventSize = index
                    break
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastScrollingMotionGestureInput = motionGestureInput
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; motionEventSize):
            scrollingMotionEventList.removeAt_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func process_0():
    while true:
        self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.loop_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex == 0):
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex = 1
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseMotionEventListIndex = 0
        else:
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex = 0
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseMotionEventListIndex = 1
        if (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingScrollingMotionEventListIndex == 0):
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingScrollingMotionEventListIndex = 1
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseScrollingMotionEventListIndex = 0
        else:
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingScrollingMotionEventListIndex = 0
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseScrollingMotionEventListIndex = 1
        processMotionEvents_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gdGlobalsSpecialAnimation_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[3]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[201]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[203]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[213]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[224]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[361]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[371]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[381]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[391]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[401]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[411]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[412]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[463]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[464]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[472]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[480]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[497]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[498]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[521]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[540]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[555]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[565]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[566]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[580]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[599]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[600]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[613]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[627]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[650]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[651]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[661]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[662]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[667]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[669]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[677]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[678]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = 0
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            var removeList = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 0
                while (index &lt; size):
                    if self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.destroyOutsideBehavior.process_3(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList, index, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics):
                        removeList.add_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.get_1(index))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gdGameLayer = null
            if true:
                var index = 0
                while (index &lt; removeList.size_0()):
                    gdGameLayer = removeList.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gdGameLayer.setDestroyed_1(true)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            var removeList = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 0
                while (index &lt; size):
                    if self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.destroyOutsideBehavior.process_3(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList, index, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics):
                        removeList.add_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.get_1(index))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gdGameLayer = null
            if true:
                var index = 0
                while (index &lt; removeList.size_0()):
                    gdGameLayer = removeList.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gdGameLayer.setDestroyed_1(true)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.lastStartTime = self.gameTickTimeDelayHelper_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.startTime
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_3(graphics, x, y):
    var basicColorUtil = BasicColorSetUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    basicColorUtil.setBasicColorP3_3(graphics, BasicColorFactory.getInstance_0().RED, J.d_intValue_0(BasicColorFactory.getInstance_0().RED))
    if JThrowable.any_pending and JThrowable.pending != null: return
    textObjectText5_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    textObjectText6_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    textObjectText7_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    textObjectText8_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return

func textObjectText5_2(x, y):
    var </xsl:text><xsl:value-of select="$name13"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (</xsl:text><xsl:value-of select="$name13"/><xsl:text>Size != 0):
        var </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$name13"/><xsl:text>X = (((int(x + </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDobject.xP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name13"/><xsl:text>Y = (((int(y + </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDobject.yP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.createXY_2(</xsl:text><xsl:value-of select="$name13"/><xsl:text>X, </xsl:text><xsl:value-of select="$name13"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDobject.Width_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDobject.Height_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList.add_1(</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func textObjectText6_2(x, y):
    var </xsl:text><xsl:value-of select="$name10"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (</xsl:text><xsl:value-of select="$name10"/><xsl:text>Size != 0):
        var </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$name10"/><xsl:text>X = (((int(x + </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject.xP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name10"/><xsl:text>Y = (((int(y + </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject.yP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.createXY_2(</xsl:text><xsl:value-of select="$name10"/><xsl:text>X, </xsl:text><xsl:value-of select="$name10"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject.Width_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject.Height_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList.add_1(</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func textObjectText7_2(x, y):
    var </xsl:text><xsl:value-of select="$name9"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (</xsl:text><xsl:value-of select="$name9"/><xsl:text>Size != 0):
        var </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$name9"/><xsl:text>X = (((int(x + </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject.xP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name9"/><xsl:text>Y = (((int(y + </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject.yP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.createXY_2(</xsl:text><xsl:value-of select="$name9"/><xsl:text>X, </xsl:text><xsl:value-of select="$name9"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject.Width_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject.Height_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList.add_1(</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func textObjectText8_2(x, y):
    var </xsl:text><xsl:value-of select="$name14"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (</xsl:text><xsl:value-of select="$name14"/><xsl:text>Size != 0):
        var </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$name14"/><xsl:text>X = (((int(x + </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject.xP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name14"/><xsl:text>Y = (((int(y + </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject.yP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.createXY_2(</xsl:text><xsl:value-of select="$name14"/><xsl:text>X, </xsl:text><xsl:value-of select="$name14"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject.Width_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject.Height_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList.add_1(</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func open_0():
    BasicMotionGesturesHandler.getInstance_0().addListenerInterface_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
    if JThrowable.any_pending and JThrowable.pending != null: return
    MovedMotionGesturesHandler.getInstance_0().addListenerInterface_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
    if JThrowable.any_pending and JThrowable.pending != null: return
    ScrolledMotionGesturesHandler.getInstance_0().addListenerInterface_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
    if JThrowable.any_pending and JThrowable.pending != null: return
    GDFormInputProcessor.getInstance_0().open_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func close_0():
    GDFormInputProcessor.getInstance_0().close_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    MovedMotionGesturesHandler.getInstance_0().removeListener_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicMotionGesturesHandler.getInstance_0().removeListener_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
    if JThrowable.any_pending and JThrowable.pending != null: return
    ScrolledMotionGesturesHandler.getInstance_0().removeListener_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var motionEventListOfList = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.motionEventListOfList
    var size = J.jlen(motionEventListOfList)
    if true:
        var index = 0
        while (index &lt; size):
            var motionEventList = motionEventListOfList[index]
            motionEventList.clear_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NO_MOTION

func reinitInstances_0():
    if (not self.clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation):
        return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.reset_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var abToGBUtil = ABToGBUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
    var size = 0
    var gameLayer = null
    size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; size):
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.gdObject.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
            allBinaryGameLayerManager.insert_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.addAllList_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; size):
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.gdObject.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
            allBinaryGameLayerManager.insert_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.addAllList_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; size):
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.gdObject.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
            allBinaryGameLayerManager.insert_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.addAllList_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; size):
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.gdObject.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
            allBinaryGameLayerManager.insert_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.addAllList_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; size):
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.gdObject.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
            allBinaryGameLayerManager.insert_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.addAllList_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; size):
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.gdObject.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
            allBinaryGameLayerManager.insert_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.addAllList_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; size):
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.gdObject.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
            allBinaryGameLayerManager.insert_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.addAllList_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDInstanceGDGameLayerList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; size):
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDInstanceGDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.gdObject.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
            allBinaryGameLayerManager.insert_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.addAllList_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDInstanceGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; size):
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.gdObject.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
            allBinaryGameLayerManager.insert_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.addAllList_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.build_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3("This layout should not be the highscore layout", self, self.commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.highscoreSubmissionComplete = false
    self.clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = false

func reset_0():
    self.clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = true
    GDFormInputProcessor.getInstance_0().reset_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getGlobals_0():
    return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation
extends GDSpecialAnimation

const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = " "
const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation"
var nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var rectangleCollisionUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var gameTickTimeDelayHelper_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var stringBuilder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var gdGlobalsSpecialAnimation_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = null
var clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = false
static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = false
static func jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation():
    if jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation():
    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = NullUtil.getInstance_0()
    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = ArrayUtil.getInstance_0()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = PointFactory.getInstance_0()
    self.rectangleCollisionUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = RectangleCollisionUtil.getInstance_0()
    self.gameTickTimeDelayHelper_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GameTickTimeDelayHelperFactory.getInstance_0()
    self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDNodeStatsFactory.getInstance_0()
    self.stringBuilder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = StringMaker.new().jinit_StringMaker_0()
    self.gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDNodeUtil.getInstance_0().getOrCreateInstance_1(1)
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDUtil.getInstance_0()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDExtensionGDNodes.getInstance_0()
    self.gdGlobalsSpecialAnimation_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GDGlobalsSpecialAnimation.getInstance_0()
    self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = TouchMotionGestureFactory.getInstance_0()
    return self

static func getInstance_2(abCanvas, allBinaryGameLayerManager):
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
    var abToGBUtil = ABToGBUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    abToGBUtil.abCanvas = abCanvas
    abToGBUtil.allBinaryGameLayerManager = allBinaryGameLayerManager
    if J.jsame(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        var myInstance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance
        myInstance.reinitInstances_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance

func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
    super.jinit_GDSpecialAnimation_0()
    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scaleLayout = 1
    var scaleTouchButtons = GDConfig.getInstance_0().getGameScale_3(1.0, 1.0, 1.0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.reset_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstanceOrCreate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstanceOrCreate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.log_2(self.stringBuilder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processMotionEvents_0():
    var motionEventList = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.motionEventListOfList[self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex]
    var motionEventSize = motionEventList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var motionGestureEvent = null
    var motionGestureInput = null
    var pressedAlready = false
    if true:
        var index = 0
        while (index &lt; motionEventSize):
            motionGestureEvent = motionEventList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            motionGestureInput = motionGestureEvent.getMotionGesture_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.PRESSED):
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            elif J.jsame(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.RELEASED):
                if pressedAlready:
                    motionEventSize = index
                    break
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = motionGestureInput
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastPointGDNode.processMotion_2(motionGestureEvent, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>.processMotion_2(motionGestureEvent, self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.RELEASED):
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>.processReleased_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; motionEventSize):
            motionEventList.removeAt_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var scrollingMotionEventList = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.scrollingMotionEventListOfList[self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex]
    motionEventSize = scrollingMotionEventList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    pressedAlready = false
    if true:
        var index = 0
        while (index &lt; motionEventSize):
            motionGestureEvent = scrollingMotionEventList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            motionGestureInput = motionGestureEvent.getMotionGesture_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.PRESSED):
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            elif J.jsame(motionGestureInput, self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.RELEASED):
                if pressedAlready:
                    motionEventSize = index
                    break
                self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastScrollingMotionGestureInput = motionGestureInput
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; motionEventSize):
            scrollingMotionEventList.removeAt_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func process_0():
    while true:
        self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.loop_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex == 0):
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex = 1
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseMotionEventListIndex = 0
        else:
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingMotionEventListIndex = 0
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseMotionEventListIndex = 1
        if (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingScrollingMotionEventListIndex == 0):
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingScrollingMotionEventListIndex = 1
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseScrollingMotionEventListIndex = 0
        else:
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processingScrollingMotionEventListIndex = 0
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.inUseScrollingMotionEventListIndex = 1
        processMotionEvents_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gdGlobalsSpecialAnimation_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[710]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[716]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = 0
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.objectArray, self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NULL_OBJECT_ARRAY):
            size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameLayer = null
            if true:
                var index = 0
                while (index &lt; size):
                    gameLayer = (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.get_1(index))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.process_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    gameLayer.animate_1(self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.timeDelta)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.globalsGameTickTimeDelayHelper.lastStartTime = self.gameTickTimeDelayHelper_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.startTime
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_3(graphics, x, y):
    var basicColorUtil = BasicColorSetUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    basicColorUtil.setBasicColorP3_3(graphics, BasicColorFactory.getInstance_0().RED, J.d_intValue_0(BasicColorFactory.getInstance_0().RED))
    if JThrowable.any_pending and JThrowable.pending != null: return
    textObjectText1_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    textObjectText2_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    textObjectText4_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    textObjectText5_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return

func textObjectText1_2(x, y):
    var </xsl:text><xsl:value-of select="$name1"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (</xsl:text><xsl:value-of select="$name1"/><xsl:text>Size != 0):
        var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$name1"/><xsl:text>X = (((int(x + </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDobject.xP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name1"/><xsl:text>Y = (((int(y + </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDobject.yP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.createXY_2(</xsl:text><xsl:value-of select="$name1"/><xsl:text>X, </xsl:text><xsl:value-of select="$name1"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDobject.Width_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDobject.Height_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList.add_1(</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func textObjectText2_2(x, y):
    var </xsl:text><xsl:value-of select="$name3"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (</xsl:text><xsl:value-of select="$name3"/><xsl:text>Size != 0):
        var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$name3"/><xsl:text>X = (((int(x + </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject.xP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name3"/><xsl:text>Y = (((int(y + </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject.yP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.createXY_2(</xsl:text><xsl:value-of select="$name3"/><xsl:text>X, </xsl:text><xsl:value-of select="$name3"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject.Width_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject.Height_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList.add_1(</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func textObjectText4_2(x, y):
    var </xsl:text><xsl:value-of select="$name2"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (</xsl:text><xsl:value-of select="$name2"/><xsl:text>Size != 0):
        var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$name2"/><xsl:text>X = (((int(x + </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject.xP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name2"/><xsl:text>Y = (((int(y + </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject.yP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.createXY_2(</xsl:text><xsl:value-of select="$name2"/><xsl:text>X, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject.Width_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject.Height_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList.add_1(</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func textObjectText5_2(x, y):
    var </xsl:text><xsl:value-of select="$name4"/><xsl:text>Size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (</xsl:text><xsl:value-of select="$name4"/><xsl:text>Size != 0):
        var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayer.gdObject
        var </xsl:text><xsl:value-of select="$name4"/><xsl:text>X = (((int(x + </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject.xP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name4"/><xsl:text>Y = (((int(y + </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject.yP) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
        var </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = Rectangle.new().jinit_Rectangle_3(self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.createXY_2(</xsl:text><xsl:value-of select="$name4"/><xsl:text>X, </xsl:text><xsl:value-of select="$name4"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject.Width_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics), </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject.Height_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.graphics))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList.add_1(</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func open_0():
    BasicMotionGesturesHandler.getInstance_0().addListenerInterface_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
    if JThrowable.any_pending and JThrowable.pending != null: return
    MovedMotionGesturesHandler.getInstance_0().addListenerInterface_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
    if JThrowable.any_pending and JThrowable.pending != null: return
    ScrolledMotionGesturesHandler.getInstance_0().addListenerInterface_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
    if JThrowable.any_pending and JThrowable.pending != null: return
    GDFormInputProcessor.getInstance_0().open_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func close_0():
    GDFormInputProcessor.getInstance_0().close_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    MovedMotionGesturesHandler.getInstance_0().removeListener_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicMotionGesturesHandler.getInstance_0().removeListener_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
    if JThrowable.any_pending and JThrowable.pending != null: return
    ScrolledMotionGesturesHandler.getInstance_0().removeListener_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.eventListenerInterfaceLastPoint)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var motionEventListOfList = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.motionEventListOfList
    var size = J.jlen(motionEventListOfList)
    if true:
        var index = 0
        while (index &lt; size):
            var motionEventList = motionEventListOfList[index]
            motionEventList.clear_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.lastMotionGestureInput = self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.NO_MOTION

func reinitInstances_0():
    if (not self.clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation):
        return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.reset_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var abToGBUtil = ABToGBUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
    var size = 0
    var gameLayer = null
    size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; size):
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.gdObject.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
            allBinaryGameLayerManager.insert_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.addAllList_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; size):
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.gdObject.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
            allBinaryGameLayerManager.insert_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.addAllList_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; size):
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.gdObject.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
            allBinaryGameLayerManager.insert_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.addAllList_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; size):
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.gdObject.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
            allBinaryGameLayerManager.insert_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.addAllList_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    size = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index &lt; size):
            gameLayer = self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.gdObject.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
            allBinaryGameLayerManager.insert_1(gameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.addAllList_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.builder_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.build_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3("This layout should not be the highscore layout", self, self.commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.highscoreSubmissionComplete = false
    self.clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = false

func reset_0():
    self.clear_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = true
    GDFormInputProcessor.getInstance_0().reset_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gdNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getGlobals_0():
    return self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[2]/name"/>
<xsl:variable name="name2" select="$scene/objects[3]/name"/>
<xsl:variable name="name3" select="$scene/objects[4]/name"/>
<xsl:variable name="name4" select="$scene/objects[5]/name"/>
<xsl:variable name="name5" select="$scene/objects[6]/name"/>
<xsl:variable name="name6" select="$scene/objects[7]/name"/>
<xsl:variable name="name7" select="$scene/objects[8]/name"/>
<xsl:variable name="name8" select="$scene/objects[9]/name"/>
<xsl:variable name="name9" select="$scene/objects[10]/name"/>
<xsl:variable name="name10" select="$scene/objects[11]/name"/>
<xsl:variable name="name11" select="$scene/objects[12]/name"/>
<xsl:variable name="name12" select="$scene/objects[13]/name"/>
<xsl:variable name="name13" select="$scene/objects[14]/name"/>
<xsl:variable name="name14" select="$scene/objects[15]/name"/>
<xsl:variable name="name15" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
