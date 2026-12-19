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
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD0SpecialAnimationExternalConditionGDNodes
extends SpecialAnimation

const jinterfaces_GD0SpecialAnimationExternalConditionGDNodes = " "
const jclassname_GD0SpecialAnimationExternalConditionGDNodes = "org.allbinary.game.canvas.GD0SpecialAnimationExternalConditionGDNodes"
var stringUtil_pGD0SpecialAnimationExternalConditionGDNodes = null
var nullUtil_pGD0SpecialAnimationExternalConditionGDNodes = null
var arrayUtil_pGD0SpecialAnimationExternalConditionGDNodes = null
var rectangleCollisionUtil_pGD0SpecialAnimationExternalConditionGDNodes = null
var basicColorUtil_pGD0SpecialAnimationExternalConditionGDNodes = null
var smallBasicColorCacheFactory_pGD0SpecialAnimationExternalConditionGDNodes = null
var touchScreenFactory_pGD0SpecialAnimationExternalConditionGDNodes = null
var touchMotionGestureFactory_pGD0SpecialAnimationExternalConditionGDNodes = null
var gameTickDisplayInfoSingleton_pGD0SpecialAnimationExternalConditionGDNodes = null
var gameTickTimeDelayHelper_pGD0SpecialAnimationExternalConditionGDNodes = null
var smallIntegerSingletonFactory_pGD0SpecialAnimationExternalConditionGDNodes = null
var groupLayerManagerListener_pGD0SpecialAnimationExternalConditionGDNodes = null
var gameGlobalsFactory_pGD0SpecialAnimationExternalConditionGDNodes = null
var gdNodes_pGD0SpecialAnimationExternalConditionGDNodes = null
var gdNodeStatsFactory_pGD0SpecialAnimationExternalConditionGDNodes = null
var gdUtil_pGD0SpecialAnimationExternalConditionGDNodes = null
var gameGlobals_pGD0SpecialAnimationExternalConditionGDNodes = null
var gdExtensionGDNodes_pGD0SpecialAnimationExternalConditionGDNodes = null
var globals_pGD0SpecialAnimationExternalConditionGDNodes = null
var gdObjectsFactory_pGD0SpecialAnimationExternalConditionGDNodes = null
var imageResources_pGD0SpecialAnimationExternalConditionGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD0SpecialAnimationExternalConditionGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD0SpecialAnimationExternalConditionGDNodes()
    instance = value
    return value

