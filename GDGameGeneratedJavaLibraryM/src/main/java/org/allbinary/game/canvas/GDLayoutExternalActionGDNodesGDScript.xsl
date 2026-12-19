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
class_name GD0SpecialAnimationExternalActionGDNodes
extends SpecialAnimation

const jinterfaces_GD0SpecialAnimationExternalActionGDNodes = " "
const jclassname_GD0SpecialAnimationExternalActionGDNodes = "org.allbinary.game.canvas.GD0SpecialAnimationExternalActionGDNodes"
var gdUtil_pGD0SpecialAnimationExternalActionGDNodes = null
var gameGlobals_pGD0SpecialAnimationExternalActionGDNodes = null
var gdExtensionGDNodes_pGD0SpecialAnimationExternalActionGDNodes = null
var abeClientInformation_pGD0SpecialAnimationExternalActionGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD0SpecialAnimationExternalActionGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD0SpecialAnimationExternalActionGDNodes()
    instance = value
    return value

static var jclinitstate_GD0SpecialAnimationExternalActionGDNodes = false
static func jclinit_GD0SpecialAnimationExternalActionGDNodes():
    if jclinitstate_GD0SpecialAnimationExternalActionGDNodes:
        return
    jclinitstate_GD0SpecialAnimationExternalActionGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD0SpecialAnimationExternalActionGDNodes():
    self.gdUtil_pGD0SpecialAnimationExternalActionGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD0SpecialAnimationExternalActionGDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD0SpecialAnimationExternalActionGDNodes = GDExtensionGDNodes.getInstance_0()
    self.abeClientInformation_pGD0SpecialAnimationExternalActionGDNodes = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
    return self

static func getInstance_0():
    jclinit_GD0SpecialAnimationExternalActionGDNodes()
    if J.jsame(GD0SpecialAnimationExternalActionGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD0SpecialAnimationExternalActionGDNodes.instance = GD0SpecialAnimationExternalActionGDNodes.new().jinit_GD0SpecialAnimationExternalActionGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD0SpecialAnimationExternalActionGDNodes.instance

func jinit_GD0SpecialAnimationExternalActionGDNodes_0():
    jclinit_GD0SpecialAnimationExternalActionGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD0SpecialAnimationExternalActionGDNodes()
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
class_name GD1SpecialAnimationExternalActionGDNodes
extends SpecialAnimation

const jinterfaces_GD1SpecialAnimationExternalActionGDNodes = " "
const jclassname_GD1SpecialAnimationExternalActionGDNodes = "org.allbinary.game.canvas.GD1SpecialAnimationExternalActionGDNodes"
var gdUtil_pGD1SpecialAnimationExternalActionGDNodes = null
var gameGlobals_pGD1SpecialAnimationExternalActionGDNodes = null
var gdExtensionGDNodes_pGD1SpecialAnimationExternalActionGDNodes = null
var abeClientInformation_pGD1SpecialAnimationExternalActionGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD1SpecialAnimationExternalActionGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD1SpecialAnimationExternalActionGDNodes()
    instance = value
    return value

static var jclinitstate_GD1SpecialAnimationExternalActionGDNodes = false
static func jclinit_GD1SpecialAnimationExternalActionGDNodes():
    if jclinitstate_GD1SpecialAnimationExternalActionGDNodes:
        return
    jclinitstate_GD1SpecialAnimationExternalActionGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD1SpecialAnimationExternalActionGDNodes():
    self.gdUtil_pGD1SpecialAnimationExternalActionGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD1SpecialAnimationExternalActionGDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD1SpecialAnimationExternalActionGDNodes = GDExtensionGDNodes.getInstance_0()
    self.abeClientInformation_pGD1SpecialAnimationExternalActionGDNodes = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
    return self

static func getInstance_0():
    jclinit_GD1SpecialAnimationExternalActionGDNodes()
    if J.jsame(GD1SpecialAnimationExternalActionGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD1SpecialAnimationExternalActionGDNodes.instance = GD1SpecialAnimationExternalActionGDNodes.new().jinit_GD1SpecialAnimationExternalActionGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD1SpecialAnimationExternalActionGDNodes.instance

func jinit_GD1SpecialAnimationExternalActionGDNodes_0():
    jclinit_GD1SpecialAnimationExternalActionGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD1SpecialAnimationExternalActionGDNodes()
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
