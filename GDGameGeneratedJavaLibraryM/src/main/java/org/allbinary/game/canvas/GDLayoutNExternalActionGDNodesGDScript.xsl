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
<xsl:when test="$index = 0 and $partition = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 0 and $partition = 1"><xsl:call-template name="layout0part1"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 0"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 1"><xsl:call-template name="layout1part1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text># package org.allbinary.game.canvas.node.action
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action
class_name GD0ExternalAction0GDNodes
extends JObject

const jinterfaces_GD0ExternalAction0GDNodes = " "
const jclassname_GD0ExternalAction0GDNodes = "org.allbinary.game.canvas.node.action.GD0ExternalAction0GDNodes"
var stringUtil_pGD0ExternalAction0GDNodes = null
var EMPTY_STRING_pGD0ExternalAction0GDNodes = null
var nullUtil_pGD0ExternalAction0GDNodes = null
var arrayUtil_pGD0ExternalAction0GDNodes = null
var basicColorUtil_pGD0ExternalAction0GDNodes = null
var smallBasicColorCacheFactory_pGD0ExternalAction0GDNodes = null
var pointFactory_pGD0ExternalAction0GDNodes = null
var gameTickTimeDelayHelper_pGD0ExternalAction0GDNodes = null
var gameTickDisplayInfoSingleton_pGD0ExternalAction0GDNodes = null
var smallIntegerSingletonFactory_pGD0ExternalAction0GDNodes = null
var gameGlobalsFactory_pGD0ExternalAction0GDNodes = null
var gdBehaviorUtil_pGD0ExternalAction0GDNodes = null
var gdUtil_pGD0ExternalAction0GDNodes = null
var gameGlobals_pGD0ExternalAction0GDNodes = null
var gdExtensionGDNodes_pGD0ExternalAction0GDNodes = null
var globals_pGD0ExternalAction0GDNodes = null
var gdObjectsFactory_pGD0ExternalAction0GDNodes = null
var imageResources_pGD0ExternalAction0GDNodes = null
var resources_pGD0ExternalAction0GDNodes = null
var abeClientInformation_pGD0ExternalAction0GDNodes = null
var scale_pGD0ExternalAction0GDNodes = 0.0
var halfScale_pGD0ExternalAction0GDNodes = 0.0
var scaleTouchButtons_pGD0ExternalAction0GDNodes = 1.0
static var instance = null
static func jget_instance():
    jclinit_GD0ExternalAction0GDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD0ExternalAction0GDNodes()
    instance = value
    return value

static var jclinitstate_GD0ExternalAction0GDNodes = false
static func jclinit_GD0ExternalAction0GDNodes():
    if jclinitstate_GD0ExternalAction0GDNodes:
        return
    jclinitstate_GD0ExternalAction0GDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD0ExternalAction0GDNodes():
    self.stringUtil_pGD0ExternalAction0GDNodes = StringUtil.getInstance_0()
    self.EMPTY_STRING_pGD0ExternalAction0GDNodes = self.stringUtil_pGD0ExternalAction0GDNodes.EMPTY_STRING
    self.nullUtil_pGD0ExternalAction0GDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD0ExternalAction0GDNodes = ArrayUtil.getInstance_0()
    self.basicColorUtil_pGD0ExternalAction0GDNodes = BasicColorUtil.getInstance_0()
    self.smallBasicColorCacheFactory_pGD0ExternalAction0GDNodes = SmallBasicColorCacheFactory.getInstance_0()
    self.pointFactory_pGD0ExternalAction0GDNodes = PointFactory.getInstance_0()
    self.gameTickTimeDelayHelper_pGD0ExternalAction0GDNodes = GameTickTimeDelayHelperFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD0ExternalAction0GDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD0ExternalAction0GDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.gameGlobalsFactory_pGD0ExternalAction0GDNodes = GameGlobalsFactory.getInstance_0()
    self.gdBehaviorUtil_pGD0ExternalAction0GDNodes = GDBehaviorUtil.getInstance_0()
    self.gdUtil_pGD0ExternalAction0GDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD0ExternalAction0GDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD0ExternalAction0GDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD0ExternalAction0GDNodes = GD0SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD0ExternalAction0GDNodes = GD0GDObjectsFactory.getInstance_0()
    self.imageResources_pGD0ExternalAction0GDNodes = GD0SpecialAnimationImageResources.getInstance_0()
    self.resources_pGD0ExternalAction0GDNodes = GD0SpecialAnimationGDResources.getInstance_0()
    self.abeClientInformation_pGD0ExternalAction0GDNodes = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
    self.scale_pGD0ExternalAction0GDNodes = GD0LayoutUtil.getInstance_0().scale
    self.halfScale_pGD0ExternalAction0GDNodes = J.jtofloat((self.scale_pGD0ExternalAction0GDNodes) / 2.0)
    return self

