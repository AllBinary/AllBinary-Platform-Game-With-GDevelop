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
class_name GD0SpecialAnimationObjectEventGDNodes
extends SpecialAnimation

const jinterfaces_GD0SpecialAnimationObjectEventGDNodes = " "
const jclassname_GD0SpecialAnimationObjectEventGDNodes = "org.allbinary.game.canvas.GD0SpecialAnimationObjectEventGDNodes"
var stringUtil_pGD0SpecialAnimationObjectEventGDNodes = null
var nullUtil_pGD0SpecialAnimationObjectEventGDNodes = null
var arrayUtil_pGD0SpecialAnimationObjectEventGDNodes = null
var gameTickDisplayInfoSingleton_pGD0SpecialAnimationObjectEventGDNodes = null
var smallIntegerSingletonFactory_pGD0SpecialAnimationObjectEventGDNodes = null
var objectStrings_pGD0SpecialAnimationObjectEventGDNodes = null
var gdUtil_pGD0SpecialAnimationObjectEventGDNodes = null
var gameGlobals_pGD0SpecialAnimationObjectEventGDNodes = null
var globals_pGD0SpecialAnimationObjectEventGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD0SpecialAnimationObjectEventGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD0SpecialAnimationObjectEventGDNodes()
    instance = value
    return value

static var jclinitstate_GD0SpecialAnimationObjectEventGDNodes = false
static func jclinit_GD0SpecialAnimationObjectEventGDNodes():
    if jclinitstate_GD0SpecialAnimationObjectEventGDNodes:
        return
    jclinitstate_GD0SpecialAnimationObjectEventGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD0SpecialAnimationObjectEventGDNodes():
    self.stringUtil_pGD0SpecialAnimationObjectEventGDNodes = StringUtil.getInstance_0()
    self.nullUtil_pGD0SpecialAnimationObjectEventGDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD0SpecialAnimationObjectEventGDNodes = ArrayUtil.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD0SpecialAnimationObjectEventGDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD0SpecialAnimationObjectEventGDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.objectStrings_pGD0SpecialAnimationObjectEventGDNodes = GDObjectStrings.getInstance_0()
    self.gdUtil_pGD0SpecialAnimationObjectEventGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD0SpecialAnimationObjectEventGDNodes = GDGameGlobals.getInstance_0()
    self.globals_pGD0SpecialAnimationObjectEventGDNodes = GD0SpecialAnimationGlobals.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GD0SpecialAnimationObjectEventGDNodes()
    if J.jsame(GD0SpecialAnimationObjectEventGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD0SpecialAnimationObjectEventGDNodes.instance = GD0SpecialAnimationObjectEventGDNodes.new().jinit_GD0SpecialAnimationObjectEventGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD0SpecialAnimationObjectEventGDNodes.instance

func jinit_GD0SpecialAnimationObjectEventGDNodes_0():
    jclinit_GD0SpecialAnimationObjectEventGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD0SpecialAnimationObjectEventGDNodes()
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
class_name GD1SpecialAnimationObjectEventGDNodes
extends SpecialAnimation

const jinterfaces_GD1SpecialAnimationObjectEventGDNodes = " "
const jclassname_GD1SpecialAnimationObjectEventGDNodes = "org.allbinary.game.canvas.GD1SpecialAnimationObjectEventGDNodes"
var stringUtil_pGD1SpecialAnimationObjectEventGDNodes = null
var nullUtil_pGD1SpecialAnimationObjectEventGDNodes = null
var arrayUtil_pGD1SpecialAnimationObjectEventGDNodes = null
var gameTickDisplayInfoSingleton_pGD1SpecialAnimationObjectEventGDNodes = null
var smallIntegerSingletonFactory_pGD1SpecialAnimationObjectEventGDNodes = null
var objectStrings_pGD1SpecialAnimationObjectEventGDNodes = null
var gdUtil_pGD1SpecialAnimationObjectEventGDNodes = null
var gameGlobals_pGD1SpecialAnimationObjectEventGDNodes = null
var globals_pGD1SpecialAnimationObjectEventGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD1SpecialAnimationObjectEventGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD1SpecialAnimationObjectEventGDNodes()
    instance = value
    return value

static var jclinitstate_GD1SpecialAnimationObjectEventGDNodes = false
static func jclinit_GD1SpecialAnimationObjectEventGDNodes():
    if jclinitstate_GD1SpecialAnimationObjectEventGDNodes:
        return
    jclinitstate_GD1SpecialAnimationObjectEventGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD1SpecialAnimationObjectEventGDNodes():
    self.stringUtil_pGD1SpecialAnimationObjectEventGDNodes = StringUtil.getInstance_0()
    self.nullUtil_pGD1SpecialAnimationObjectEventGDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD1SpecialAnimationObjectEventGDNodes = ArrayUtil.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD1SpecialAnimationObjectEventGDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD1SpecialAnimationObjectEventGDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.objectStrings_pGD1SpecialAnimationObjectEventGDNodes = GDObjectStrings.getInstance_0()
    self.gdUtil_pGD1SpecialAnimationObjectEventGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD1SpecialAnimationObjectEventGDNodes = GDGameGlobals.getInstance_0()
    self.globals_pGD1SpecialAnimationObjectEventGDNodes = GD1SpecialAnimationGlobals.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GD1SpecialAnimationObjectEventGDNodes()
    if J.jsame(GD1SpecialAnimationObjectEventGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD1SpecialAnimationObjectEventGDNodes.instance = GD1SpecialAnimationObjectEventGDNodes.new().jinit_GD1SpecialAnimationObjectEventGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD1SpecialAnimationObjectEventGDNodes.instance

func jinit_GD1SpecialAnimationObjectEventGDNodes_0():
    jclinit_GD1SpecialAnimationObjectEventGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD1SpecialAnimationObjectEventGDNodes()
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
