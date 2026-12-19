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
class_name GD0SpecialAnimationExternalOtherEventGDNodes
extends SpecialAnimation

const jinterfaces_GD0SpecialAnimationExternalOtherEventGDNodes = " "
const jclassname_GD0SpecialAnimationExternalOtherEventGDNodes = "org.allbinary.game.canvas.GD0SpecialAnimationExternalOtherEventGDNodes"
var stringUtil_pGD0SpecialAnimationExternalOtherEventGDNodes = null
var nullUtil_pGD0SpecialAnimationExternalOtherEventGDNodes = null
var arrayUtil_pGD0SpecialAnimationExternalOtherEventGDNodes = null
var objectStrings_pGD0SpecialAnimationExternalOtherEventGDNodes = null
var gameTickDisplayInfoSingleton_pGD0SpecialAnimationExternalOtherEventGDNodes = null
var smallIntegerSingletonFactory_pGD0SpecialAnimationExternalOtherEventGDNodes = null
var gdUtil_pGD0SpecialAnimationExternalOtherEventGDNodes = null
var gameGlobals_pGD0SpecialAnimationExternalOtherEventGDNodes = null
var gdExtensionGDNodes_pGD0SpecialAnimationExternalOtherEventGDNodes = null
var globals_pGD0SpecialAnimationExternalOtherEventGDNodes = null
var gdObjectsFactory_pGD0SpecialAnimationExternalOtherEventGDNodes = null
var imageResources_pGD0SpecialAnimationExternalOtherEventGDNodes = null
var resources_pGD0SpecialAnimationExternalOtherEventGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD0SpecialAnimationExternalOtherEventGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD0SpecialAnimationExternalOtherEventGDNodes()
    instance = value
    return value

