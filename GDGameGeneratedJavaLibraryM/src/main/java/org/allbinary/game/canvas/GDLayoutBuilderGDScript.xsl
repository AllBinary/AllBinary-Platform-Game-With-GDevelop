<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
extends SpecialAnimation

const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = " "
const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder"
var nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gameGlobalsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var objectStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gdGlobalsObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null

func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder():
    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = NullUtil.getInstance_0()
    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = ArrayUtil.getInstance_0()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = PointFactory.getInstance_0()
    self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = BasicColorUtil.getInstance_0()
    self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = SmallBasicColorCacheFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = SmallIntegerSingletonFactory.getInstance_0()
    self.gameGlobalsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GameGlobalsFactory.getInstance_0()
    self.objectStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDObjectStrings.getInstance_0()
    self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDNodeStatsFactory.getInstance_0()
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDUtil.getInstance_0()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
    self.gdGlobalsObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDGlobalsGDObjectsFactory.getInstance_0()
    self.gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance_0()
    return self

func createSpecialAnimationImageResources_0():
    while true:
        var jreturnN125001 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN125001
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources")), self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func createSpecialAnimationTouchImageResources_0():
    while true:
        var jreturnN125184 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN125184
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources")), self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func createSpecialAnimationGDResources_0():
    while true:
        var jreturnN125367 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN125367
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func createGlobalSpecialAnimationImageResources_0():
    while true:
        var jreturnN125541 = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN125541
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs("GDGlobalSpecialAnimationImageResources")), self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func createGlobalsSpecialAnimationGDResources_0():
    while true:
        var jreturnN125724 = GDGlobalsGDResources.getInstanceOrCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN125724
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_0():
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scaleLayout = 1
    var scaleTouchButtons = 1.0
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.commonStrings.START).append_1(":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: ").appendfloat_1(scale)), self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    pass
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.eventListenerInterfaceLastPoint = MouseBaseMotionGestureEventListener.jnew(self).jinit_MouseBaseMotionGestureEventListener_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.lastPointGDNode = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.JAnon1.jnew(self).jinit_GDNode_1(J.jint(-14489)).jfields_JAnon1()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.JAnon2.jnew(self).jinit_GDNode_1(J.jint(-19564)).jfields_JAnon2()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var externalEventNodes = null
    var externalLayoutNodes = null
    var externalActionNodes = null
    var externalConditionNodes = null
    var externalOtherEventNodes = null
    var externalObjectEventNodes = null
    var actionNodes = null
    var conditionNodes = null
    var otherEventNodes = null
    var objectEventNodes = null
    var nodeArray = self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray
    var size = J.jlen(nodeArray)
    var globalImageResources = createGlobalSpecialAnimationImageResources_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var imageResources = createSpecialAnimationImageResources_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var touchImageResources = createSpecialAnimationTouchImageResources_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var globalResources = createGlobalsSpecialAnimationGDResources_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var resources = createSpecialAnimationGDResources_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    externalEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    externalLayoutNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    externalActionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    externalConditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    externalOtherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    externalObjectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    actionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    conditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    otherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    objectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.getInstance_0().init_2(imageResources, resources)
        if JThrowable.any_pending and JThrowable.pending != null: break
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.getInstance_0().init_2(imageResources, resources)
        if JThrowable.any_pending and JThrowable.pending != null: break
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.getInstance_0().init_2(imageResources, resources)
        if JThrowable.any_pending and JThrowable.pending != null: break
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.getInstance_0().init_2(imageResources, resources)
        if JThrowable.any_pending and JThrowable.pending != null: break
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.getInstance_0().init_2(imageResources, resources)
        if JThrowable.any_pending and JThrowable.pending != null: break
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance.getInstance_0().init_2(imageResources, resources)
        if JThrowable.any_pending and JThrowable.pending != null: break
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance.getInstance_0().init_2(imageResources, resources)
        if JThrowable.any_pending and JThrowable.pending != null: break
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance.getInstance_0().init_2(imageResources, resources)
        if JThrowable.any_pending and JThrowable.pending != null: break
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance.getInstance_0().init_2(imageResources, resources)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    build_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func build_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scaleLayout = 1
        var scaleTouchButtons = 1.0
        var tempGameLayerUtil = TempGameLayerUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var nodeList19171 = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var nodeList20149 = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var nodeList20263 = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var nodeList20359 = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var nodeList20608 = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var nodeList20882 = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[465]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[473]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[481]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.anyKeyProcessorArray[0] == null):
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.anyKeyProcessorArray[0] = GameInputProcessor.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        GameInputProcessorUtil.init_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.inputProcessorArray)
        if JThrowable.any_pending and JThrowable.pending != null: break
        GameInputProcessorUtil.init_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.unmappedInputProcessorArray)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3("DepartScene - completed newCanvas is now false", self, self.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobalsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.newCanvas = false
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.eventListenerInterfaceLastPoint.initialized = true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return

class MouseBaseMotionGestureEventListener extends GDMotionGestureEventListener:
    const jinterfaces_MouseBaseMotionGestureEventListener = " "
    const jclassname_MouseBaseMotionGestureEventListener = "org.allbinary.game.canvas.MouseBaseMotionGestureEventListener"
    var jouter = null
    static func jnew(o):
        var r = MouseBaseMotionGestureEventListener.new()
        r.jouter = o
        return r
    var gameGlobalsFactory_pMouseBaseMotionGestureEventListener = null
    var globals_pMouseBaseMotionGestureEventListener = null
    
    func jfields_MouseBaseMotionGestureEventListener():
        self.gameGlobalsFactory_pMouseBaseMotionGestureEventListener = GameGlobalsFactory.getInstance_0()
        self.globals_pMouseBaseMotionGestureEventListener = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        return self
    
    func jinit_MouseBaseMotionGestureEventListener_0():
        super.jinit_GDMotionGestureEventListener_0()
        self.jfields_MouseBaseMotionGestureEventListener()
        return self
    
    func onMotionGestureEvent_1(motionGestureEvent):
        while true:
            if (not self.initialized):
                return
            self.gameGlobalsFactory_pMouseBaseMotionGestureEventListener.point = motionGestureEvent.getCurrentPoint_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.globals_pMouseBaseMotionGestureEventListener.motionEventListOfList[self.globals_pMouseBaseMotionGestureEventListener.inUseMotionEventListIndex].add_1(motionGestureEvent)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            var logUtil = LogUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func onScrolledMotionGestureEvent_1(motionGestureEvent):
        self.globals_pMouseBaseMotionGestureEventListener.scrollingMotionEventListOfList[self.globals_pMouseBaseMotionGestureEventListener.inUseScrollingMotionEventListIndex].add_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon1 extends GDNode:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        self.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        return self
    var touchMotionGestureFactory = null
    var gdUtil = null
    var gameGlobals = null
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        return true

class JAnon2 extends GDNode:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(o):
        var r = JAnon2.new()
        r.jouter = o
        return r
    func jfields_JAnon2():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        return self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
    
    func processReleased_0():
        return self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>].processReleased_0()

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
extends SpecialAnimation

