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
<xsl:variable name="id0" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($conditions[4]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($conditions[5]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($conditions[6]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($conditions[7]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($conditions[8]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($conditions[9]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($conditions[10]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($conditions[11]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($conditions[12]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($conditions[13]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($conditions[14]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($conditions[15]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($conditions[16]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($conditions[17]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($conditions[18]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($conditions[19]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($conditions[20]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($conditions[21]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($conditions[22]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($conditions[23]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($conditions[24]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($conditions[25]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($conditions[26]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($conditions[28]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($conditions[29]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($conditions[30]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($conditions[31]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($conditions[33]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($conditions[34]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($conditions[35]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($conditions[36]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($conditions[37]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($conditions[38]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($conditions[39]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($conditions[41]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($conditions[42]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($conditions[43]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($conditions[44]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($conditions[45]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($conditions[46]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($conditions[47]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($conditions[48]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($conditions[49]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($conditions[50]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($actions[50]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($actions[51]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($actions[55]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($actions[56]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($actions[60]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($actions[61]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($actions[62]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($actions[127]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD0SpecialAnimationConditionGDNodes
extends SpecialAnimation

const jinterfaces_GD0SpecialAnimationConditionGDNodes = " "
const jclassname_GD0SpecialAnimationConditionGDNodes = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes"
var nullUtil_pGD0SpecialAnimationConditionGDNodes = null
var arrayUtil_pGD0SpecialAnimationConditionGDNodes = null
var stringUtil_pGD0SpecialAnimationConditionGDNodes = null
var EMPTY_STRING_pGD0SpecialAnimationConditionGDNodes = null
var touchScreenFactory_pGD0SpecialAnimationConditionGDNodes = null
var touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes = null
var rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes = null
var smallIntegerSingletonFactory_pGD0SpecialAnimationConditionGDNodes = null
var groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes = null
var gameGlobalsFactory_pGD0SpecialAnimationConditionGDNodes = null
var gdNodes_pGD0SpecialAnimationConditionGDNodes = null
var objectStrings_pGD0SpecialAnimationConditionGDNodes = null
var gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes = null
var gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes = null
var gameTickDisplayInfoSingleton_pGD0SpecialAnimationConditionGDNodes = null
var gdBehaviorUtil_pGD0SpecialAnimationConditionGDNodes = null
var gdUtil_pGD0SpecialAnimationConditionGDNodes = null
var gameGlobals_pGD0SpecialAnimationConditionGDNodes = null
var gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes = null
var globals_pGD0SpecialAnimationConditionGDNodes = null
var gdObjectsFactory_pGD0SpecialAnimationConditionGDNodes = null
var imageResources_pGD0SpecialAnimationConditionGDNodes = null
var resources_pGD0SpecialAnimationConditionGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD0SpecialAnimationConditionGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD0SpecialAnimationConditionGDNodes()
    instance = value
    return value

static var jclinitstate_GD0SpecialAnimationConditionGDNodes = false
static func jclinit_GD0SpecialAnimationConditionGDNodes():
    if jclinitstate_GD0SpecialAnimationConditionGDNodes:
        return
    jclinitstate_GD0SpecialAnimationConditionGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD0SpecialAnimationConditionGDNodes():
    self.nullUtil_pGD0SpecialAnimationConditionGDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD0SpecialAnimationConditionGDNodes = ArrayUtil.getInstance_0()
    self.stringUtil_pGD0SpecialAnimationConditionGDNodes = StringUtil.getInstance_0()
    self.EMPTY_STRING_pGD0SpecialAnimationConditionGDNodes = self.stringUtil_pGD0SpecialAnimationConditionGDNodes.EMPTY_STRING
    self.touchScreenFactory_pGD0SpecialAnimationConditionGDNodes = TouchScreenFactory.getInstance_0()
    self.touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes = TouchMotionGestureFactory.getInstance_0()
    self.rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes = RectangleCollisionUtil.getInstance_0()
    self.smallIntegerSingletonFactory_pGD0SpecialAnimationConditionGDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes = GroupLayerManagerListener.getInstance_0()
    self.gameGlobalsFactory_pGD0SpecialAnimationConditionGDNodes = GameGlobalsFactory.getInstance_0()
    self.gdNodes_pGD0SpecialAnimationConditionGDNodes = GDNodeUtil.getInstance_0().getOrCreateInstance_1(0)
    self.objectStrings_pGD0SpecialAnimationConditionGDNodes = GDObjectStrings.getInstance_0()
    self.gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes = GDNodeStatsFactory.getInstance_0()
    self.gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes = GameTickTimeDelayHelperFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD0SpecialAnimationConditionGDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.gdBehaviorUtil_pGD0SpecialAnimationConditionGDNodes = GDBehaviorUtil.getInstance_0()
    self.gdUtil_pGD0SpecialAnimationConditionGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD0SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD0SpecialAnimationConditionGDNodes = GD0GDObjectsFactory.getInstance_0()
    self.imageResources_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationImageResources.getInstance_0()
    self.resources_pGD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationGDResources.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GD0SpecialAnimationConditionGDNodes()
    if J.jsame(GD0SpecialAnimationConditionGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD0SpecialAnimationConditionGDNodes.instance = GD0SpecialAnimationConditionGDNodes.new().jinit_GD0SpecialAnimationConditionGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD0SpecialAnimationConditionGDNodes.instance

func jinit_GD0SpecialAnimationConditionGDNodes_0():
    jclinit_GD0SpecialAnimationConditionGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD0SpecialAnimationConditionGDNodes()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scale = GD0LayoutUtil.getInstance_0().scale
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scaleLayout = 1
        var scaleTouchButtons = 1.0
        var NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon1.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id0"/><xsl:text>).jfields_JAnon1()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon2.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id1"/><xsl:text>).jfields_JAnon2()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id1"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon3.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id2"/><xsl:text>).jfields_JAnon3()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id2"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon4.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id3"/><xsl:text>).jfields_JAnon4()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id3"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon5.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id4"/><xsl:text>).jfields_JAnon5()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id4"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon6.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id5"/><xsl:text>).jfields_JAnon6()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id5"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon7.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id6"/><xsl:text>).jfields_JAnon7()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id6"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon8.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id7"/><xsl:text>).jfields_JAnon8()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id7"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon9.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id8"/><xsl:text>).jfields_JAnon9()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id8"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon10.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id9"/><xsl:text>).jfields_JAnon10()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id9"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon11.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id10"/><xsl:text>).jfields_JAnon11()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id10"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon12.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id11"/><xsl:text>).jfields_JAnon12()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id11"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon13.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id12"/><xsl:text>).jfields_JAnon13()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id12"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon14.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id13"/><xsl:text>).jfields_JAnon14()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id13"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon15.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id14"/><xsl:text>).jfields_JAnon15()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id14"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon16.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id15"/><xsl:text>).jfields_JAnon16()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id15"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon17.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id16"/><xsl:text>).jfields_JAnon17()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id16"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon18.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id17"/><xsl:text>).jfields_JAnon18()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id17"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon19.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id18"/><xsl:text>).jfields_JAnon19()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id18"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon20.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id19"/><xsl:text>).jfields_JAnon20()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id19"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon21.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id20"/><xsl:text>).jfields_JAnon21()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id20"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon22.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id21"/><xsl:text>).jfields_JAnon22()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id21"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon23.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id22"/><xsl:text>).jfields_JAnon23()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id22"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon24.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id23"/><xsl:text>).jfields_JAnon24()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id23"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon25.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id24"/><xsl:text>).jfields_JAnon25()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id24"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon26.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id25"/><xsl:text>).jfields_JAnon26()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id25"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>
        self.gdNodes_pGD0SpecialAnimationConditionGDNodes.runnableList.add_1(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>])
        if JThrowable.any_pending and JThrowable.pending != null: break
        var NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon28.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id26"/><xsl:text>).jfields_JAnon28()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id26"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon29.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id27"/><xsl:text>).jfields_JAnon29()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id27"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>
        self.gdNodes_pGD0SpecialAnimationConditionGDNodes.runnableList.add_1(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>])
        if JThrowable.any_pending and JThrowable.pending != null: break
        var NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon31.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id28"/><xsl:text>).jfields_JAnon31()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id28"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon32.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id29"/><xsl:text>).jfields_JAnon32()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id29"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>
        self.gdNodes_pGD0SpecialAnimationConditionGDNodes.runnableList.add_1(self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>])
        if JThrowable.any_pending and JThrowable.pending != null: break
        var NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon34.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id30"/><xsl:text>).jfields_JAnon34()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id30"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon35.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id31"/><xsl:text>).jfields_JAnon35()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id31"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon38.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id32"/><xsl:text>).jfields_JAnon38()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id32"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon39.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id33"/><xsl:text>).jfields_JAnon39()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id33"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon42.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id34"/><xsl:text>).jfields_JAnon42()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id34"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon43.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id35"/><xsl:text>).jfields_JAnon43()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id35"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon46.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id36"/><xsl:text>).jfields_JAnon46()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id36"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon47.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id37"/><xsl:text>).jfields_JAnon47()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id37"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon48.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id38"/><xsl:text>).jfields_JAnon48()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id38"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon49.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id39"/><xsl:text>).jfields_JAnon49()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id39"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon50.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id40"/><xsl:text>).jfields_JAnon50()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id40"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon51.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id41"/><xsl:text>).jfields_JAnon51()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id41"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon52.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id42"/><xsl:text>).jfields_JAnon52()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id42"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon53.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id43"/><xsl:text>).jfields_JAnon53()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id43"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon54.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id44"/><xsl:text>).jfields_JAnon54()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id44"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon55.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id45"/><xsl:text>).jfields_JAnon55()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id45"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon56.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id46"/><xsl:text>).jfields_JAnon56()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id46"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon57.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id47"/><xsl:text>).jfields_JAnon57()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id47"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon58.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id48"/><xsl:text>).jfields_JAnon58()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id48"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon59.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id49"/><xsl:text>).jfields_JAnon59()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id49"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> = GD0SpecialAnimationConditionGDNodes.JAnon60.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id50"/><xsl:text>).jfields_JAnon60()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id50"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>
        self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

class JAnon1 extends GDNode:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        self.gameGlobalsFactory = GameGlobalsFactory.getInstance_0()
        return self
    var gameGlobalsFactory = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if self.gameGlobalsFactory.newCanvas:
            self.logUtil.putF_3(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>, self, self.commonStrings.PROCESS)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN126147 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN126147
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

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
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: "
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (self.globals.invader1Count &lt; 9):
            super.processStatsE_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            if (self.globals.invader1Count &lt; 9):
                return true
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon3 extends GDNode:
    const jinterfaces_JAnon3 = " "
    const jclassname_JAnon3 = "JAnon3"
    var jouter = null
    static func jnew(o):
        var r = JAnon3.new()
        r.jouter = o
        return r
    func jfields_JAnon3():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: "
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (self.globals.invader1Count &lt; 9):
            super.processStatsE_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            if (self.globals.invader1Count &lt; 9):
                return true
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon4 extends GDNode:
    const jinterfaces_JAnon4 = " "
    const jclassname_JAnon4 = "JAnon4"
    var jouter = null
    static func jnew(o):
        var r = JAnon4.new()
        r.jouter = o
        return r
    func jfields_JAnon4():
        self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes = GDExtensionGDNodes.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gameTickTimeDelayHelper = null
    var gdUtil = null
    var gameGlobals = null
    var gdExtensionGDNodes = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[4])"/><xsl:text> - </xsl:text><xsl:value-of select="$id3"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,=,-1,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        if (self.gameGlobals.controlsTimeoutTime == (-1)):
            result = true
        else:
            pass
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processIndex_1(index):
        super.processIndexStats_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN130297 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN130297
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon5 extends GDNode:
    const jinterfaces_JAnon5 = " "
    const jclassname_JAnon5 = "JAnon5"
    var jouter = null
    static func jnew(o):
        var r = JAnon5.new()
        r.jouter = o
        return r
    func jfields_JAnon5():
        self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes = GDExtensionGDNodes.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gameTickTimeDelayHelper = null
    var gdUtil = null
    var gameGlobals = null
    var gdExtensionGDNodes = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[5])"/><xsl:text> - </xsl:text><xsl:value-of select="$id4"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        if (self.gameGlobals.controlsTimeoutTime &lt; (self.gameTickTimeDelayHelper.startTime - 3000)):
            result = true
        else:
            pass
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processIndex_1(index):
        super.processIndexStats_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN131841 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN131841
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon6 extends GDNode:
    const jinterfaces_JAnon6 = " "
    const jclassname_JAnon6 = "JAnon6"
    var jouter = null
    static func jnew(o):
        var r = JAnon6.new()
        r.jouter = o
        return r
    func jfields_JAnon6():
        self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        self.resources = GD0SpecialAnimationGDResources.getInstance_0()
        return self
    var gameTickTimeDelayHelper = null
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var resources = null
    var EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> = "Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id51"/><xsl:text> position=7 type=BuiltinCommonInstructions::Standard disable="
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[6])"/><xsl:text> - </xsl:text><xsl:value-of select="$id5"/><xsl:text> type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals.InvaderTimerTimeDelayHelper.delay = J.jd2i((((1000 * self.gdUtil.Variable_1_int(self.globals.delayNominator)) / self.gdUtil.GlobalVariable_1_int(self.gameGlobals.defaultDenominator))))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if self.globals.InvaderTimerTimeDelayHelper.isTime_1(self.gameTickTimeDelayHelper.startTime):
            return true
        else:
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN133400 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN133400
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon7 extends GDNode:
    const jinterfaces_JAnon7 = " "
    const jclassname_JAnon7 = "JAnon7"
    var jouter = null
    static func jnew(o):
        var r = JAnon7.new()
        r.jouter = o
        return r
    func jfields_JAnon7():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[7])"/><xsl:text> - </xsl:text><xsl:value-of select="$id6"/><xsl:text> type=BuiltinCommonInstructions::And parameters="
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = true
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>].process_0()):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>].process_0()):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if result:
            processSub_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = true
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if result:
            processMotionSub_2(motionGestureEvent, lastMotionGestureInput)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = true
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>].processGD_1(gameLayerArray)):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>].processGD_1(gameLayerArray)):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if result:
            processArraySub_1(gameLayerArray)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processSub_0():
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processMotionSub_2(motionGestureEvent, lastMotionGestureInput):
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processArraySub_1(gameLayerArray):
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processGD_1(self.gameGlobals.tempGameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>].processGD_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon8 extends GDNode:
    const jinterfaces_JAnon8 = " "
    const jclassname_JAnon8 = "JAnon8"
    var jouter = null
    static func jnew(o):
        var r = JAnon8.new()
        r.jouter = o
        return r
    func jfields_JAnon8():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[8])"/><xsl:text> - </xsl:text><xsl:value-of select="$id7"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (self.globals.bombCount &lt; self.gdUtil.Variable_1_int(self.globals.BOMB_MAX)):
            super.processStatsE_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader1GDGameLayer = gameLayerArray[4]
            var Invader1 = Invader1GDGameLayer.gdObject
            if (self.globals.bombCount &lt; self.gdUtil.Variable_1_int(self.globals.BOMB_MAX)):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon9 extends GDNode:
    const jinterfaces_JAnon9 = " "
    const jclassname_JAnon9 = "JAnon9"
    var jouter = null
    static func jnew(o):
        var r = JAnon9.new()
        r.jouter = o
        return r
    func jfields_JAnon9():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[9])"/><xsl:text> - </xsl:text><xsl:value-of select="$id8"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (self.globals.randomValue &lt; self.gdUtil.Variable_1_int(self.globals.bombFrequency)):
            super.processStatsE_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader1GDGameLayer = gameLayerArray[4]
            var Invader1 = Invader1GDGameLayer.gdObject
            if (self.globals.randomValue &lt; self.gdUtil.Variable_1_int(self.globals.bombFrequency)):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon10 extends GDNode:
    const jinterfaces_JAnon10 = " "
    const jclassname_JAnon10 = "JAnon10"
    var jouter = null
    static func jnew(o):
        var r = JAnon10.new()
        r.jouter = o
        return r
    func jfields_JAnon10():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[10])"/><xsl:text> - </xsl:text><xsl:value-of select="$id9"/><xsl:text> type=BuiltinCommonInstructions::And parameters="
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = true
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>].process_0()):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>].process_0()):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if result:
            processSub_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = true
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if result:
            processMotionSub_2(motionGestureEvent, lastMotionGestureInput)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = true
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>].processGD_1(gameLayerArray)):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>].processGD_1(gameLayerArray)):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if result:
            processArraySub_1(gameLayerArray)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processSub_0():
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processMotionSub_2(motionGestureEvent, lastMotionGestureInput):
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processArraySub_1(gameLayerArray):
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processGD_1(self.gameGlobals.tempGameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>].processGD_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon11 extends GDNode:
    const jinterfaces_JAnon11 = " "
    const jclassname_JAnon11 = "JAnon11"
    var jouter = null
    static func jnew(o):
        var r = JAnon11.new()
        r.jouter = o
        return r
    func jfields_JAnon11():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[11])"/><xsl:text> - </xsl:text><xsl:value-of select="$id10"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (self.globals.bombCount &lt; self.gdUtil.Variable_1_int(self.globals.BOMB_MAX)):
            super.processStatsE_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader2GDGameLayer = gameLayerArray[5]
            var Invader2 = Invader2GDGameLayer.gdObject
            if (self.globals.bombCount &lt; self.gdUtil.Variable_1_int(self.globals.BOMB_MAX)):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon12 extends GDNode:
    const jinterfaces_JAnon12 = " "
    const jclassname_JAnon12 = "JAnon12"
    var jouter = null
    static func jnew(o):
        var r = JAnon12.new()
        r.jouter = o
        return r
    func jfields_JAnon12():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[12])"/><xsl:text> - </xsl:text><xsl:value-of select="$id11"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (self.globals.randomValue &lt; self.gdUtil.Variable_1_int(self.globals.bombFrequency)):
            super.processStatsE_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader2GDGameLayer = gameLayerArray[5]
            var Invader2 = Invader2GDGameLayer.gdObject
            if (self.globals.randomValue &lt; self.gdUtil.Variable_1_int(self.globals.bombFrequency)):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon13 extends GDNode:
    const jinterfaces_JAnon13 = " "
    const jclassname_JAnon13 = "JAnon13"
    var jouter = null
    static func jnew(o):
        var r = JAnon13.new()
        r.jouter = o
        return r
    func jfields_JAnon13():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[13])"/><xsl:text> - </xsl:text><xsl:value-of select="$id12"/><xsl:text> type=BuiltinCommonInstructions::And parameters="
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = true
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>].process_0()):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>].process_0()):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if result:
            processSub_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = true
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if result:
            processMotionSub_2(motionGestureEvent, lastMotionGestureInput)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = true
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>].processGD_1(gameLayerArray)):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>].processGD_1(gameLayerArray)):
            result = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if result:
            processArraySub_1(gameLayerArray)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processSub_0():
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processMotionSub_2(motionGestureEvent, lastMotionGestureInput):
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processCreate_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processArraySub_1(gameLayerArray):
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processGD_1(self.gameGlobals.tempGameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>].processGD_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>].processGD_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processEnd_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon14 extends GDNode:
    const jinterfaces_JAnon14 = " "
    const jclassname_JAnon14 = "JAnon14"
    var jouter = null
    static func jnew(o):
        var r = JAnon14.new()
        r.jouter = o
        return r
    func jfields_JAnon14():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[14])"/><xsl:text> - </xsl:text><xsl:value-of select="$id13"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (self.globals.bombCount &lt; self.gdUtil.Variable_1_int(self.globals.BOMB_MAX)):
            super.processStatsE_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader3GDGameLayer = gameLayerArray[6]
            var Invader3 = Invader3GDGameLayer.gdObject
            if (self.globals.bombCount &lt; self.gdUtil.Variable_1_int(self.globals.BOMB_MAX)):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon15 extends GDNode:
    const jinterfaces_JAnon15 = " "
    const jclassname_JAnon15 = "JAnon15"
    var jouter = null
    static func jnew(o):
        var r = JAnon15.new()
        r.jouter = o
        return r
    func jfields_JAnon15():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[15])"/><xsl:text> - </xsl:text><xsl:value-of select="$id14"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (self.globals.randomValue &lt; self.gdUtil.Variable_1_int(self.globals.bombFrequency)):
            super.processStatsE_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var Invader3GDGameLayer = gameLayerArray[6]
            var Invader3 = Invader3GDGameLayer.gdObject
            if (self.globals.randomValue &lt; self.gdUtil.Variable_1_int(self.globals.bombFrequency)):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon16 extends GDNode:
    const jinterfaces_JAnon16 = " "
    const jclassname_JAnon16 = "JAnon16"
    var jouter = null
    static func jnew(o):
        var r = JAnon16.new()
        r.jouter = o
        return r
    func jfields_JAnon16():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes = GDExtensionGDNodes.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var gdExtensionGDNodes = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[16])"/><xsl:text> - </xsl:text><xsl:value-of select="$id15"/><xsl:text> type=PosX parameters=Enemy,&lt;,60,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var EnemyGDGameLayer = gameLayerArray[0]
            var Enemy = EnemyGDGameLayer.gdObject
            if (EnemyGDGameLayer.getXP_0() &lt; 60):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon17 extends GDNode:
    const jinterfaces_JAnon17 = " "
    const jclassname_JAnon17 = "JAnon17"
    var jouter = null
    static func jnew(o):
        var r = JAnon17.new()
        r.jouter = o
        return r
    func jfields_JAnon17():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[17])"/><xsl:text> - </xsl:text><xsl:value-of select="$id16"/><xsl:text> type=VarScene parameters=delayNominator,&amp;gt;,0.1,: "
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (float(self.globals.delayNominator) &gt; 0.1):
            super.processStatsE_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var EnemyGDGameLayer = gameLayerArray[0]
            var Enemy = EnemyGDGameLayer.gdObject
            if (float(self.globals.delayNominator) &gt; 0.1):
                return true
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon18 extends GDNode:
    const jinterfaces_JAnon18 = " "
    const jclassname_JAnon18 = "JAnon18"
    var jouter = null
    static func jnew(o):
        var r = JAnon18.new()
        r.jouter = o
        return r
    func jfields_JAnon18():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes = GDExtensionGDNodes.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var gdExtensionGDNodes = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[18])"/><xsl:text> - </xsl:text><xsl:value-of select="$id17"/><xsl:text> type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var EnemyGDGameLayer = gameLayerArray[0]
            var Enemy = EnemyGDGameLayer.gdObject
            if (EnemyGDGameLayer.getXP_0() &gt; self.gdUtil.SceneWindowWidth_0()):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon19 extends GDNode:
    const jinterfaces_JAnon19 = " "
    const jclassname_JAnon19 = "JAnon19"
    var jouter = null
    static func jnew(o):
        var r = JAnon19.new()
        r.jouter = o
        return r
    func jfields_JAnon19():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[19])"/><xsl:text> - </xsl:text><xsl:value-of select="$id18"/><xsl:text> type=CollisionNP parameters=Enemy,Base,,,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var EnemySize2 = self.globals.EnemyGDGameLayerListOfList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if true:
            var EnemyIndex2 = 0
            while (EnemyIndex2 &lt; EnemySize2):
                var gdGameLayerList2 = (self.globals.EnemyGDGameLayerListOfList.get_1(EnemyIndex2))
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var gdGameLayerList = self.globals.BaseGDGameLayerList
                var index2 = 0
                while (index2 &lt; gdGameLayerList2.size_0()):
                    var initialSize2 = gdGameLayerList2.size_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    var gameLayer2 = gdGameLayerList2.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    var index = 0
                    while (index &lt; gdGameLayerList.size_0()):
                        var initialSize = gdGameLayerList.size_0()
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        var gameLayer = gdGameLayerList.get_1(index)
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                            if gameLayer2.isDestroyed_0():
                                self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                                if JThrowable.any_pending and JThrowable.pending != null: return false
                                return result
                            if JThrowable.any_pending and JThrowable.pending != null: return false
                            self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[1] = gameLayer
                            self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[44] = gameLayer
                            result = true
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        if (initialSize &gt; gdGameLayerList.size_0()):
                            index = J.jint(index - 1)
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        index = J.jint(index + 1)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    if (initialSize2 &gt; gdGameLayerList2.size_0()):
                        index2 = J.jint(index2 - 1)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    index2 = J.jint(index2 + 1)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                EnemyIndex2 = J.jint(EnemyIndex2 + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processIndex_1(index3):
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var EnemySize2 = self.globals.EnemyGDGameLayerListOfList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if true:
            var EnemyIndex2 = 0
            while (EnemyIndex2 &lt; EnemySize2):
                var gdGameLayerList2 = (self.globals.EnemyGDGameLayerListOfList.get_1(EnemyIndex2))
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var gdGameLayerList = self.globals.BaseGDGameLayerList
                var gameLayer2 = gdGameLayerList2.get_1(index3)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var index = 0
                while (index &lt; gdGameLayerList.size_0()):
                    var initialSize = gdGameLayerList.size_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    var gameLayer = gdGameLayerList.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                        if gameLayer2.isDestroyed_0():
                            self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                            if JThrowable.any_pending and JThrowable.pending != null: return false
                            return result
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                        self.gameGlobals.tempGameLayerArray[1] = gameLayer
                        self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                        self.gameGlobals.tempGameLayerArray[44] = gameLayer
                        result = true
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    if (initialSize &gt; gdGameLayerList.size_0()):
                        index = J.jint(index - 1)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    index = J.jint(index + 1)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                EnemyIndex2 = J.jint(EnemyIndex2 + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        var result = false
        while true:
            var BaseGDGameLayerList = self.globals.BaseGDGameLayerList
            if (BaseGDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var BaseGDGameLayer25 = BaseGDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var Base25 = BaseGDGameLayer25.gdObject
            var sizeG = self.globals.EnemyGDGameLayerListOfList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var indexG = 0
                while (indexG &lt; sizeG):
                    var EnemyGDGameLayerList = self.globals.EnemyGDGameLayerListOfList.get_1(indexG)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (EnemyGDGameLayerList.size_0() == 0):
                        return false
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var EnemyGDGameLayer = EnemyGDGameLayerList.get_1(0)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var Enemy = EnemyGDGameLayer.gdObject
                    if BaseGDGameLayer25.getCollidableInferface_0().isCollision_2(BaseGDGameLayer25, EnemyGDGameLayer):
                        if BaseGDGameLayer25.isDestroyed_0():
                            self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>) + J.jstrs(" GD Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            return result
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        gameLayerArray[0] = EnemyGDGameLayer
                        gameLayerArray[44] = BaseGDGameLayer25
                        result = true
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    indexG = J.jint(indexG + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon20 extends GDNode:
    const jinterfaces_JAnon20 = " "
    const jclassname_JAnon20 = "JAnon20"
    var jouter = null
    static func jnew(o):
        var r = JAnon20.new()
        r.jouter = o
        return r
    func jfields_JAnon20():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[20])"/><xsl:text> - </xsl:text><xsl:value-of select="$id19"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,3,: "
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (self.globals.enemyCount &lt; 3):
            super.processStatsE_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            if (self.globals.enemyCount &lt; 3):
                return true
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon21 extends GDNode:
    const jinterfaces_JAnon21 = " "
    const jclassname_JAnon21 = "JAnon21"
    var jouter = null
    static func jnew(o):
        var r = JAnon21.new()
        r.jouter = o
        return r
    func jfields_JAnon21():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[21])"/><xsl:text> - </xsl:text><xsl:value-of select="$id20"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,7,: "
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (self.globals.enemyCount &lt; 7):
            super.processStatsE_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            if (self.globals.enemyCount &lt; 7):
                return true
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon22 extends GDNode:
    const jinterfaces_JAnon22 = " "
    const jclassname_JAnon22 = "JAnon22"
    var jouter = null
    static func jnew(o):
        var r = JAnon22.new()
        r.jouter = o
        return r
    func jfields_JAnon22():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[22])"/><xsl:text> - </xsl:text><xsl:value-of select="$id21"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,12,: "
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (self.globals.enemyCount &lt; 12):
            super.processStatsE_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            if (self.globals.enemyCount &lt; 12):
                return true
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon23 extends GDNode:
    const jinterfaces_JAnon23 = " "
    const jclassname_JAnon23 = "JAnon23"
    var jouter = null
    static func jnew(o):
        var r = JAnon23.new()
        r.jouter = o
        return r
    func jfields_JAnon23():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[23])"/><xsl:text> - </xsl:text><xsl:value-of select="$id22"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,18,: "
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (self.globals.enemyCount &lt; 18):
            super.processStatsE_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            if (self.globals.enemyCount &lt; 18):
                return true
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon24 extends GDNode:
    const jinterfaces_JAnon24 = " "
    const jclassname_JAnon24 = "JAnon24"
    var jouter = null
    static func jnew(o):
        var r = JAnon24.new()
        r.jouter = o
        return r
    func jfields_JAnon24():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[24])"/><xsl:text> - </xsl:text><xsl:value-of select="$id23"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,23,: "
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (self.globals.enemyCount &lt; 23):
            super.processStatsE_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            if (self.globals.enemyCount &lt; 23):
                return true
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon25 extends GDNode:
    const jinterfaces_JAnon25 = " "
    const jclassname_JAnon25 = "JAnon25"
    var jouter = null
    static func jnew(o):
        var r = JAnon25.new()
        r.jouter = o
        return r
    func jfields_JAnon25():
        self.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var touchMotionGestureFactory = null
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[25])"/><xsl:text> - </xsl:text><xsl:value-of select="$id24"/><xsl:text> type=SourisBouton parameters=,Left,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    var released = true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if J.jsame(motionGestureEvent.getMotionGesture_0(), self.touchMotionGestureFactory.RELEASED):
            self.released = true
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if J.jsame(motionGestureEvent.getMotionGesture_0(), self.touchMotionGestureFactory.PRESSED):
            self.released = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if self.released:
            return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processReleased_0():
        processReleasedStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>].processReleased_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>].processReleased_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>].processReleased_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>].processReleased_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>].processReleased_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>].processReleased_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>].processReleased_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>].processReleased_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD_1(gameLayerArray):
        while true:
            var jreturnN169026 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN169026
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon26 extends GDNode:
    const jinterfaces_JAnon26 = " "
    const jclassname_JAnon26 = "JAnon26"
    var jouter = null
    static func jnew(o):
        var r = JAnon26.new()
        r.jouter = o
        return r
    func jfields_JAnon26():
        self.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance_0()
        self.rectangleCollisionUtil = RectangleCollisionUtil.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        self.runnable = GD0SpecialAnimationConditionGDNodes.JAnon27.jnew(self).jinit_ABRunnable_0().jfields_JAnon27()
        return self
    var touchMotionGestureFactory = null
    var rectangleCollisionUtil = null
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id25"/><xsl:text> type=SourisSurObjet parameters=Left,,yes,,"
    var runnable = null
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.currentRunnable = self.runnable
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var size = self.globals.LeftGDGameLayerList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                gameLayer = self.globals.LeftGDGameLayerList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var point = motionGestureEvent.getCurrentPoint_0()
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if self.rectangleCollisionUtil.isInside_6(gameLayer.getXP_0(), (((int(gameLayer.getYP_0() - 2) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), gameLayer.getX2_0(), (((int(gameLayer.getY2_0() + 2) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), point.getX_0(), point.getY_0()):
                    if J.jsame(lastMotionGestureInput, self.touchMotionGestureFactory.PRESSED):
                        return process_0()
                    elif J.jsame(lastMotionGestureInput, self.touchMotionGestureFactory.RELEASED):
                        processReleased_0()
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                else:
                    processReleased_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processReleased_0():
        super.processReleasedStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if not J.jsame(self.currentRunnable, NullRunnable.getInstance_0()):
            self.currentRunnable = NullRunnable.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>].processReleased_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN171808 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN171808
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon27 extends ABRunnable:
    const jinterfaces_JAnon27 = " "
    const jclassname_JAnon27 = "JAnon27"
    var jouter = null
    static func jnew(o):
        var r = JAnon27.new()
        r.jouter = o
        return r
    func jfields_JAnon27():
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        self.logUtil = LogUtil.getInstance_0()
        self.commonStrings = CommonStrings.getInstance_0()
        self.gdNodeStatsFactory = GDNodeStatsFactory.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        return self
    var globals = null
    var logUtil = null
    var commonStrings = null
    var gdNodeStatsFactory = null
    var gdUtil = null
    var gameGlobals = null
    
    func run_0():
        while true:
            self.gdNodeStatsFactory.push_2(0, </xsl:text><xsl:value-of select="$id25"/><xsl:text>)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>].process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.gdNodeStatsFactory.push_2(1, </xsl:text><xsl:value-of select="$id25"/><xsl:text>)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs("Runnable")), self, self.commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon28 extends GDNode:
    const jinterfaces_JAnon28 = " "
    const jclassname_JAnon28 = "JAnon28"
    var jouter = null
    static func jnew(o):
        var r = JAnon28.new()
        r.jouter = o
        return r
    func jfields_JAnon28():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes = GDExtensionGDNodes.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var gdExtensionGDNodes = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[27])"/><xsl:text> - </xsl:text><xsl:value-of select="$id26"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var size = self.globals.ShipGDGameLayerList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var ShipGDGameLayer = null
        var Ship = null
        if true:
            var index = 0
            while (index &lt; size):
                ShipGDGameLayer = self.globals.ShipGDGameLayerList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                Ship = ShipGDGameLayer.gdObject
                if (ShipGDGameLayer.getXP_0() &gt; 50):
                    return true
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            if true:
                JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon29 extends GDNode:
    const jinterfaces_JAnon29 = " "
    const jclassname_JAnon29 = "JAnon29"
    var jouter = null
    static func jnew(o):
        var r = JAnon29.new()
        r.jouter = o
        return r
    func jfields_JAnon29():
        self.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance_0()
        self.rectangleCollisionUtil = RectangleCollisionUtil.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        self.runnable = GD0SpecialAnimationConditionGDNodes.JAnon30.jnew(self).jinit_ABRunnable_0().jfields_JAnon30()
        return self
    var touchMotionGestureFactory = null
    var rectangleCollisionUtil = null
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[28])"/><xsl:text> - </xsl:text><xsl:value-of select="$id27"/><xsl:text> type=SourisSurObjet parameters=Right,,yes,,"
    var runnable = null
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.currentRunnable = self.runnable
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var size = self.globals.RightGDGameLayerList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                gameLayer = self.globals.RightGDGameLayerList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var point = motionGestureEvent.getCurrentPoint_0()
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if self.rectangleCollisionUtil.isInside_6(gameLayer.getXP_0(), (((int(gameLayer.getYP_0() - 2) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), gameLayer.getX2_0(), (((int(gameLayer.getY2_0() + 2) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), point.getX_0(), point.getY_0()):
                    if J.jsame(lastMotionGestureInput, self.touchMotionGestureFactory.PRESSED):
                        return process_0()
                    elif J.jsame(lastMotionGestureInput, self.touchMotionGestureFactory.RELEASED):
                        processReleased_0()
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                else:
                    processReleased_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processReleased_0():
        super.processReleasedStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if not J.jsame(self.currentRunnable, NullRunnable.getInstance_0()):
            self.currentRunnable = NullRunnable.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>].processReleased_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN176271 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN176271
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon30 extends ABRunnable:
    const jinterfaces_JAnon30 = " "
    const jclassname_JAnon30 = "JAnon30"
    var jouter = null
    static func jnew(o):
        var r = JAnon30.new()
        r.jouter = o
        return r
    func jfields_JAnon30():
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        self.logUtil = LogUtil.getInstance_0()
        self.commonStrings = CommonStrings.getInstance_0()
        self.gdNodeStatsFactory = GDNodeStatsFactory.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        return self
    var globals = null
    var logUtil = null
    var commonStrings = null
    var gdNodeStatsFactory = null
    var gdUtil = null
    var gameGlobals = null
    
    func run_0():
        while true:
            self.gdNodeStatsFactory.push_2(0, </xsl:text><xsl:value-of select="$id27"/><xsl:text>)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>].process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.gdNodeStatsFactory.push_2(1, </xsl:text><xsl:value-of select="$id27"/><xsl:text>)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs("Runnable")), self, self.commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon31 extends GDNode:
    const jinterfaces_JAnon31 = " "
    const jclassname_JAnon31 = "JAnon31"
    var jouter = null
    static func jnew(o):
        var r = JAnon31.new()
        r.jouter = o
        return r
    func jfields_JAnon31():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes = GDExtensionGDNodes.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var gdExtensionGDNodes = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[29])"/><xsl:text> - </xsl:text><xsl:value-of select="$id28"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var size = self.globals.ShipGDGameLayerList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var ShipGDGameLayer = null
        var Ship = null
        if true:
            var index = 0
            while (index &lt; size):
                ShipGDGameLayer = self.globals.ShipGDGameLayerList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                Ship = ShipGDGameLayer.gdObject
                if (ShipGDGameLayer.getXP_0() &lt; self.gdUtil.SceneWindowWidth_0()):
                    return true
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            if true:
                JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon32 extends GDNode:
    const jinterfaces_JAnon32 = " "
    const jclassname_JAnon32 = "JAnon32"
    var jouter = null
    static func jnew(o):
        var r = JAnon32.new()
        r.jouter = o
        return r
    func jfields_JAnon32():
        self.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance_0()
        self.rectangleCollisionUtil = RectangleCollisionUtil.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        self.runnable = GD0SpecialAnimationConditionGDNodes.JAnon33.jnew(self).jinit_ABRunnable_0().jfields_JAnon33()
        return self
    var touchMotionGestureFactory = null
    var rectangleCollisionUtil = null
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[30])"/><xsl:text> - </xsl:text><xsl:value-of select="$id29"/><xsl:text> type=SourisSurObjet parameters=Fire,,yes,,"
    var runnable = null
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.currentRunnable = self.runnable
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var size = self.globals.FireGDGameLayerList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var gameLayer = null
        if true:
            var index = 0
            while (index &lt; size):
                gameLayer = self.globals.FireGDGameLayerList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var point = motionGestureEvent.getCurrentPoint_0()
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if self.rectangleCollisionUtil.isInside_6(gameLayer.getXP_0(), (((int(gameLayer.getYP_0() - 2) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), gameLayer.getX2_0(), (((int(gameLayer.getY2_0() + 2) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), point.getX_0(), point.getY_0()):
                    if J.jsame(lastMotionGestureInput, self.touchMotionGestureFactory.PRESSED):
                        return process_0()
                    elif J.jsame(lastMotionGestureInput, self.touchMotionGestureFactory.RELEASED):
                        processReleased_0()
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                else:
                    processReleased_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processReleased_0():
        super.processReleasedStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if not J.jsame(self.currentRunnable, NullRunnable.getInstance_0()):
            self.currentRunnable = NullRunnable.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>].processReleased_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN180749 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN180749
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon33 extends ABRunnable:
    const jinterfaces_JAnon33 = " "
    const jclassname_JAnon33 = "JAnon33"
    var jouter = null
    static func jnew(o):
        var r = JAnon33.new()
        r.jouter = o
        return r
    func jfields_JAnon33():
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        self.logUtil = LogUtil.getInstance_0()
        self.commonStrings = CommonStrings.getInstance_0()
        self.gdNodeStatsFactory = GDNodeStatsFactory.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        return self
    var globals = null
    var logUtil = null
    var commonStrings = null
    var gdNodeStatsFactory = null
    var gdUtil = null
    var gameGlobals = null
    
    func run_0():
        while true:
            self.gdNodeStatsFactory.push_2(0, </xsl:text><xsl:value-of select="$id29"/><xsl:text>)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>].process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.gdNodeStatsFactory.push_2(1, </xsl:text><xsl:value-of select="$id29"/><xsl:text>)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs("Runnable")), self, self.commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon34 extends GDNode:
    const jinterfaces_JAnon34 = " "
    const jclassname_JAnon34 = "JAnon34"
    var jouter = null
    static func jnew(o):
        var r = JAnon34.new()
        r.jouter = o
        return r
    func jfields_JAnon34():
        self.groupLayerManagerListener = GroupLayerManagerListener.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var groupLayerManagerListener = null
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[31])"/><xsl:text> - </xsl:text><xsl:value-of select="$id30"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = processC_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN182125 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN182125
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processC_0():
        var size = self.groupLayerManagerListener.getGroupSize_1(self.globals.BulletGroupInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (size &lt; 1):
            return true
        else:
            return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon35 extends GDNode:
    const jinterfaces_JAnon35 = " "
    const jclassname_JAnon35 = "JAnon35"
    var jouter = null
    static func jnew(o):
        var r = JAnon35.new()
        r.jouter = o
        return r
    func jfields_JAnon35():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[32])"/><xsl:text> - </xsl:text><xsl:value-of select="$id31"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.logUtil.putF_3(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>, self, self.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals.inputProcessorArray[Canvas.jget_LEFT()] = GD0SpecialAnimationConditionGDNodes.JAnon36.jnew(self).jinit_GDRGameInputProcessor_0().jfields_JAnon36()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var size = InputFactory.getInstance_0().MAX
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if true:
            var index = 0
            while (index &lt; size):
                if (index != Canvas.jget_LEFT()):
                    self.globals.unmappedInputProcessorArray[index] = GD0SpecialAnimationConditionGDNodes.JAnon37.jnew(self).jinit_GameInputProcessor_0().jfields_JAnon37()
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>] = GDNode.new().jinit_GDNode_1(</xsl:text><xsl:value-of select="$id31"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN184999 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN184999
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon36 extends GDRGameInputProcessor:
    const jinterfaces_JAnon36 = " "
    const jclassname_JAnon36 = "JAnon36"
    var jouter = null
    static func jnew(o):
        var r = JAnon36.new()
        r.jouter = o
        return r
    func jfields_JAnon36():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var hasPressed = false
    
    func processEvent_2(allbinaryLayerManager, gameKeyEvent):
        self.releasedGameInputProcessor.processEvent_2(allbinaryLayerManager, gameKeyEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent):
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>].processReleased_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.releasedGameInputProcessor.processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon37 extends GameInputProcessor:
    const jinterfaces_JAnon37 = " "
    const jclassname_JAnon37 = "JAnon37"
    var jouter = null
    static func jnew(o):
        var r = JAnon37.new()
        r.jouter = o
        return r
    func jfields_JAnon37():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var hasPressed = false
    
    func processEvent_2(allbinaryLayerManager, gameKeyEvent):
        pass
    
    func processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent):
        pass
    
    func process_2(allbinaryLayerManager, keyAsInteger):
        pass
    
    func processReleased_2(allbinaryLayerManager, keyAsInteger):
        pass