static var jclinitstate_GD0SpecialAnimationExternalOtherEventGDNodes = false
static func jclinit_GD0SpecialAnimationExternalOtherEventGDNodes():
    if jclinitstate_GD0SpecialAnimationExternalOtherEventGDNodes:
        return
    jclinitstate_GD0SpecialAnimationExternalOtherEventGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD0SpecialAnimationExternalOtherEventGDNodes():
    self.stringUtil_pGD0SpecialAnimationExternalOtherEventGDNodes = StringUtil.getInstance_0()
    self.nullUtil_pGD0SpecialAnimationExternalOtherEventGDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD0SpecialAnimationExternalOtherEventGDNodes = ArrayUtil.getInstance_0()
    self.objectStrings_pGD0SpecialAnimationExternalOtherEventGDNodes = GDObjectStrings.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD0SpecialAnimationExternalOtherEventGDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD0SpecialAnimationExternalOtherEventGDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.gdUtil_pGD0SpecialAnimationExternalOtherEventGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD0SpecialAnimationExternalOtherEventGDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD0SpecialAnimationExternalOtherEventGDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD0SpecialAnimationExternalOtherEventGDNodes = GD0SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD0SpecialAnimationExternalOtherEventGDNodes = GD0GDObjectsFactory.getInstance_0()
    self.imageResources_pGD0SpecialAnimationExternalOtherEventGDNodes = GD0SpecialAnimationImageResources.getInstance_0()
    self.resources_pGD0SpecialAnimationExternalOtherEventGDNodes = GD0SpecialAnimationGDResources.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GD0SpecialAnimationExternalOtherEventGDNodes()
    if J.jsame(GD0SpecialAnimationExternalOtherEventGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD0SpecialAnimationExternalOtherEventGDNodes.instance = GD0SpecialAnimationExternalOtherEventGDNodes.new().jinit_GD0SpecialAnimationExternalOtherEventGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD0SpecialAnimationExternalOtherEventGDNodes.instance

func jinit_GD0SpecialAnimationExternalOtherEventGDNodes_0():
    jclinit_GD0SpecialAnimationExternalOtherEventGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD0SpecialAnimationExternalOtherEventGDNodes()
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
class_name GD1SpecialAnimationExternalOtherEventGDNodes
extends SpecialAnimation

const jinterfaces_GD1SpecialAnimationExternalOtherEventGDNodes = " "
const jclassname_GD1SpecialAnimationExternalOtherEventGDNodes = "org.allbinary.game.canvas.GD1SpecialAnimationExternalOtherEventGDNodes"
var stringUtil_pGD1SpecialAnimationExternalOtherEventGDNodes = null
var nullUtil_pGD1SpecialAnimationExternalOtherEventGDNodes = null
var arrayUtil_pGD1SpecialAnimationExternalOtherEventGDNodes = null
var objectStrings_pGD1SpecialAnimationExternalOtherEventGDNodes = null
var gameTickDisplayInfoSingleton_pGD1SpecialAnimationExternalOtherEventGDNodes = null
var smallIntegerSingletonFactory_pGD1SpecialAnimationExternalOtherEventGDNodes = null
var gdUtil_pGD1SpecialAnimationExternalOtherEventGDNodes = null
var gameGlobals_pGD1SpecialAnimationExternalOtherEventGDNodes = null
var gdExtensionGDNodes_pGD1SpecialAnimationExternalOtherEventGDNodes = null
var globals_pGD1SpecialAnimationExternalOtherEventGDNodes = null
var gdObjectsFactory_pGD1SpecialAnimationExternalOtherEventGDNodes = null
var imageResources_pGD1SpecialAnimationExternalOtherEventGDNodes = null
var resources_pGD1SpecialAnimationExternalOtherEventGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD1SpecialAnimationExternalOtherEventGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD1SpecialAnimationExternalOtherEventGDNodes()
    instance = value
    return value

static var jclinitstate_GD1SpecialAnimationExternalOtherEventGDNodes = false
static func jclinit_GD1SpecialAnimationExternalOtherEventGDNodes():
    if jclinitstate_GD1SpecialAnimationExternalOtherEventGDNodes:
        return
    jclinitstate_GD1SpecialAnimationExternalOtherEventGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD1SpecialAnimationExternalOtherEventGDNodes():
    self.stringUtil_pGD1SpecialAnimationExternalOtherEventGDNodes = StringUtil.getInstance_0()
    self.nullUtil_pGD1SpecialAnimationExternalOtherEventGDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD1SpecialAnimationExternalOtherEventGDNodes = ArrayUtil.getInstance_0()
    self.objectStrings_pGD1SpecialAnimationExternalOtherEventGDNodes = GDObjectStrings.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD1SpecialAnimationExternalOtherEventGDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD1SpecialAnimationExternalOtherEventGDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.gdUtil_pGD1SpecialAnimationExternalOtherEventGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD1SpecialAnimationExternalOtherEventGDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD1SpecialAnimationExternalOtherEventGDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD1SpecialAnimationExternalOtherEventGDNodes = GD1SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD1SpecialAnimationExternalOtherEventGDNodes = GD1GDObjectsFactory.getInstance_0()
    self.imageResources_pGD1SpecialAnimationExternalOtherEventGDNodes = GD1SpecialAnimationImageResources.getInstance_0()
    self.resources_pGD1SpecialAnimationExternalOtherEventGDNodes = GD1SpecialAnimationGDResources.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GD1SpecialAnimationExternalOtherEventGDNodes()
    if J.jsame(GD1SpecialAnimationExternalOtherEventGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD1SpecialAnimationExternalOtherEventGDNodes.instance = GD1SpecialAnimationExternalOtherEventGDNodes.new().jinit_GD1SpecialAnimationExternalOtherEventGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD1SpecialAnimationExternalOtherEventGDNodes.instance

func jinit_GD1SpecialAnimationExternalOtherEventGDNodes_0():
    jclinit_GD1SpecialAnimationExternalOtherEventGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD1SpecialAnimationExternalOtherEventGDNodes()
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
