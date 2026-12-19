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
class_name GD0SpecialAnimationExternalObjectEventGDNodes
extends SpecialAnimation

const jinterfaces_GD0SpecialAnimationExternalObjectEventGDNodes = " "
const jclassname_GD0SpecialAnimationExternalObjectEventGDNodes = "org.allbinary.game.canvas.GD0SpecialAnimationExternalObjectEventGDNodes"
var stringUtil_pGD0SpecialAnimationExternalObjectEventGDNodes = null
var nullUtil_pGD0SpecialAnimationExternalObjectEventGDNodes = null
var arrayUtil_pGD0SpecialAnimationExternalObjectEventGDNodes = null
var gameTickDisplayInfoSingleton_pGD0SpecialAnimationExternalObjectEventGDNodes = null
var smallIntegerSingletonFactory_pGD0SpecialAnimationExternalObjectEventGDNodes = null
var objectStrings_pGD0SpecialAnimationExternalObjectEventGDNodes = null
var gdUtil_pGD0SpecialAnimationExternalObjectEventGDNodes = null
var gameGlobals_pGD0SpecialAnimationExternalObjectEventGDNodes = null
var gdExtensionGDNodes_pGD0SpecialAnimationExternalObjectEventGDNodes = null
var globals_pGD0SpecialAnimationExternalObjectEventGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD0SpecialAnimationExternalObjectEventGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD0SpecialAnimationExternalObjectEventGDNodes()
    instance = value
    return value

static var jclinitstate_GD0SpecialAnimationExternalObjectEventGDNodes = false
static func jclinit_GD0SpecialAnimationExternalObjectEventGDNodes():
    if jclinitstate_GD0SpecialAnimationExternalObjectEventGDNodes:
        return
    jclinitstate_GD0SpecialAnimationExternalObjectEventGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD0SpecialAnimationExternalObjectEventGDNodes():
    self.stringUtil_pGD0SpecialAnimationExternalObjectEventGDNodes = StringUtil.getInstance_0()
    self.nullUtil_pGD0SpecialAnimationExternalObjectEventGDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD0SpecialAnimationExternalObjectEventGDNodes = ArrayUtil.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD0SpecialAnimationExternalObjectEventGDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD0SpecialAnimationExternalObjectEventGDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.objectStrings_pGD0SpecialAnimationExternalObjectEventGDNodes = GDObjectStrings.getInstance_0()
    self.gdUtil_pGD0SpecialAnimationExternalObjectEventGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD0SpecialAnimationExternalObjectEventGDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD0SpecialAnimationExternalObjectEventGDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD0SpecialAnimationExternalObjectEventGDNodes = GD0SpecialAnimationGlobals.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GD0SpecialAnimationExternalObjectEventGDNodes()
    if J.jsame(GD0SpecialAnimationExternalObjectEventGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD0SpecialAnimationExternalObjectEventGDNodes.instance = GD0SpecialAnimationExternalObjectEventGDNodes.new().jinit_GD0SpecialAnimationExternalObjectEventGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD0SpecialAnimationExternalObjectEventGDNodes.instance

func jinit_GD0SpecialAnimationExternalObjectEventGDNodes_0():
    jclinit_GD0SpecialAnimationExternalObjectEventGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD0SpecialAnimationExternalObjectEventGDNodes()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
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

<xsl:template name="layout1part0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD1SpecialAnimationExternalObjectEventGDNodes
extends SpecialAnimation

const jinterfaces_GD1SpecialAnimationExternalObjectEventGDNodes = " "
const jclassname_GD1SpecialAnimationExternalObjectEventGDNodes = "org.allbinary.game.canvas.GD1SpecialAnimationExternalObjectEventGDNodes"
var stringUtil_pGD1SpecialAnimationExternalObjectEventGDNodes = null
var nullUtil_pGD1SpecialAnimationExternalObjectEventGDNodes = null
var arrayUtil_pGD1SpecialAnimationExternalObjectEventGDNodes = null
var gameTickDisplayInfoSingleton_pGD1SpecialAnimationExternalObjectEventGDNodes = null
var smallIntegerSingletonFactory_pGD1SpecialAnimationExternalObjectEventGDNodes = null
var objectStrings_pGD1SpecialAnimationExternalObjectEventGDNodes = null
var gdUtil_pGD1SpecialAnimationExternalObjectEventGDNodes = null
var gameGlobals_pGD1SpecialAnimationExternalObjectEventGDNodes = null
var gdExtensionGDNodes_pGD1SpecialAnimationExternalObjectEventGDNodes = null
var globals_pGD1SpecialAnimationExternalObjectEventGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD1SpecialAnimationExternalObjectEventGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD1SpecialAnimationExternalObjectEventGDNodes()
    instance = value
    return value

static var jclinitstate_GD1SpecialAnimationExternalObjectEventGDNodes = false
static func jclinit_GD1SpecialAnimationExternalObjectEventGDNodes():
    if jclinitstate_GD1SpecialAnimationExternalObjectEventGDNodes:
        return
    jclinitstate_GD1SpecialAnimationExternalObjectEventGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD1SpecialAnimationExternalObjectEventGDNodes():
    self.stringUtil_pGD1SpecialAnimationExternalObjectEventGDNodes = StringUtil.getInstance_0()
    self.nullUtil_pGD1SpecialAnimationExternalObjectEventGDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD1SpecialAnimationExternalObjectEventGDNodes = ArrayUtil.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD1SpecialAnimationExternalObjectEventGDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD1SpecialAnimationExternalObjectEventGDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.objectStrings_pGD1SpecialAnimationExternalObjectEventGDNodes = GDObjectStrings.getInstance_0()
    self.gdUtil_pGD1SpecialAnimationExternalObjectEventGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD1SpecialAnimationExternalObjectEventGDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD1SpecialAnimationExternalObjectEventGDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD1SpecialAnimationExternalObjectEventGDNodes = GD1SpecialAnimationGlobals.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GD1SpecialAnimationExternalObjectEventGDNodes()
    if J.jsame(GD1SpecialAnimationExternalObjectEventGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD1SpecialAnimationExternalObjectEventGDNodes.instance = GD1SpecialAnimationExternalObjectEventGDNodes.new().jinit_GD1SpecialAnimationExternalObjectEventGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD1SpecialAnimationExternalObjectEventGDNodes.instance

func jinit_GD1SpecialAnimationExternalObjectEventGDNodes_0():
    jclinit_GD1SpecialAnimationExternalObjectEventGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD1SpecialAnimationExternalObjectEventGDNodes()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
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