class JAnon38 extends GDNode:
    const jinterfaces_JAnon38 = " "
    const jclassname_JAnon38 = "JAnon38"
    var jouter = null
    static func jnew(o):
        var r = JAnon38.new()
        r.jouter = o
        return r
    func jfields_JAnon38():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes = GDExtensionGDNodes.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var gdExtensionGDNodes = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[33])"/><xsl:text> - </xsl:text><xsl:value-of select="$id32"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var size = self.globals.ShipGDGameLayerList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var ShipGDGameLayer = null
        var Ship = null
        if true:
            var index = 0
            while (index &lt; size):
                ShipGDGameLayer = self.globals.ShipGDGameLayerList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                Ship = ShipGDGameLayer.gdObject
                if (ShipGDGameLayer.getXP_0() &gt; 50):
                    return true
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            if true:
                JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon39 extends GDNode:
    const jinterfaces_JAnon39 = " "
    const jclassname_JAnon39 = "JAnon39"
    var jouter = null
    static func jnew(o):
        var r = JAnon39.new()
        r.jouter = o
        return r
    func jfields_JAnon39():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[34])"/><xsl:text> - </xsl:text><xsl:value-of select="$id33"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.logUtil.putF_3(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>, self, self.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals.inputProcessorArray[Canvas.jget_RIGHT()] = GD0SpecialAnimationConditionGDNodes.JAnon40.jnew(self).jinit_GDRGameInputProcessor_0().jfields_JAnon40()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var size = InputFactory.getInstance_0().MAX
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if true:
            var index = 0
            while (index &lt; size):
                if (index != Canvas.jget_RIGHT()):
                    self.globals.unmappedInputProcessorArray[index] = GD0SpecialAnimationConditionGDNodes.JAnon41.jnew(self).jinit_GameInputProcessor_0().jfields_JAnon41()
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>] = GDNode.new().jinit_GDNode_1(</xsl:text><xsl:value-of select="$id33"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN189288 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN189288
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon40 extends GDRGameInputProcessor:
    const jinterfaces_JAnon40 = " "
    const jclassname_JAnon40 = "JAnon40"
    var jouter = null
    static func jnew(o):
        var r = JAnon40.new()
        r.jouter = o
        return r
    func jfields_JAnon40():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var hasPressed = false
    
    func processEvent_2(allbinaryLayerManager, gameKeyEvent):
        self.releasedGameInputProcessor.processEvent_2(allbinaryLayerManager, gameKeyEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent):
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>].processReleased_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.releasedGameInputProcessor.processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon41 extends GameInputProcessor:
    const jinterfaces_JAnon41 = " "
    const jclassname_JAnon41 = "JAnon41"
    var jouter = null
    static func jnew(o):
        var r = JAnon41.new()
        r.jouter = o
        return r
    func jfields_JAnon41():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var hasPressed = false
    
    func processEvent_2(allbinaryLayerManager, gameKeyEvent):
        pass
    
    func processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent):
        pass
    
    func process_2(allbinaryLayerManager, keyAsInteger):
        pass
    
    func processReleased_2(allbinaryLayerManager, keyAsInteger):
        pass