func jinit_GD0ExternalAction0GDNodes_0():
    jclinit_GD0ExternalAction0GDNodes()
    super.jinit_JObject_0()
    self.jfields_GD0ExternalAction0GDNodes()
    return self

static func getInstance_0():
    jclinit_GD0ExternalAction0GDNodes()
    if J.jsame(GD0ExternalAction0GDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD0ExternalAction0GDNodes.instance = GD0ExternalAction0GDNodes.new().jinit_GD0ExternalAction0GDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD0ExternalAction0GDNodes.instance

</xsl:text>
</xsl:template>

<xsl:template name="layout0part1">
<xsl:text># package org.allbinary.game.canvas.node.action
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action
class_name GD0ExternalAction1GDNodes
extends JObject

const jinterfaces_GD0ExternalAction1GDNodes = " "
const jclassname_GD0ExternalAction1GDNodes = "org.allbinary.game.canvas.node.action.GD0ExternalAction1GDNodes"
var stringUtil_pGD0ExternalAction1GDNodes = null
var EMPTY_STRING_pGD0ExternalAction1GDNodes = null
var nullUtil_pGD0ExternalAction1GDNodes = null
var arrayUtil_pGD0ExternalAction1GDNodes = null
var basicColorUtil_pGD0ExternalAction1GDNodes = null
var smallBasicColorCacheFactory_pGD0ExternalAction1GDNodes = null
var pointFactory_pGD0ExternalAction1GDNodes = null
var gameTickTimeDelayHelper_pGD0ExternalAction1GDNodes = null
var gameTickDisplayInfoSingleton_pGD0ExternalAction1GDNodes = null
var smallIntegerSingletonFactory_pGD0ExternalAction1GDNodes = null
var gameGlobalsFactory_pGD0ExternalAction1GDNodes = null
var gdBehaviorUtil_pGD0ExternalAction1GDNodes = null
var gdUtil_pGD0ExternalAction1GDNodes = null
var gameGlobals_pGD0ExternalAction1GDNodes = null
var gdExtensionGDNodes_pGD0ExternalAction1GDNodes = null
var globals_pGD0ExternalAction1GDNodes = null
var gdObjectsFactory_pGD0ExternalAction1GDNodes = null
var imageResources_pGD0ExternalAction1GDNodes = null
var resources_pGD0ExternalAction1GDNodes = null
var abeClientInformation_pGD0ExternalAction1GDNodes = null
var scale_pGD0ExternalAction1GDNodes = 0.0
var halfScale_pGD0ExternalAction1GDNodes = 0.0
var scaleTouchButtons_pGD0ExternalAction1GDNodes = 1.0
static var instance = null
static func jget_instance():
    jclinit_GD0ExternalAction1GDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD0ExternalAction1GDNodes()
    instance = value
    return value

static var jclinitstate_GD0ExternalAction1GDNodes = false
static func jclinit_GD0ExternalAction1GDNodes():
    if jclinitstate_GD0ExternalAction1GDNodes:
        return
    jclinitstate_GD0ExternalAction1GDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD0ExternalAction1GDNodes():
    self.stringUtil_pGD0ExternalAction1GDNodes = StringUtil.getInstance_0()
    self.EMPTY_STRING_pGD0ExternalAction1GDNodes = self.stringUtil_pGD0ExternalAction1GDNodes.EMPTY_STRING
    self.nullUtil_pGD0ExternalAction1GDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD0ExternalAction1GDNodes = ArrayUtil.getInstance_0()
    self.basicColorUtil_pGD0ExternalAction1GDNodes = BasicColorUtil.getInstance_0()
    self.smallBasicColorCacheFactory_pGD0ExternalAction1GDNodes = SmallBasicColorCacheFactory.getInstance_0()
    self.pointFactory_pGD0ExternalAction1GDNodes = PointFactory.getInstance_0()
    self.gameTickTimeDelayHelper_pGD0ExternalAction1GDNodes = GameTickTimeDelayHelperFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD0ExternalAction1GDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD0ExternalAction1GDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.gameGlobalsFactory_pGD0ExternalAction1GDNodes = GameGlobalsFactory.getInstance_0()
    self.gdBehaviorUtil_pGD0ExternalAction1GDNodes = GDBehaviorUtil.getInstance_0()
    self.gdUtil_pGD0ExternalAction1GDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD0ExternalAction1GDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD0ExternalAction1GDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD0ExternalAction1GDNodes = GD0SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD0ExternalAction1GDNodes = GD0GDObjectsFactory.getInstance_0()
    self.imageResources_pGD0ExternalAction1GDNodes = GD0SpecialAnimationImageResources.getInstance_0()
    self.resources_pGD0ExternalAction1GDNodes = GD0SpecialAnimationGDResources.getInstance_0()
    self.abeClientInformation_pGD0ExternalAction1GDNodes = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
    self.scale_pGD0ExternalAction1GDNodes = GD0LayoutUtil.getInstance_0().scale
    self.halfScale_pGD0ExternalAction1GDNodes = J.jtofloat((self.scale_pGD0ExternalAction1GDNodes) / 2.0)
    return self

func jinit_GD0ExternalAction1GDNodes_0():
    jclinit_GD0ExternalAction1GDNodes()
    super.jinit_JObject_0()
    self.jfields_GD0ExternalAction1GDNodes()
    return self

static func getInstance_0():
    jclinit_GD0ExternalAction1GDNodes()
    if J.jsame(GD0ExternalAction1GDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD0ExternalAction1GDNodes.instance = GD0ExternalAction1GDNodes.new().jinit_GD0ExternalAction1GDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD0ExternalAction1GDNodes.instance

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text># package org.allbinary.game.canvas.node.action
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action
class_name GD1ExternalAction0GDNodes
extends JObject

const jinterfaces_GD1ExternalAction0GDNodes = " "
const jclassname_GD1ExternalAction0GDNodes = "org.allbinary.game.canvas.node.action.GD1ExternalAction0GDNodes"
var stringUtil_pGD1ExternalAction0GDNodes = null
var EMPTY_STRING_pGD1ExternalAction0GDNodes = null
var nullUtil_pGD1ExternalAction0GDNodes = null
var arrayUtil_pGD1ExternalAction0GDNodes = null
var basicColorUtil_pGD1ExternalAction0GDNodes = null
var smallBasicColorCacheFactory_pGD1ExternalAction0GDNodes = null
var pointFactory_pGD1ExternalAction0GDNodes = null
var gameTickTimeDelayHelper_pGD1ExternalAction0GDNodes = null
var gameTickDisplayInfoSingleton_pGD1ExternalAction0GDNodes = null
var smallIntegerSingletonFactory_pGD1ExternalAction0GDNodes = null
var gameGlobalsFactory_pGD1ExternalAction0GDNodes = null
var gdBehaviorUtil_pGD1ExternalAction0GDNodes = null
var gdUtil_pGD1ExternalAction0GDNodes = null
var gameGlobals_pGD1ExternalAction0GDNodes = null
var gdExtensionGDNodes_pGD1ExternalAction0GDNodes = null
var globals_pGD1ExternalAction0GDNodes = null
var gdObjectsFactory_pGD1ExternalAction0GDNodes = null
var imageResources_pGD1ExternalAction0GDNodes = null
var resources_pGD1ExternalAction0GDNodes = null
var abeClientInformation_pGD1ExternalAction0GDNodes = null
var scale_pGD1ExternalAction0GDNodes = 0.0
var halfScale_pGD1ExternalAction0GDNodes = 0.0
var scaleTouchButtons_pGD1ExternalAction0GDNodes = 0.0
static var instance = null
static func jget_instance():
    jclinit_GD1ExternalAction0GDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD1ExternalAction0GDNodes()
    instance = value
    return value

static var jclinitstate_GD1ExternalAction0GDNodes = false
static func jclinit_GD1ExternalAction0GDNodes():
    if jclinitstate_GD1ExternalAction0GDNodes:
        return
    jclinitstate_GD1ExternalAction0GDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD1ExternalAction0GDNodes():
    self.stringUtil_pGD1ExternalAction0GDNodes = StringUtil.getInstance_0()
    self.EMPTY_STRING_pGD1ExternalAction0GDNodes = self.stringUtil_pGD1ExternalAction0GDNodes.EMPTY_STRING
    self.nullUtil_pGD1ExternalAction0GDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD1ExternalAction0GDNodes = ArrayUtil.getInstance_0()
    self.basicColorUtil_pGD1ExternalAction0GDNodes = BasicColorUtil.getInstance_0()
    self.smallBasicColorCacheFactory_pGD1ExternalAction0GDNodes = SmallBasicColorCacheFactory.getInstance_0()
    self.pointFactory_pGD1ExternalAction0GDNodes = PointFactory.getInstance_0()
    self.gameTickTimeDelayHelper_pGD1ExternalAction0GDNodes = GameTickTimeDelayHelperFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD1ExternalAction0GDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD1ExternalAction0GDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.gameGlobalsFactory_pGD1ExternalAction0GDNodes = GameGlobalsFactory.getInstance_0()
    self.gdBehaviorUtil_pGD1ExternalAction0GDNodes = GDBehaviorUtil.getInstance_0()
    self.gdUtil_pGD1ExternalAction0GDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD1ExternalAction0GDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD1ExternalAction0GDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD1ExternalAction0GDNodes = GD1SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD1ExternalAction0GDNodes = GD1GDObjectsFactory.getInstance_0()
    self.imageResources_pGD1ExternalAction0GDNodes = GD1SpecialAnimationImageResources.getInstance_0()
    self.resources_pGD1ExternalAction0GDNodes = GD1SpecialAnimationGDResources.getInstance_0()
    self.abeClientInformation_pGD1ExternalAction0GDNodes = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
    self.scale_pGD1ExternalAction0GDNodes = GD1LayoutUtil.getInstance_0().scale
    self.halfScale_pGD1ExternalAction0GDNodes = J.jtofloat((self.scale_pGD1ExternalAction0GDNodes) / 2.0)
    self.scaleTouchButtons_pGD1ExternalAction0GDNodes = GDConfig.getInstance_0().getGameScale_3(1.0, 1.0, 1.0)
    return self

func jinit_GD1ExternalAction0GDNodes_0():
    jclinit_GD1ExternalAction0GDNodes()
    super.jinit_JObject_0()
    self.jfields_GD1ExternalAction0GDNodes()
    return self

static func getInstance_0():
    jclinit_GD1ExternalAction0GDNodes()
    if J.jsame(GD1ExternalAction0GDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD1ExternalAction0GDNodes.instance = GD1ExternalAction0GDNodes.new().jinit_GD1ExternalAction0GDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD1ExternalAction0GDNodes.instance

</xsl:text>
</xsl:template>

<xsl:template name="layout1part1">
<xsl:text># package org.allbinary.game.canvas.node.action
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action
class_name GD1ExternalAction1GDNodes
extends JObject

const jinterfaces_GD1ExternalAction1GDNodes = " "
const jclassname_GD1ExternalAction1GDNodes = "org.allbinary.game.canvas.node.action.GD1ExternalAction1GDNodes"
var stringUtil_pGD1ExternalAction1GDNodes = null
var EMPTY_STRING_pGD1ExternalAction1GDNodes = null
var nullUtil_pGD1ExternalAction1GDNodes = null
var arrayUtil_pGD1ExternalAction1GDNodes = null
var basicColorUtil_pGD1ExternalAction1GDNodes = null
var smallBasicColorCacheFactory_pGD1ExternalAction1GDNodes = null
var pointFactory_pGD1ExternalAction1GDNodes = null
var gameTickTimeDelayHelper_pGD1ExternalAction1GDNodes = null
var gameTickDisplayInfoSingleton_pGD1ExternalAction1GDNodes = null
var smallIntegerSingletonFactory_pGD1ExternalAction1GDNodes = null
var gameGlobalsFactory_pGD1ExternalAction1GDNodes = null
var gdBehaviorUtil_pGD1ExternalAction1GDNodes = null
var gdUtil_pGD1ExternalAction1GDNodes = null
var gameGlobals_pGD1ExternalAction1GDNodes = null
var gdExtensionGDNodes_pGD1ExternalAction1GDNodes = null
var globals_pGD1ExternalAction1GDNodes = null
var gdObjectsFactory_pGD1ExternalAction1GDNodes = null
var imageResources_pGD1ExternalAction1GDNodes = null
var resources_pGD1ExternalAction1GDNodes = null
var abeClientInformation_pGD1ExternalAction1GDNodes = null
var scale_pGD1ExternalAction1GDNodes = 0.0
var halfScale_pGD1ExternalAction1GDNodes = 0.0
var scaleTouchButtons_pGD1ExternalAction1GDNodes = 0.0
static var instance = null
static func jget_instance():
    jclinit_GD1ExternalAction1GDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD1ExternalAction1GDNodes()
    instance = value
    return value

static var jclinitstate_GD1ExternalAction1GDNodes = false
static func jclinit_GD1ExternalAction1GDNodes():
    if jclinitstate_GD1ExternalAction1GDNodes:
        return
    jclinitstate_GD1ExternalAction1GDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD1ExternalAction1GDNodes():
    self.stringUtil_pGD1ExternalAction1GDNodes = StringUtil.getInstance_0()
    self.EMPTY_STRING_pGD1ExternalAction1GDNodes = self.stringUtil_pGD1ExternalAction1GDNodes.EMPTY_STRING
    self.nullUtil_pGD1ExternalAction1GDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD1ExternalAction1GDNodes = ArrayUtil.getInstance_0()
    self.basicColorUtil_pGD1ExternalAction1GDNodes = BasicColorUtil.getInstance_0()
    self.smallBasicColorCacheFactory_pGD1ExternalAction1GDNodes = SmallBasicColorCacheFactory.getInstance_0()
    self.pointFactory_pGD1ExternalAction1GDNodes = PointFactory.getInstance_0()
    self.gameTickTimeDelayHelper_pGD1ExternalAction1GDNodes = GameTickTimeDelayHelperFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD1ExternalAction1GDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD1ExternalAction1GDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.gameGlobalsFactory_pGD1ExternalAction1GDNodes = GameGlobalsFactory.getInstance_0()
    self.gdBehaviorUtil_pGD1ExternalAction1GDNodes = GDBehaviorUtil.getInstance_0()
    self.gdUtil_pGD1ExternalAction1GDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD1ExternalAction1GDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD1ExternalAction1GDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD1ExternalAction1GDNodes = GD1SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD1ExternalAction1GDNodes = GD1GDObjectsFactory.getInstance_0()
    self.imageResources_pGD1ExternalAction1GDNodes = GD1SpecialAnimationImageResources.getInstance_0()
    self.resources_pGD1ExternalAction1GDNodes = GD1SpecialAnimationGDResources.getInstance_0()
    self.abeClientInformation_pGD1ExternalAction1GDNodes = GDGameSoftwareInfo.jget_TEMP_HACK_CLIENT_INFORMATION()
    self.scale_pGD1ExternalAction1GDNodes = GD1LayoutUtil.getInstance_0().scale
    self.halfScale_pGD1ExternalAction1GDNodes = J.jtofloat((self.scale_pGD1ExternalAction1GDNodes) / 2.0)
    self.scaleTouchButtons_pGD1ExternalAction1GDNodes = GDConfig.getInstance_0().getGameScale_3(1.0, 1.0, 1.0)
    return self

func jinit_GD1ExternalAction1GDNodes_0():
    jclinit_GD1ExternalAction1GDNodes()
    super.jinit_JObject_0()
    self.jfields_GD1ExternalAction1GDNodes()
    return self

static func getInstance_0():
    jclinit_GD1ExternalAction1GDNodes()
    if J.jsame(GD1ExternalAction1GDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD1ExternalAction1GDNodes.instance = GD1ExternalAction1GDNodes.new().jinit_GD1ExternalAction1GDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD1ExternalAction1GDNodes.instance

</xsl:text>
</xsl:template>
</xsl:stylesheet>