const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = " "
const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder"
var nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gameGlobalsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var objectStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gdGlobalsObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null
var gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = null

func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder():
    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = NullUtil.getInstance_0()
    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = ArrayUtil.getInstance_0()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = PointFactory.getInstance_0()
    self.basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = BasicColorUtil.getInstance_0()
    self.smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = SmallBasicColorCacheFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = SmallIntegerSingletonFactory.getInstance_0()
    self.gameGlobalsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GameGlobalsFactory.getInstance_0()
    self.objectStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDObjectStrings.getInstance_0()
    self.gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDNodeStatsFactory.getInstance_0()
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDUtil.getInstance_0()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
    self.gdGlobalsObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GDGlobalsGDObjectsFactory.getInstance_0()
    self.gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance_0()
    return self

func createSpecialAnimationImageResources_0():
    while true:
        var jreturnN124157 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN124157
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources")), self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func createSpecialAnimationTouchImageResources_0():
    while true:
        var jreturnN124340 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN124340
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources")), self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func createSpecialAnimationGDResources_0():
    while true:
        var jreturnN124523 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN124523
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func createGlobalSpecialAnimationImageResources_0():
    while true:
        var jreturnN124697 = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN124697
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs("GDGlobalSpecialAnimationImageResources")), self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func createGlobalsSpecialAnimationGDResources_0():
    while true:
        var jreturnN124880 = GDGlobalsGDResources.getInstanceOrCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN124880
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_0():
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scaleLayout = 1
    var scaleTouchButtons = GDConfig.getInstance_0().getGameScale_3(1.0, 1.0, 1.0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.commonStrings.START).append_1(":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: ").appendfloat_1(scale)), self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    pass
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.eventListenerInterfaceLastPoint = MouseBaseMotionGestureEventListener.jnew(self).jinit_MouseBaseMotionGestureEventListener_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.lastPointGDNode = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.JAnon1.jnew(self).jinit_GDNode_1(J.jint(-21310)).jfields_JAnon1()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.JAnon2.jnew(self).jinit_GDNode_1(J.jint(-22392)).jfields_JAnon2()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var externalEventNodes = null
    var externalLayoutNodes = null
    var externalActionNodes = null
    var externalConditionNodes = null
    var externalOtherEventNodes = null
    var externalObjectEventNodes = null
    var actionNodes = null
    var conditionNodes = null
    var otherEventNodes = null
    var objectEventNodes = null
    var nodeArray = self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray
    var size = J.jlen(nodeArray)
    var globalImageResources = createGlobalSpecialAnimationImageResources_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var imageResources = createSpecialAnimationImageResources_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var touchImageResources = createSpecialAnimationTouchImageResources_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var globalResources = createGlobalsSpecialAnimationGDResources_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var resources = createSpecialAnimationGDResources_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    externalEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    externalLayoutNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    externalActionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    externalConditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    externalOtherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    externalObjectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    actionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    conditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    otherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    objectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.getInstance_0().init_2(imageResources, resources)
        if JThrowable.any_pending and JThrowable.pending != null: break
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.getInstance_0().init_2(imageResources, resources)
        if JThrowable.any_pending and JThrowable.pending != null: break
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.getInstance_0().init_2(imageResources, resources)
        if JThrowable.any_pending and JThrowable.pending != null: break
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.getInstance_0().init_2(imageResources, resources)
        if JThrowable.any_pending and JThrowable.pending != null: break
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.getInstance_0().init_2(imageResources, resources)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    build_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func build_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scaleLayout = 1
        var scaleTouchButtons = GDConfig.getInstance_0().getGameScale_3(1.0, 1.0, 1.0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var tempGameLayerUtil = TempGameLayerUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.nodeArray[self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[717]),2)) - 65536"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.anyKeyProcessorArray[0] == null):
            self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.anyKeyProcessorArray[0] = GameInputProcessor.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        GameInputProcessorUtil.init_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.inputProcessorArray)
        if JThrowable.any_pending and JThrowable.pending != null: break
        GameInputProcessorUtil.init_1(self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.unmappedInputProcessorArray)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3("DepartScene - completed newCanvas is now false", self, self.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobalsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.newCanvas = false
        self.globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.eventListenerInterfaceLastPoint.initialized = true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return

class MouseBaseMotionGestureEventListener extends GDMotionGestureEventListener:
    const jinterfaces_MouseBaseMotionGestureEventListener = " "
    const jclassname_MouseBaseMotionGestureEventListener = "org.allbinary.game.canvas.MouseBaseMotionGestureEventListener"
    var jouter = null
    static func jnew(o):
        var r = MouseBaseMotionGestureEventListener.new()
        r.jouter = o
        return r
    var gameGlobalsFactory_pMouseBaseMotionGestureEventListener = null
    var globals_pMouseBaseMotionGestureEventListener = null
    
    func jfields_MouseBaseMotionGestureEventListener():
        self.gameGlobalsFactory_pMouseBaseMotionGestureEventListener = GameGlobalsFactory.getInstance_0()
        self.globals_pMouseBaseMotionGestureEventListener = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance_0()
        return self
    
    func jinit_MouseBaseMotionGestureEventListener_0():
        super.jinit_GDMotionGestureEventListener_0()
        self.jfields_MouseBaseMotionGestureEventListener()
        return self
    
    func onMotionGestureEvent_1(motionGestureEvent):
        while true:
            if (not self.initialized):
                return
            self.gameGlobalsFactory_pMouseBaseMotionGestureEventListener.point = motionGestureEvent.getCurrentPoint_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.globals_pMouseBaseMotionGestureEventListener.motionEventListOfList[self.globals_pMouseBaseMotionGestureEventListener.inUseMotionEventListIndex].add_1(motionGestureEvent)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            var logUtil = LogUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func onScrolledMotionGestureEvent_1(motionGestureEvent):
        self.globals_pMouseBaseMotionGestureEventListener.scrollingMotionEventListOfList[self.globals_pMouseBaseMotionGestureEventListener.inUseScrollingMotionEventListIndex].add_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon1 extends GDNode:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        self.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        return self
    var touchMotionGestureFactory = null
    var gdUtil = null
    var gameGlobals = null
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        return true

class JAnon2 extends GDNode:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(o):
        var r = JAnon2.new()
        r.jouter = o
        return r
    func jfields_JAnon2():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        return self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
    
    func processReleased_0():
        return self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>].processReleased_0()

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