class JAnon42 extends GDNode:
    const jinterfaces_JAnon42 = " "
    const jclassname_JAnon42 = "JAnon42"
    var jouter = null
    static func jnew(o):
        var r = JAnon42.new()
        r.jouter = o
        return r
    func jfields_JAnon42():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes = GDExtensionGDNodes.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var gdExtensionGDNodes = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[35])"/><xsl:text> - </xsl:text><xsl:value-of select="$id34"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var size = self.globals.ShipGDGameLayerList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var ShipGDGameLayer = null
        var Ship = null
        if true:
            var index = 0
            while (index &lt; size):
                ShipGDGameLayer = self.globals.ShipGDGameLayerList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                Ship = ShipGDGameLayer.gdObject
                if (ShipGDGameLayer.getXP_0() &lt; (((int(self.gdUtil.SceneWindowWidth_0() - 50) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)):
                    return true
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            if true:
                JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon43 extends GDNode:
    const jinterfaces_JAnon43 = " "
    const jclassname_JAnon43 = "JAnon43"
    var jouter = null
    static func jnew(o):
        var r = JAnon43.new()
        r.jouter = o
        return r
    func jfields_JAnon43():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[36])"/><xsl:text> - </xsl:text><xsl:value-of select="$id35"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.logUtil.putF_3(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>, self, self.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals.inputProcessorArray[Canvas.jget_KEY_NUM0()] = GD0SpecialAnimationConditionGDNodes.JAnon44.jnew(self).jinit_GDRGameInputProcessor_0().jfields_JAnon44()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var size = InputFactory.getInstance_0().MAX
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if true:
            var index = 0
            while (index &lt; size):
                if (index != Canvas.jget_KEY_NUM0()):
                    self.globals.unmappedInputProcessorArray[index] = GD0SpecialAnimationConditionGDNodes.JAnon45.jnew(self).jinit_GameInputProcessor_0().jfields_JAnon45()
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>] = GDNode.new().jinit_GDNode_1(</xsl:text><xsl:value-of select="$id35"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN193601 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN193601
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon44 extends GDRGameInputProcessor:
    const jinterfaces_JAnon44 = " "
    const jclassname_JAnon44 = "JAnon44"
    var jouter = null
    static func jnew(o):
        var r = JAnon44.new()
        r.jouter = o
        return r
    func jfields_JAnon44():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var hasPressed = false
    
    func processEvent_2(allbinaryLayerManager, gameKeyEvent):
        self.releasedGameInputProcessor.processEvent_2(allbinaryLayerManager, gameKeyEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent):
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>].processReleased_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.releasedGameInputProcessor.processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon45 extends GameInputProcessor:
    const jinterfaces_JAnon45 = " "
    const jclassname_JAnon45 = "JAnon45"
    var jouter = null
    static func jnew(o):
        var r = JAnon45.new()
        r.jouter = o
        return r
    func jfields_JAnon45():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var hasPressed = false
    
    func processEvent_2(allbinaryLayerManager, gameKeyEvent):
        pass
    
    func processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent):
        pass
    
    func process_2(allbinaryLayerManager, keyAsInteger):
        pass
    
    func processReleased_2(allbinaryLayerManager, keyAsInteger):
        pass

