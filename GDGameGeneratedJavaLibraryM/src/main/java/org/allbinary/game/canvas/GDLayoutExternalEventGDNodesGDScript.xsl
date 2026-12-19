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
class_name GD0SpecialAnimationExternalEventGDNodes
extends SpecialAnimation

const jinterfaces_GD0SpecialAnimationExternalEventGDNodes = " "
const jclassname_GD0SpecialAnimationExternalEventGDNodes = "org.allbinary.game.canvas.GD0SpecialAnimationExternalEventGDNodes"
var stringUtil_pGD0SpecialAnimationExternalEventGDNodes = null
var nullUtil_pGD0SpecialAnimationExternalEventGDNodes = null
var arrayUtil_pGD0SpecialAnimationExternalEventGDNodes = null
var gdUtil_pGD0SpecialAnimationExternalEventGDNodes = null
var gameGlobals_pGD0SpecialAnimationExternalEventGDNodes = null
var gdExtensionGDNodes_pGD0SpecialAnimationExternalEventGDNodes = null
var globals_pGD0SpecialAnimationExternalEventGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD0SpecialAnimationExternalEventGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD0SpecialAnimationExternalEventGDNodes()
    instance = value
    return value

static var jclinitstate_GD0SpecialAnimationExternalEventGDNodes = false
static func jclinit_GD0SpecialAnimationExternalEventGDNodes():
    if jclinitstate_GD0SpecialAnimationExternalEventGDNodes:
        return
    jclinitstate_GD0SpecialAnimationExternalEventGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD0SpecialAnimationExternalEventGDNodes():
    self.stringUtil_pGD0SpecialAnimationExternalEventGDNodes = StringUtil.getInstance_0()
    self.nullUtil_pGD0SpecialAnimationExternalEventGDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD0SpecialAnimationExternalEventGDNodes = ArrayUtil.getInstance_0()
    self.gdUtil_pGD0SpecialAnimationExternalEventGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD0SpecialAnimationExternalEventGDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD0SpecialAnimationExternalEventGDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD0SpecialAnimationExternalEventGDNodes = GD0SpecialAnimationGlobals.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GD0SpecialAnimationExternalEventGDNodes()
    if J.jsame(GD0SpecialAnimationExternalEventGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD0SpecialAnimationExternalEventGDNodes.instance = GD0SpecialAnimationExternalEventGDNodes.new().jinit_GD0SpecialAnimationExternalEventGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD0SpecialAnimationExternalEventGDNodes.instance

func jinit_GD0SpecialAnimationExternalEventGDNodes_0():
    jclinit_GD0SpecialAnimationExternalEventGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD0SpecialAnimationExternalEventGDNodes()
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
class_name GD1SpecialAnimationExternalEventGDNodes
extends SpecialAnimation

const jinterfaces_GD1SpecialAnimationExternalEventGDNodes = " "
const jclassname_GD1SpecialAnimationExternalEventGDNodes = "org.allbinary.game.canvas.GD1SpecialAnimationExternalEventGDNodes"
var stringUtil_pGD1SpecialAnimationExternalEventGDNodes = null
var nullUtil_pGD1SpecialAnimationExternalEventGDNodes = null
var arrayUtil_pGD1SpecialAnimationExternalEventGDNodes = null
var gdUtil_pGD1SpecialAnimationExternalEventGDNodes = null
var gameGlobals_pGD1SpecialAnimationExternalEventGDNodes = null
var gdExtensionGDNodes_pGD1SpecialAnimationExternalEventGDNodes = null
var globals_pGD1SpecialAnimationExternalEventGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD1SpecialAnimationExternalEventGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD1SpecialAnimationExternalEventGDNodes()
    instance = value
    return value

static var jclinitstate_GD1SpecialAnimationExternalEventGDNodes = false
static func jclinit_GD1SpecialAnimationExternalEventGDNodes():
    if jclinitstate_GD1SpecialAnimationExternalEventGDNodes:
        return
    jclinitstate_GD1SpecialAnimationExternalEventGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD1SpecialAnimationExternalEventGDNodes():
    self.stringUtil_pGD1SpecialAnimationExternalEventGDNodes = StringUtil.getInstance_0()
    self.nullUtil_pGD1SpecialAnimationExternalEventGDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD1SpecialAnimationExternalEventGDNodes = ArrayUtil.getInstance_0()
    self.gdUtil_pGD1SpecialAnimationExternalEventGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD1SpecialAnimationExternalEventGDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD1SpecialAnimationExternalEventGDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD1SpecialAnimationExternalEventGDNodes = GD1SpecialAnimationGlobals.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GD1SpecialAnimationExternalEventGDNodes()
    if J.jsame(GD1SpecialAnimationExternalEventGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD1SpecialAnimationExternalEventGDNodes.instance = GD1SpecialAnimationExternalEventGDNodes.new().jinit_GD1SpecialAnimationExternalEventGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD1SpecialAnimationExternalEventGDNodes.instance

func jinit_GD1SpecialAnimationExternalEventGDNodes_0():
    jclinit_GD1SpecialAnimationExternalEventGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD1SpecialAnimationExternalEventGDNodes()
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