static var jclinitstate_GD0SpecialAnimationExternalConditionGDNodes = false
static func jclinit_GD0SpecialAnimationExternalConditionGDNodes():
    if jclinitstate_GD0SpecialAnimationExternalConditionGDNodes:
        return
    jclinitstate_GD0SpecialAnimationExternalConditionGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD0SpecialAnimationExternalConditionGDNodes():
    self.stringUtil_pGD0SpecialAnimationExternalConditionGDNodes = StringUtil.getInstance_0()
    self.nullUtil_pGD0SpecialAnimationExternalConditionGDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD0SpecialAnimationExternalConditionGDNodes = ArrayUtil.getInstance_0()
    self.rectangleCollisionUtil_pGD0SpecialAnimationExternalConditionGDNodes = RectangleCollisionUtil.getInstance_0()
    self.basicColorUtil_pGD0SpecialAnimationExternalConditionGDNodes = BasicColorUtil.getInstance_0()
    self.smallBasicColorCacheFactory_pGD0SpecialAnimationExternalConditionGDNodes = SmallBasicColorCacheFactory.getInstance_0()
    self.touchScreenFactory_pGD0SpecialAnimationExternalConditionGDNodes = TouchScreenFactory.getInstance_0()
    self.touchMotionGestureFactory_pGD0SpecialAnimationExternalConditionGDNodes = TouchMotionGestureFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD0SpecialAnimationExternalConditionGDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.gameTickTimeDelayHelper_pGD0SpecialAnimationExternalConditionGDNodes = GameTickTimeDelayHelperFactory.getInstance_0()
    self.smallIntegerSingletonFactory_pGD0SpecialAnimationExternalConditionGDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.groupLayerManagerListener_pGD0SpecialAnimationExternalConditionGDNodes = GroupLayerManagerListener.getInstance_0()
    self.gameGlobalsFactory_pGD0SpecialAnimationExternalConditionGDNodes = GameGlobalsFactory.getInstance_0()
    self.gdNodes_pGD0SpecialAnimationExternalConditionGDNodes = GDNodeUtil.getInstance_0().getOrCreateInstance_1(0)
    self.gdNodeStatsFactory_pGD0SpecialAnimationExternalConditionGDNodes = GDNodeStatsFactory.getInstance_0()
    self.gdUtil_pGD0SpecialAnimationExternalConditionGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD0SpecialAnimationExternalConditionGDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD0SpecialAnimationExternalConditionGDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD0SpecialAnimationExternalConditionGDNodes = GD0SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD0SpecialAnimationExternalConditionGDNodes = GD0GDObjectsFactory.getInstance_0()
    self.imageResources_pGD0SpecialAnimationExternalConditionGDNodes = GD0SpecialAnimationImageResources.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GD0SpecialAnimationExternalConditionGDNodes()
    if J.jsame(GD0SpecialAnimationExternalConditionGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD0SpecialAnimationExternalConditionGDNodes.instance = GD0SpecialAnimationExternalConditionGDNodes.new().jinit_GD0SpecialAnimationExternalConditionGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD0SpecialAnimationExternalConditionGDNodes.instance

func jinit_GD0SpecialAnimationExternalConditionGDNodes_0():
    jclinit_GD0SpecialAnimationExternalConditionGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD0SpecialAnimationExternalConditionGDNodes()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scale = GD0LayoutUtil.getInstance_0().scale
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scaleLayout = 1
        var scaleTouchButtons = 1.0
        self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD1SpecialAnimationExternalConditionGDNodes
extends SpecialAnimation

const jinterfaces_GD1SpecialAnimationExternalConditionGDNodes = " "
const jclassname_GD1SpecialAnimationExternalConditionGDNodes = "org.allbinary.game.canvas.GD1SpecialAnimationExternalConditionGDNodes"
var stringUtil_pGD1SpecialAnimationExternalConditionGDNodes = null
var nullUtil_pGD1SpecialAnimationExternalConditionGDNodes = null
var arrayUtil_pGD1SpecialAnimationExternalConditionGDNodes = null
var rectangleCollisionUtil_pGD1SpecialAnimationExternalConditionGDNodes = null
var basicColorUtil_pGD1SpecialAnimationExternalConditionGDNodes = null
var smallBasicColorCacheFactory_pGD1SpecialAnimationExternalConditionGDNodes = null
var touchScreenFactory_pGD1SpecialAnimationExternalConditionGDNodes = null
var touchMotionGestureFactory_pGD1SpecialAnimationExternalConditionGDNodes = null
var gameTickDisplayInfoSingleton_pGD1SpecialAnimationExternalConditionGDNodes = null
var gameTickTimeDelayHelper_pGD1SpecialAnimationExternalConditionGDNodes = null
var smallIntegerSingletonFactory_pGD1SpecialAnimationExternalConditionGDNodes = null
var groupLayerManagerListener_pGD1SpecialAnimationExternalConditionGDNodes = null
var gameGlobalsFactory_pGD1SpecialAnimationExternalConditionGDNodes = null
var gdNodes_pGD1SpecialAnimationExternalConditionGDNodes = null
var gdNodeStatsFactory_pGD1SpecialAnimationExternalConditionGDNodes = null
var gdUtil_pGD1SpecialAnimationExternalConditionGDNodes = null
var gameGlobals_pGD1SpecialAnimationExternalConditionGDNodes = null
var gdExtensionGDNodes_pGD1SpecialAnimationExternalConditionGDNodes = null
var globals_pGD1SpecialAnimationExternalConditionGDNodes = null
var gdObjectsFactory_pGD1SpecialAnimationExternalConditionGDNodes = null
var imageResources_pGD1SpecialAnimationExternalConditionGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD1SpecialAnimationExternalConditionGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD1SpecialAnimationExternalConditionGDNodes()
    instance = value
    return value

static var jclinitstate_GD1SpecialAnimationExternalConditionGDNodes = false
static func jclinit_GD1SpecialAnimationExternalConditionGDNodes():
    if jclinitstate_GD1SpecialAnimationExternalConditionGDNodes:
        return
    jclinitstate_GD1SpecialAnimationExternalConditionGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD1SpecialAnimationExternalConditionGDNodes():
    self.stringUtil_pGD1SpecialAnimationExternalConditionGDNodes = StringUtil.getInstance_0()
    self.nullUtil_pGD1SpecialAnimationExternalConditionGDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD1SpecialAnimationExternalConditionGDNodes = ArrayUtil.getInstance_0()
    self.rectangleCollisionUtil_pGD1SpecialAnimationExternalConditionGDNodes = RectangleCollisionUtil.getInstance_0()
    self.basicColorUtil_pGD1SpecialAnimationExternalConditionGDNodes = BasicColorUtil.getInstance_0()
    self.smallBasicColorCacheFactory_pGD1SpecialAnimationExternalConditionGDNodes = SmallBasicColorCacheFactory.getInstance_0()
    self.touchScreenFactory_pGD1SpecialAnimationExternalConditionGDNodes = TouchScreenFactory.getInstance_0()
    self.touchMotionGestureFactory_pGD1SpecialAnimationExternalConditionGDNodes = TouchMotionGestureFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD1SpecialAnimationExternalConditionGDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.gameTickTimeDelayHelper_pGD1SpecialAnimationExternalConditionGDNodes = GameTickTimeDelayHelperFactory.getInstance_0()
    self.smallIntegerSingletonFactory_pGD1SpecialAnimationExternalConditionGDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.groupLayerManagerListener_pGD1SpecialAnimationExternalConditionGDNodes = GroupLayerManagerListener.getInstance_0()
    self.gameGlobalsFactory_pGD1SpecialAnimationExternalConditionGDNodes = GameGlobalsFactory.getInstance_0()
    self.gdNodes_pGD1SpecialAnimationExternalConditionGDNodes = GDNodeUtil.getInstance_0().getOrCreateInstance_1(1)
    self.gdNodeStatsFactory_pGD1SpecialAnimationExternalConditionGDNodes = GDNodeStatsFactory.getInstance_0()
    self.gdUtil_pGD1SpecialAnimationExternalConditionGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD1SpecialAnimationExternalConditionGDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD1SpecialAnimationExternalConditionGDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD1SpecialAnimationExternalConditionGDNodes = GD1SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD1SpecialAnimationExternalConditionGDNodes = GD1GDObjectsFactory.getInstance_0()
    self.imageResources_pGD1SpecialAnimationExternalConditionGDNodes = GD1SpecialAnimationImageResources.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GD1SpecialAnimationExternalConditionGDNodes()
    if J.jsame(GD1SpecialAnimationExternalConditionGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD1SpecialAnimationExternalConditionGDNodes.instance = GD1SpecialAnimationExternalConditionGDNodes.new().jinit_GD1SpecialAnimationExternalConditionGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD1SpecialAnimationExternalConditionGDNodes.instance

func jinit_GD1SpecialAnimationExternalConditionGDNodes_0():
    jclinit_GD1SpecialAnimationExternalConditionGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD1SpecialAnimationExternalConditionGDNodes()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scale = GD1LayoutUtil.getInstance_0().scale
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scaleLayout = 1
        var scaleTouchButtons = GDConfig.getInstance_0().getGameScale_3(1.0, 1.0, 1.0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

</xsl:text>
</xsl:template>
</xsl:stylesheet>