class JAnon46 extends GDNode:
    const jinterfaces_JAnon46 = " "
    const jclassname_JAnon46 = "JAnon46"
    var jouter = null
    static func jnew(o):
        var r = JAnon46.new()
        r.jouter = o
        return r
    func jfields_JAnon46():
        self.groupLayerManagerListener = GroupLayerManagerListener.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var groupLayerManagerListener = null
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[37])"/><xsl:text> - </xsl:text><xsl:value-of select="$id36"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = processC_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN194901 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN194901
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processC_0():
        var size = self.groupLayerManagerListener.getGroupSize_1(self.globals.BulletGroupInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (size &lt; 1):
            return true
        else:
            return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon47 extends GDNode:
    const jinterfaces_JAnon47 = " "
    const jclassname_JAnon47 = "JAnon47"
    var jouter = null
    static func jnew(o):
        var r = JAnon47.new()
        r.jouter = o
        return r
    func jfields_JAnon47():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[38])"/><xsl:text> - </xsl:text><xsl:value-of select="$id37"/><xsl:text> type=CollisionNP parameters=Bullet,Enemy,,,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var gdGameLayerList2 = self.globals.BulletGDGameLayerList
        var EnemySize3 = self.globals.EnemyGDGameLayerListOfList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if true:
            var EnemyIndex3 = 0
            while (EnemyIndex3 &lt; EnemySize3):
                var gdGameLayerList = (self.globals.EnemyGDGameLayerListOfList.get_1(EnemyIndex3))
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var index2 = 0
                while (index2 &lt; gdGameLayerList2.size_0()):
                    var initialSize2 = gdGameLayerList2.size_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    var gameLayer2 = gdGameLayerList2.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    var index = 0
                    while (index &lt; gdGameLayerList.size_0()):
                        var initialSize = gdGameLayerList.size_0()
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        var gameLayer = gdGameLayerList.get_1(index)
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                            if gameLayer2.isDestroyed_0():
                                self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                                if JThrowable.any_pending and JThrowable.pending != null: return false
                                return result
                            if JThrowable.any_pending and JThrowable.pending != null: return false
                            self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[1] = gameLayer
                            self.gameGlobals.tempGameLayerArray[9] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[25] = gameLayer
                            result = true
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        if (initialSize &gt; gdGameLayerList.size_0()):
                            index = J.jint(index - 1)
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        index = J.jint(index + 1)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    if (initialSize2 &gt; gdGameLayerList2.size_0()):
                        index2 = J.jint(index2 - 1)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    index2 = J.jint(index2 + 1)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                EnemyIndex3 = J.jint(EnemyIndex3 + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processIndex_1(index3):
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var gdGameLayerList2 = self.globals.BulletGDGameLayerList
        var EnemySize3 = self.globals.EnemyGDGameLayerListOfList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if true:
            var EnemyIndex3 = 0
            while (EnemyIndex3 &lt; EnemySize3):
                var gdGameLayerList = (self.globals.EnemyGDGameLayerListOfList.get_1(EnemyIndex3))
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var gameLayer2 = gdGameLayerList2.get_1(index3)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var index = 0
                while (index &lt; gdGameLayerList.size_0()):
                    var initialSize = gdGameLayerList.size_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    var gameLayer = gdGameLayerList.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                        if gameLayer2.isDestroyed_0():
                            self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                            if JThrowable.any_pending and JThrowable.pending != null: return false
                            return result
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                        self.gameGlobals.tempGameLayerArray[1] = gameLayer
                        self.gameGlobals.tempGameLayerArray[9] = gameLayer2
                        self.gameGlobals.tempGameLayerArray[25] = gameLayer
                        result = true
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    if (initialSize &gt; gdGameLayerList.size_0()):
                        index = J.jint(index - 1)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    index = J.jint(index + 1)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                EnemyIndex3 = J.jint(EnemyIndex3 + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        var result = false
        while true:
            var BulletGDGameLayerList = self.globals.BulletGDGameLayerList
            if (BulletGDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var BulletGDGameLayer = BulletGDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var Bullet = BulletGDGameLayer.gdObject
            var sizeG25 = self.globals.EnemyGDGameLayerListOfList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var indexG25 = 0
                while (indexG25 &lt; sizeG25):
                    var EnemyGDGameLayerList25 = self.globals.EnemyGDGameLayerListOfList.get_1(indexG25)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (EnemyGDGameLayerList25.size_0() == 0):
                        return false
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var EnemyGDGameLayer25 = EnemyGDGameLayerList25.get_1(0)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var Enemy25 = EnemyGDGameLayer25.gdObject
                    if EnemyGDGameLayer25.getCollidableInferface_0().isCollision_2(EnemyGDGameLayer25, BulletGDGameLayer):
                        if EnemyGDGameLayer25.isDestroyed_0():
                            self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>) + J.jstrs(" GD Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            return result
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        gameLayerArray[9] = BulletGDGameLayer
                        gameLayerArray[25] = EnemyGDGameLayer25
                        result = true
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    indexG25 = J.jint(indexG25 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon48 extends GDNode:
    const jinterfaces_JAnon48 = " "
    const jclassname_JAnon48 = "JAnon48"
    var jouter = null
    static func jnew(o):
        var r = JAnon48.new()
        r.jouter = o
        return r
    func jfields_JAnon48():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[39])"/><xsl:text> - </xsl:text><xsl:value-of select="$id38"/><xsl:text> type=CollisionNP parameters=Bullet,Bomb,,,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var gdGameLayerList2 = self.globals.BulletGDGameLayerList
        var gdGameLayerList = self.globals.BombGDGameLayerList
        var index2 = 0
        while (index2 &lt; gdGameLayerList2.size_0()):
            var initialSize2 = gdGameLayerList2.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var gameLayer2 = gdGameLayerList2.get_1(index2)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var index = 0
            while (index &lt; gdGameLayerList.size_0()):
                var initialSize = gdGameLayerList.size_0()
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var gameLayer = gdGameLayerList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                    if gameLayer2.isDestroyed_0():
                        self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        return result
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                    self.gameGlobals.tempGameLayerArray[1] = gameLayer
                    self.gameGlobals.tempGameLayerArray[9] = gameLayer2
                    self.gameGlobals.tempGameLayerArray[41] = gameLayer
                    result = true
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if (initialSize &gt; gdGameLayerList.size_0()):
                    index = J.jint(index - 1)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (initialSize2 &gt; gdGameLayerList2.size_0()):
                index2 = J.jint(index2 - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index2 = J.jint(index2 + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processIndex_1(index3):
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var gdGameLayerList2 = self.globals.BulletGDGameLayerList
        var gdGameLayerList = self.globals.BombGDGameLayerList
        var gameLayer2 = gdGameLayerList2.get_1(index3)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var index = 0
        while (index &lt; gdGameLayerList.size_0()):
            var initialSize = gdGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var gameLayer = gdGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                if gameLayer2.isDestroyed_0():
                    self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    return result
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                self.gameGlobals.tempGameLayerArray[1] = gameLayer
                self.gameGlobals.tempGameLayerArray[9] = gameLayer2
                self.gameGlobals.tempGameLayerArray[41] = gameLayer
                result = true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (initialSize &gt; gdGameLayerList.size_0()):
                index = J.jint(index - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        var result = false
        while true:
            var BulletGDGameLayerList = self.globals.BulletGDGameLayerList
            if (BulletGDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var BulletGDGameLayer = BulletGDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var Bullet = BulletGDGameLayer.gdObject
            var BombGDGameLayerList = self.globals.BombGDGameLayerList
            if (BombGDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var BombGDGameLayer25 = BombGDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var Bomb25 = BombGDGameLayer25.gdObject
            if BombGDGameLayer25.getCollidableInferface_0().isCollision_2(BombGDGameLayer25, BulletGDGameLayer):
                if BombGDGameLayer25.isDestroyed_0():
                    self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>) + J.jstrs(" GD Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return result
                if JThrowable.any_pending and JThrowable.pending != null: break
                gameLayerArray[9] = BulletGDGameLayer
                gameLayerArray[41] = BombGDGameLayer25
                result = true
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon49 extends GDNode:
    const jinterfaces_JAnon49 = " "
    const jclassname_JAnon49 = "JAnon49"
    var jouter = null
    static func jnew(o):
        var r = JAnon49.new()
        r.jouter = o
        return r
    func jfields_JAnon49():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[40])"/><xsl:text> - </xsl:text><xsl:value-of select="$id39"/><xsl:text> type=CollisionNP parameters=Bullet,Base,,,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var gdGameLayerList2 = self.globals.BulletGDGameLayerList
        var gdGameLayerList = self.globals.BaseGDGameLayerList
        var index2 = 0
        while (index2 &lt; gdGameLayerList2.size_0()):
            var initialSize2 = gdGameLayerList2.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var gameLayer2 = gdGameLayerList2.get_1(index2)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var index = 0
            while (index &lt; gdGameLayerList.size_0()):
                var initialSize = gdGameLayerList.size_0()
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var gameLayer = gdGameLayerList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                    if gameLayer2.isDestroyed_0():
                        self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        return result
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                    self.gameGlobals.tempGameLayerArray[1] = gameLayer
                    self.gameGlobals.tempGameLayerArray[9] = gameLayer2
                    self.gameGlobals.tempGameLayerArray[44] = gameLayer
                    result = true
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if (initialSize &gt; gdGameLayerList.size_0()):
                    index = J.jint(index - 1)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (initialSize2 &gt; gdGameLayerList2.size_0()):
                index2 = J.jint(index2 - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index2 = J.jint(index2 + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processIndex_1(index3):
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var gdGameLayerList2 = self.globals.BulletGDGameLayerList
        var gdGameLayerList = self.globals.BaseGDGameLayerList
        var gameLayer2 = gdGameLayerList2.get_1(index3)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var index = 0
        while (index &lt; gdGameLayerList.size_0()):
            var initialSize = gdGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var gameLayer = gdGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                if gameLayer2.isDestroyed_0():
                    self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    return result
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                self.gameGlobals.tempGameLayerArray[1] = gameLayer
                self.gameGlobals.tempGameLayerArray[9] = gameLayer2
                self.gameGlobals.tempGameLayerArray[44] = gameLayer
                result = true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (initialSize &gt; gdGameLayerList.size_0()):
                index = J.jint(index - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        var result = false
        while true:
            var BulletGDGameLayerList = self.globals.BulletGDGameLayerList
            if (BulletGDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var BulletGDGameLayer = BulletGDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var Bullet = BulletGDGameLayer.gdObject
            var BaseGDGameLayerList = self.globals.BaseGDGameLayerList
            if (BaseGDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var BaseGDGameLayer25 = BaseGDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var Base25 = BaseGDGameLayer25.gdObject
            if BaseGDGameLayer25.getCollidableInferface_0().isCollision_2(BaseGDGameLayer25, BulletGDGameLayer):
                if BaseGDGameLayer25.isDestroyed_0():
                    self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>) + J.jstrs(" GD Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return result
                if JThrowable.any_pending and JThrowable.pending != null: break
                gameLayerArray[9] = BulletGDGameLayer
                gameLayerArray[44] = BaseGDGameLayer25
                result = true
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon50 extends GDNode:
    const jinterfaces_JAnon50 = " "
    const jclassname_JAnon50 = "JAnon50"
    var jouter = null
    static func jnew(o):
        var r = JAnon50.new()
        r.jouter = o
        return r
    func jfields_JAnon50():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes = GDExtensionGDNodes.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var gdExtensionGDNodes = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[41])"/><xsl:text> - </xsl:text><xsl:value-of select="$id40"/><xsl:text> type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var BulletGDGameLayer = gameLayerArray[9]
            var Bullet = BulletGDGameLayer.gdObject
            if (BulletGDGameLayer.getYP_0() &lt; J.jint(-Bullet.Height_1(null))):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon51 extends GDNode:
    const jinterfaces_JAnon51 = " "
    const jclassname_JAnon51 = "JAnon51"
    var jouter = null
    static func jnew(o):
        var r = JAnon51.new()
        r.jouter = o
        return r
    func jfields_JAnon51():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.gdExtensionGDNodes = GDExtensionGDNodes.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var gdExtensionGDNodes = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[42])"/><xsl:text> - </xsl:text><xsl:value-of select="$id41"/><xsl:text> type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var BombGDGameLayer = gameLayerArray[16]
            var Bomb = BombGDGameLayer.gdObject
            if (BombGDGameLayer.getYP_0() &gt; self.gdUtil.SceneWindowHeight_0()):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon52 extends GDNode:
    const jinterfaces_JAnon52 = " "
    const jclassname_JAnon52 = "JAnon52"
    var jouter = null
    static func jnew(o):
        var r = JAnon52.new()
        r.jouter = o
        return r
    func jfields_JAnon52():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[43])"/><xsl:text> - </xsl:text><xsl:value-of select="$id42"/><xsl:text> type=CollisionNP parameters=Bomb,Base,,,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var gdGameLayerList2 = self.globals.BombGDGameLayerList
        var gdGameLayerList = self.globals.BaseGDGameLayerList
        var index2 = 0
        while (index2 &lt; gdGameLayerList2.size_0()):
            var initialSize2 = gdGameLayerList2.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var gameLayer2 = gdGameLayerList2.get_1(index2)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var index = 0
            while (index &lt; gdGameLayerList.size_0()):
                var initialSize = gdGameLayerList.size_0()
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var gameLayer = gdGameLayerList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                    if gameLayer2.isDestroyed_0():
                        self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        return result
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                    self.gameGlobals.tempGameLayerArray[1] = gameLayer
                    self.gameGlobals.tempGameLayerArray[16] = gameLayer2
                    self.gameGlobals.tempGameLayerArray[44] = gameLayer
                    result = true
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if (initialSize &gt; gdGameLayerList.size_0()):
                    index = J.jint(index - 1)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (initialSize2 &gt; gdGameLayerList2.size_0()):
                index2 = J.jint(index2 - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index2 = J.jint(index2 + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processIndex_1(index3):
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var gdGameLayerList2 = self.globals.BombGDGameLayerList
        var gdGameLayerList = self.globals.BaseGDGameLayerList
        var gameLayer2 = gdGameLayerList2.get_1(index3)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var index = 0
        while (index &lt; gdGameLayerList.size_0()):
            var initialSize = gdGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var gameLayer = gdGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                if gameLayer2.isDestroyed_0():
                    self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    return result
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                self.gameGlobals.tempGameLayerArray[1] = gameLayer
                self.gameGlobals.tempGameLayerArray[16] = gameLayer2
                self.gameGlobals.tempGameLayerArray[44] = gameLayer
                result = true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (initialSize &gt; gdGameLayerList.size_0()):
                index = J.jint(index - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        var result = false
        while true:
            var BombGDGameLayerList = self.globals.BombGDGameLayerList
            if (BombGDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var BombGDGameLayer = BombGDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var Bomb = BombGDGameLayer.gdObject
            var BaseGDGameLayerList = self.globals.BaseGDGameLayerList
            if (BaseGDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var BaseGDGameLayer25 = BaseGDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var Base25 = BaseGDGameLayer25.gdObject
            if BaseGDGameLayer25.getCollidableInferface_0().isCollision_2(BaseGDGameLayer25, BombGDGameLayer):
                if BaseGDGameLayer25.isDestroyed_0():
                    self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>) + J.jstrs(" GD Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return result
                if JThrowable.any_pending and JThrowable.pending != null: break
                gameLayerArray[16] = BombGDGameLayer
                gameLayerArray[44] = BaseGDGameLayer25
                result = true
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon53 extends GDNode:
    const jinterfaces_JAnon53 = " "
    const jclassname_JAnon53 = "JAnon53"
    var jouter = null
    static func jnew(o):
        var r = JAnon53.new()
        r.jouter = o
        return r
    func jfields_JAnon53():
        self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        self.resources = GD0SpecialAnimationGDResources.getInstance_0()
        return self
    var gameTickTimeDelayHelper = null
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var resources = null
    var EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> = "Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[74])"/><xsl:text> - </xsl:text><xsl:value-of select="$id73"/><xsl:text> position=29 type=BuiltinCommonInstructions::Standard disable="
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[44])"/><xsl:text> - </xsl:text><xsl:value-of select="$id43"/><xsl:text> type=Timer parameters=,15,UFOTimer,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals.UFOTimerTimeDelayHelper.delay = (J.jint(1000 * 15))
        if self.globals.UFOTimerTimeDelayHelper.isTime_1(self.gameTickTimeDelayHelper.startTime):
            return true
        else:
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN215807 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN215807
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon54 extends GDNode:
    const jinterfaces_JAnon54 = " "
    const jclassname_JAnon54 = "JAnon54"
    var jouter = null
    static func jnew(o):
        var r = JAnon54.new()
        r.jouter = o
        return r
    func jfields_JAnon54():
        self.groupLayerManagerListener = GroupLayerManagerListener.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var groupLayerManagerListener = null
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[45])"/><xsl:text> - </xsl:text><xsl:value-of select="$id44"/><xsl:text> type=NbObjet parameters=UFO,&lt;,1,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = processC_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN217107 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN217107
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processC_0():
        var size = self.groupLayerManagerListener.getGroupSize_1(self.globals.UFOGroupInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (size &lt; 1):
            return true
        else:
            return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon55 extends GDNode:
    const jinterfaces_JAnon55 = " "
    const jclassname_JAnon55 = "JAnon55"
    var jouter = null
    static func jnew(o):
        var r = JAnon55.new()
        r.jouter = o
        return r
    func jfields_JAnon55():
        return self
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[46])"/><xsl:text> - </xsl:text><xsl:value-of select="$id45"/><xsl:text> type=SoundStopped parameters=,5,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN218341 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN218341
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon56 extends GDNode:
    const jinterfaces_JAnon56 = " "
    const jclassname_JAnon56 = "JAnon56"
    var jouter = null
    static func jnew(o):
        var r = JAnon56.new()
        r.jouter = o
        return r
    func jfields_JAnon56():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[47])"/><xsl:text> - </xsl:text><xsl:value-of select="$id46"/><xsl:text> type=CollisionNP parameters=UFO,Bullet,,,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var gdGameLayerList2 = self.globals.UFOGDGameLayerList
        var gdGameLayerList = self.globals.BulletGDGameLayerList
        var index2 = 0
        while (index2 &lt; gdGameLayerList2.size_0()):
            var initialSize2 = gdGameLayerList2.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var gameLayer2 = gdGameLayerList2.get_1(index2)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var index = 0
            while (index &lt; gdGameLayerList.size_0()):
                var initialSize = gdGameLayerList.size_0()
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var gameLayer = gdGameLayerList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                    if gameLayer2.isDestroyed_0():
                        self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        return result
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                    self.gameGlobals.tempGameLayerArray[1] = gameLayer
                    self.gameGlobals.tempGameLayerArray[15] = gameLayer2
                    self.gameGlobals.tempGameLayerArray[34] = gameLayer
                    result = true
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if (initialSize &gt; gdGameLayerList.size_0()):
                    index = J.jint(index - 1)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (initialSize2 &gt; gdGameLayerList2.size_0()):
                index2 = J.jint(index2 - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index2 = J.jint(index2 + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processIndex_1(index3):
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var gdGameLayerList2 = self.globals.UFOGDGameLayerList
        var gdGameLayerList = self.globals.BulletGDGameLayerList
        var gameLayer2 = gdGameLayerList2.get_1(index3)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var index = 0
        while (index &lt; gdGameLayerList.size_0()):
            var initialSize = gdGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var gameLayer = gdGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                if gameLayer2.isDestroyed_0():
                    self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    return result
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                self.gameGlobals.tempGameLayerArray[1] = gameLayer
                self.gameGlobals.tempGameLayerArray[15] = gameLayer2
                self.gameGlobals.tempGameLayerArray[34] = gameLayer
                result = true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (initialSize &gt; gdGameLayerList.size_0()):
                index = J.jint(index - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        var result = false
        while true:
            var BulletGDGameLayerList = self.globals.BulletGDGameLayerList
            if (BulletGDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var BulletGDGameLayer25 = BulletGDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var Bullet25 = BulletGDGameLayer25.gdObject
            var UFOGDGameLayerList = self.globals.UFOGDGameLayerList
            if (UFOGDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var UFOGDGameLayer = UFOGDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var UFO = UFOGDGameLayer.gdObject
            if BulletGDGameLayer25.getCollidableInferface_0().isCollision_2(BulletGDGameLayer25, UFOGDGameLayer):
                if BulletGDGameLayer25.isDestroyed_0():
                    self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>) + J.jstrs(" GD Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return result
                if JThrowable.any_pending and JThrowable.pending != null: break
                gameLayerArray[15] = UFOGDGameLayer
                gameLayerArray[34] = BulletGDGameLayer25
                result = true
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon57 extends GDNode:
    const jinterfaces_JAnon57 = " "
    const jclassname_JAnon57 = "JAnon57"
    var jouter = null
    static func jnew(o):
        var r = JAnon57.new()
        r.jouter = o
        return r
    func jfields_JAnon57():
        self.groupLayerManagerListener = GroupLayerManagerListener.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var groupLayerManagerListener = null
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[48])"/><xsl:text> - </xsl:text><xsl:value-of select="$id47"/><xsl:text> type=NbObjet parameters=Enemy,=,0,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = processC_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN223604 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN223604
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processC_0():
        var size = self.groupLayerManagerListener.getGroupSize_1(self.globals.EnemyGroupInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (size == 0):
            return true
        else:
            return false
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon58 extends GDNode:
    const jinterfaces_JAnon58 = " "
    const jclassname_JAnon58 = "JAnon58"
    var jouter = null
    static func jnew(o):
        var r = JAnon58.new()
        r.jouter = o
        return r
    func jfields_JAnon58():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[49])"/><xsl:text> - </xsl:text><xsl:value-of select="$id48"/><xsl:text> type=BuiltinCommonInstructions::Or parameters="
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>].process_0():
            result = true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if result:
            processSub_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return result
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>].process_0():
            result = true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if result:
            processSub_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return result
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput):
            processMotionSub_2(motionGestureEvent, lastMotionGestureInput)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput):
            processMotionSub_2(motionGestureEvent, lastMotionGestureInput)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>].processGD_1(gameLayerArray):
            processArraySub_1(gameLayerArray)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>].processGD_1(gameLayerArray):
            processArraySub_1(gameLayerArray)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processSub_0():
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processMotionSub_2(motionGestureEvent, lastMotionGestureInput):
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processArraySub_1(gameLayerArray):
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>].processGD_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon59 extends GDNode:
    const jinterfaces_JAnon59 = " "
    const jclassname_JAnon59 = "JAnon59"
    var jouter = null
    static func jnew(o):
        var r = JAnon59.new()
        r.jouter = o
        return r
    func jfields_JAnon59():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[50])"/><xsl:text> - </xsl:text><xsl:value-of select="$id49"/><xsl:text> type=CollisionNP parameters=Ship,Enemy,,,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var gdGameLayerList2 = self.globals.ShipGDGameLayerList
        var EnemySize3 = self.globals.EnemyGDGameLayerListOfList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if true:
            var EnemyIndex3 = 0
            while (EnemyIndex3 &lt; EnemySize3):
                var gdGameLayerList = (self.globals.EnemyGDGameLayerListOfList.get_1(EnemyIndex3))
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var index2 = 0
                while (index2 &lt; gdGameLayerList2.size_0()):
                    var initialSize2 = gdGameLayerList2.size_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    var gameLayer2 = gdGameLayerList2.get_1(index2)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    var index = 0
                    while (index &lt; gdGameLayerList.size_0()):
                        var initialSize = gdGameLayerList.size_0()
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        var gameLayer = gdGameLayerList.get_1(index)
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                            if gameLayer2.isDestroyed_0():
                                self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                                if JThrowable.any_pending and JThrowable.pending != null: return false
                                return result
                            if JThrowable.any_pending and JThrowable.pending != null: return false
                            self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[1] = gameLayer
                            self.gameGlobals.tempGameLayerArray[7] = gameLayer2
                            self.gameGlobals.tempGameLayerArray[25] = gameLayer
                            result = true
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        if (initialSize &gt; gdGameLayerList.size_0()):
                            index = J.jint(index - 1)
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        index = J.jint(index + 1)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    if (initialSize2 &gt; gdGameLayerList2.size_0()):
                        index2 = J.jint(index2 - 1)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    index2 = J.jint(index2 + 1)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                EnemyIndex3 = J.jint(EnemyIndex3 + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processIndex_1(index3):
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var gdGameLayerList2 = self.globals.ShipGDGameLayerList
        var EnemySize3 = self.globals.EnemyGDGameLayerListOfList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if true:
            var EnemyIndex3 = 0
            while (EnemyIndex3 &lt; EnemySize3):
                var gdGameLayerList = (self.globals.EnemyGDGameLayerListOfList.get_1(EnemyIndex3))
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var gameLayer2 = gdGameLayerList2.get_1(index3)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var index = 0
                while (index &lt; gdGameLayerList.size_0()):
                    var initialSize = gdGameLayerList.size_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    var gameLayer = gdGameLayerList.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                        if gameLayer2.isDestroyed_0():
                            self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                            if JThrowable.any_pending and JThrowable.pending != null: return false
                            return result
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                        self.gameGlobals.tempGameLayerArray[1] = gameLayer
                        self.gameGlobals.tempGameLayerArray[7] = gameLayer2
                        self.gameGlobals.tempGameLayerArray[25] = gameLayer
                        result = true
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    if (initialSize &gt; gdGameLayerList.size_0()):
                        index = J.jint(index - 1)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    index = J.jint(index + 1)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                EnemyIndex3 = J.jint(EnemyIndex3 + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        var result = false
        while true:
            var ShipGDGameLayerList = self.globals.ShipGDGameLayerList
            if (ShipGDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var ShipGDGameLayer = ShipGDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var Ship = ShipGDGameLayer.gdObject
            var sizeG25 = self.globals.EnemyGDGameLayerListOfList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var indexG25 = 0
                while (indexG25 &lt; sizeG25):
                    var EnemyGDGameLayerList25 = self.globals.EnemyGDGameLayerListOfList.get_1(indexG25)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (EnemyGDGameLayerList25.size_0() == 0):
                        return false
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var EnemyGDGameLayer25 = EnemyGDGameLayerList25.get_1(0)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var Enemy25 = EnemyGDGameLayer25.gdObject
                    if EnemyGDGameLayer25.getCollidableInferface_0().isCollision_2(EnemyGDGameLayer25, ShipGDGameLayer):
                        if EnemyGDGameLayer25.isDestroyed_0():
                            self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>) + J.jstrs(" GD Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            return result
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        gameLayerArray[7] = ShipGDGameLayer
                        gameLayerArray[25] = EnemyGDGameLayer25
                        result = true
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    indexG25 = J.jint(indexG25 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon60 extends GDNode:
    const jinterfaces_JAnon60 = " "
    const jclassname_JAnon60 = "JAnon60"
    var jouter = null
    static func jnew(o):
        var r = JAnon60.new()
        r.jouter = o
        return r
    func jfields_JAnon60():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD0SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[51])"/><xsl:text> - </xsl:text><xsl:value-of select="$id50"/><xsl:text> type=CollisionNP parameters=Ship,Bomb,,,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var gdGameLayerList2 = self.globals.ShipGDGameLayerList
        var gdGameLayerList = self.globals.BombGDGameLayerList
        var index2 = 0
        while (index2 &lt; gdGameLayerList2.size_0()):
            var initialSize2 = gdGameLayerList2.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var gameLayer2 = gdGameLayerList2.get_1(index2)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var index = 0
            while (index &lt; gdGameLayerList.size_0()):
                var initialSize = gdGameLayerList.size_0()
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var gameLayer = gdGameLayerList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                    if gameLayer2.isDestroyed_0():
                        self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                        if JThrowable.any_pending and JThrowable.pending != null: return false
                        return result
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                    self.gameGlobals.tempGameLayerArray[1] = gameLayer
                    self.gameGlobals.tempGameLayerArray[7] = gameLayer2
                    self.gameGlobals.tempGameLayerArray[41] = gameLayer
                    result = true
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if (initialSize &gt; gdGameLayerList.size_0()):
                    index = J.jint(index - 1)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (initialSize2 &gt; gdGameLayerList2.size_0()):
                index2 = J.jint(index2 - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index2 = J.jint(index2 + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processIndex_1(index3):
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var result = false
        var gdGameLayerList2 = self.globals.ShipGDGameLayerList
        var gdGameLayerList = self.globals.BombGDGameLayerList
        var gameLayer2 = gdGameLayerList2.get_1(index3)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var index = 0
        while (index &lt; gdGameLayerList.size_0()):
            var initialSize = gdGameLayerList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var gameLayer = gdGameLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if gameLayer2.getCollidableInferface_0().isCollision_2(gameLayer2, gameLayer):
                if gameLayer2.isDestroyed_0():
                    self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>) + J.jstrs(" Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                    return result
                if JThrowable.any_pending and JThrowable.pending != null: return false
                self.gameGlobals.tempGameLayerArray[0] = gameLayer2
                self.gameGlobals.tempGameLayerArray[1] = gameLayer
                self.gameGlobals.tempGameLayerArray[7] = gameLayer2
                self.gameGlobals.tempGameLayerArray[41] = gameLayer
                result = true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (initialSize &gt; gdGameLayerList.size_0()):
                index = J.jint(index - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        super.processStatsE_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        var result = false
        while true:
            var ShipGDGameLayerList = self.globals.ShipGDGameLayerList
            if (ShipGDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var ShipGDGameLayer = ShipGDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var Ship = ShipGDGameLayer.gdObject
            var BombGDGameLayerList = self.globals.BombGDGameLayerList
            if (BombGDGameLayerList.size_0() == 0):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var BombGDGameLayer25 = BombGDGameLayerList.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var Bomb25 = BombGDGameLayer25.gdObject
            if BombGDGameLayer25.getCollidableInferface_0().isCollision_2(BombGDGameLayer25, ShipGDGameLayer):
                if BombGDGameLayer25.isDestroyed_0():
                    self.logUtil.putF_3((J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>) + J.jstrs(" GD Collision not allowed is already destroyed")), self, self.commonStrings.PROCESS)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return result
                if JThrowable.any_pending and JThrowable.pending != null: break
                gameLayerArray[7] = ShipGDGameLayer
                gameLayerArray[41] = BombGDGameLayer25
                result = true
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return result
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD1SpecialAnimationConditionGDNodes
extends SpecialAnimation

const jinterfaces_GD1SpecialAnimationConditionGDNodes = " "
const jclassname_GD1SpecialAnimationConditionGDNodes = "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes"
var nullUtil_pGD1SpecialAnimationConditionGDNodes = null
var arrayUtil_pGD1SpecialAnimationConditionGDNodes = null
var stringUtil_pGD1SpecialAnimationConditionGDNodes = null
var EMPTY_STRING_pGD1SpecialAnimationConditionGDNodes = null
var touchScreenFactory_pGD1SpecialAnimationConditionGDNodes = null
var touchMotionGestureFactory_pGD1SpecialAnimationConditionGDNodes = null
var rectangleCollisionUtil_pGD1SpecialAnimationConditionGDNodes = null
var smallIntegerSingletonFactory_pGD1SpecialAnimationConditionGDNodes = null
var groupLayerManagerListener_pGD1SpecialAnimationConditionGDNodes = null
var gameGlobalsFactory_pGD1SpecialAnimationConditionGDNodes = null
var gdNodes_pGD1SpecialAnimationConditionGDNodes = null
var objectStrings_pGD1SpecialAnimationConditionGDNodes = null
var gdNodeStatsFactory_pGD1SpecialAnimationConditionGDNodes = null
var gameTickTimeDelayHelper_pGD1SpecialAnimationConditionGDNodes = null
var gameTickDisplayInfoSingleton_pGD1SpecialAnimationConditionGDNodes = null
var gdBehaviorUtil_pGD1SpecialAnimationConditionGDNodes = null
var gdUtil_pGD1SpecialAnimationConditionGDNodes = null
var gameGlobals_pGD1SpecialAnimationConditionGDNodes = null
var gdExtensionGDNodes_pGD1SpecialAnimationConditionGDNodes = null
var globals_pGD1SpecialAnimationConditionGDNodes = null
var gdObjectsFactory_pGD1SpecialAnimationConditionGDNodes = null
var imageResources_pGD1SpecialAnimationConditionGDNodes = null
var resources_pGD1SpecialAnimationConditionGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD1SpecialAnimationConditionGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD1SpecialAnimationConditionGDNodes()
    instance = value
    return value

static var jclinitstate_GD1SpecialAnimationConditionGDNodes = false
static func jclinit_GD1SpecialAnimationConditionGDNodes():
    if jclinitstate_GD1SpecialAnimationConditionGDNodes:
        return
    jclinitstate_GD1SpecialAnimationConditionGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD1SpecialAnimationConditionGDNodes():
    self.nullUtil_pGD1SpecialAnimationConditionGDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD1SpecialAnimationConditionGDNodes = ArrayUtil.getInstance_0()
    self.stringUtil_pGD1SpecialAnimationConditionGDNodes = StringUtil.getInstance_0()
    self.EMPTY_STRING_pGD1SpecialAnimationConditionGDNodes = self.stringUtil_pGD1SpecialAnimationConditionGDNodes.EMPTY_STRING
    self.touchScreenFactory_pGD1SpecialAnimationConditionGDNodes = TouchScreenFactory.getInstance_0()
    self.touchMotionGestureFactory_pGD1SpecialAnimationConditionGDNodes = TouchMotionGestureFactory.getInstance_0()
    self.rectangleCollisionUtil_pGD1SpecialAnimationConditionGDNodes = RectangleCollisionUtil.getInstance_0()
    self.smallIntegerSingletonFactory_pGD1SpecialAnimationConditionGDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.groupLayerManagerListener_pGD1SpecialAnimationConditionGDNodes = GroupLayerManagerListener.getInstance_0()
    self.gameGlobalsFactory_pGD1SpecialAnimationConditionGDNodes = GameGlobalsFactory.getInstance_0()
    self.gdNodes_pGD1SpecialAnimationConditionGDNodes = GDNodeUtil.getInstance_0().getOrCreateInstance_1(1)
    self.objectStrings_pGD1SpecialAnimationConditionGDNodes = GDObjectStrings.getInstance_0()
    self.gdNodeStatsFactory_pGD1SpecialAnimationConditionGDNodes = GDNodeStatsFactory.getInstance_0()
    self.gameTickTimeDelayHelper_pGD1SpecialAnimationConditionGDNodes = GameTickTimeDelayHelperFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD1SpecialAnimationConditionGDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.gdBehaviorUtil_pGD1SpecialAnimationConditionGDNodes = GDBehaviorUtil.getInstance_0()
    self.gdUtil_pGD1SpecialAnimationConditionGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD1SpecialAnimationConditionGDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD1SpecialAnimationConditionGDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD1SpecialAnimationConditionGDNodes = GD1SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD1SpecialAnimationConditionGDNodes = GD1GDObjectsFactory.getInstance_0()
    self.imageResources_pGD1SpecialAnimationConditionGDNodes = GD1SpecialAnimationImageResources.getInstance_0()
    self.resources_pGD1SpecialAnimationConditionGDNodes = GD1SpecialAnimationGDResources.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GD1SpecialAnimationConditionGDNodes()
    if J.jsame(GD1SpecialAnimationConditionGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD1SpecialAnimationConditionGDNodes.instance = GD1SpecialAnimationConditionGDNodes.new().jinit_GD1SpecialAnimationConditionGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD1SpecialAnimationConditionGDNodes.instance

func jinit_GD1SpecialAnimationConditionGDNodes_0():
    jclinit_GD1SpecialAnimationConditionGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD1SpecialAnimationConditionGDNodes()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scale = GD1LayoutUtil.getInstance_0().scale
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scaleLayout = 1
        var scaleTouchButtons = GDConfig.getInstance_0().getGameScale_3(1.0, 1.0, 1.0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = GD1SpecialAnimationConditionGDNodes.JAnon1.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id0"/><xsl:text>).jfields_JAnon1()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = GD1SpecialAnimationConditionGDNodes.JAnon2.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id1"/><xsl:text>).jfields_JAnon2()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id1"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
        var NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = GD1SpecialAnimationConditionGDNodes.JAnon3.jnew(self).jinit_GDNode_1(</xsl:text><xsl:value-of select="$id2"/><xsl:text>).jfields_JAnon3()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id2"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationConditionGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
        self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

class JAnon1 extends GDNode:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        self.gameGlobalsFactory = GameGlobalsFactory.getInstance_0()
        return self
    var gameGlobalsFactory = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if self.gameGlobalsFactory.newCanvas:
            self.logUtil.putF_3(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>, self, self.commonStrings.PROCESS)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN124129 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN124129
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon2 extends GDNode:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(o):
        var r = JAnon2.new()
        r.jouter = o
        return r
    func jfields_JAnon2():
        self.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance_0()
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD1SpecialAnimationGlobals.getInstance_0()
        return self
    var touchMotionGestureFactory = null
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=SourisBouton parameters=,Left,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    var released = true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if J.jsame(motionGestureEvent.getMotionGesture_0(), self.touchMotionGestureFactory.RELEASED):
            self.released = true
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if J.jsame(motionGestureEvent.getMotionGesture_0(), self.touchMotionGestureFactory.PRESSED):
            self.released = false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if self.released:
            return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>].processMotion_2(motionGestureEvent, lastMotionGestureInput)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processReleased_0():
        processReleasedStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>].processReleased_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGD_1(gameLayerArray):
        while true:
            var jreturnN125804 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN125804
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon3 extends GDNode:
    const jinterfaces_JAnon3 = " "
    const jclassname_JAnon3 = "JAnon3"
    var jouter = null
    static func jnew(o):
        var r = JAnon3.new()
        r.jouter = o
        return r
    func jfields_JAnon3():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD1SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    var CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=AnyKeyPressed parameters=,"
    
    func process_0():
        super.processStats_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.logUtil.putF_3(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>, self, self.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.globals.anyKeyProcessorArray[0] = GD1SpecialAnimationConditionGDNodes.JAnon4.jnew(self).jinit_GDRGameInputProcessor_0().jfields_JAnon4()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] = GDNode.new().jinit_GDNode_1(</xsl:text><xsl:value-of select="$id2"/><xsl:text>)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processMotion_2(motionGestureEvent, lastMotionGestureInput):
        super.processMotionStats_1(motionGestureEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return process_0()
    
    func processGD_1(gameLayerArray):
        super.processGDStats_1(gameLayerArray)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        while true:
            var jreturnN127706 = process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN127706
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(self.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)), self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    
    func processGDGameLayer_3(gameLayer, x, y):
        var gdObject = gameLayer.gdObject
        processGDObject_3(gdObject, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processGDObject_3(gdObject, x, y):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return

class JAnon4 extends GDRGameInputProcessor:
    const jinterfaces_JAnon4 = " "
    const jclassname_JAnon4 = "JAnon4"
    var jouter = null
    static func jnew(o):
        var r = JAnon4.new()
        r.jouter = o
        return r
    func jfields_JAnon4():
        self.gdUtil = GDUtil.getInstance_0()
        self.gameGlobals = GDGameGlobals.getInstance_0()
        self.globals = GD1SpecialAnimationGlobals.getInstance_0()
        return self
    var gdUtil = null
    var gameGlobals = null
    var globals = null
    
    func process_2(allbinaryLayerManager, keyAsInteger):
        self.releasedGameInputProcessor.process_2(allbinaryLayerManager, keyAsInteger)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>].process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func processReleased_2(allbinaryLayerManager, keyAsInteger):
        self.gameGlobals.nodeArray[self.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>].processReleased_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.releasedGameInputProcessor.processReleased_2(allbinaryLayerManager, keyAsInteger)
        if JThrowable.any_pending and JThrowable.pending != null: return

</xsl:text>
</xsl:template>
</xsl:stylesheet>
