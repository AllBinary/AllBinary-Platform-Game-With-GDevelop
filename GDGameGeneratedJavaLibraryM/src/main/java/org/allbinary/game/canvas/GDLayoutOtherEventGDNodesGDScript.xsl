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
<xsl:variable name="id0" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($events[12]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($events[13]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($events[14]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($events[16]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($events[17]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($events[18]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($events[19]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($events[20]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($events[21]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($events[22]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($events[24]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($events[25]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($events[28]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($events[29]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($events[30]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($events[31]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($events[33]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($events[34]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($events[36]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($events[37]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($events[38]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($events[39]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($events[41]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($events[43]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($events[44]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($events[45]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($events[48]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($events[49]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($events[56]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($events[57]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($events[59]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($events[63]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($events[65]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($events[66]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($events[67]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($events[68]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($events[69]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($events[71]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($events[72]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($events[75]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($events[77]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($events[78]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($events[79]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($events[80]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($events[81]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($events[82]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($events[83]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($events[85]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($events[86]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($events[87]),2)) - 65536"/>
<xsl:variable name="id77" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="id78" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD0SpecialAnimationOtherEventGDNodes
extends SpecialAnimation

const jinterfaces_GD0SpecialAnimationOtherEventGDNodes = " "
const jclassname_GD0SpecialAnimationOtherEventGDNodes = "org.allbinary.game.canvas.GD0SpecialAnimationOtherEventGDNodes"
var stringUtil_pGD0SpecialAnimationOtherEventGDNodes = null
var nullUtil_pGD0SpecialAnimationOtherEventGDNodes = null
var arrayUtil_pGD0SpecialAnimationOtherEventGDNodes = null
var gameTickDisplayInfoSingleton_pGD0SpecialAnimationOtherEventGDNodes = null
var smallIntegerSingletonFactory_pGD0SpecialAnimationOtherEventGDNodes = null
var objectStrings_pGD0SpecialAnimationOtherEventGDNodes = null
var gdUtil_pGD0SpecialAnimationOtherEventGDNodes = null
var gameGlobals_pGD0SpecialAnimationOtherEventGDNodes = null
var gdExtensionGDNodes_pGD0SpecialAnimationOtherEventGDNodes = null
var globals_pGD0SpecialAnimationOtherEventGDNodes = null
var gdObjectsFactory_pGD0SpecialAnimationOtherEventGDNodes = null
var imageResources_pGD0SpecialAnimationOtherEventGDNodes = null
var resources_pGD0SpecialAnimationOtherEventGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD0SpecialAnimationOtherEventGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD0SpecialAnimationOtherEventGDNodes()
    instance = value
    return value

static var jclinitstate_GD0SpecialAnimationOtherEventGDNodes = false
static func jclinit_GD0SpecialAnimationOtherEventGDNodes():
    if jclinitstate_GD0SpecialAnimationOtherEventGDNodes:
        return
    jclinitstate_GD0SpecialAnimationOtherEventGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD0SpecialAnimationOtherEventGDNodes():
    self.stringUtil_pGD0SpecialAnimationOtherEventGDNodes = StringUtil.getInstance_0()
    self.nullUtil_pGD0SpecialAnimationOtherEventGDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD0SpecialAnimationOtherEventGDNodes = ArrayUtil.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD0SpecialAnimationOtherEventGDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD0SpecialAnimationOtherEventGDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.objectStrings_pGD0SpecialAnimationOtherEventGDNodes = GDObjectStrings.getInstance_0()
    self.gdUtil_pGD0SpecialAnimationOtherEventGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD0SpecialAnimationOtherEventGDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD0SpecialAnimationOtherEventGDNodes = GD0SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD0SpecialAnimationOtherEventGDNodes = GD0GDObjectsFactory.getInstance_0()
    self.imageResources_pGD0SpecialAnimationOtherEventGDNodes = GD0SpecialAnimationImageResources.getInstance_0()
    self.resources_pGD0SpecialAnimationOtherEventGDNodes = GD0SpecialAnimationGDResources.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GD0SpecialAnimationOtherEventGDNodes()
    if J.jsame(GD0SpecialAnimationOtherEventGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD0SpecialAnimationOtherEventGDNodes.instance = GD0SpecialAnimationOtherEventGDNodes.new().jinit_GD0SpecialAnimationOtherEventGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD0SpecialAnimationOtherEventGDNodes.instance

func jinit_GD0SpecialAnimationOtherEventGDNodes_0():
    jclinit_GD0SpecialAnimationOtherEventGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD0SpecialAnimationOtherEventGDNodes()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scale = GD0LayoutUtil.getInstance_0().scale
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scaleLayout = 1
        var scaleTouchButtons = 1.0
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id1"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id2"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id3"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id4"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id5"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id6"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id7"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id8"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id9"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id10"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id11"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id12"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id13"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id14"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id15"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id16"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id17"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id18"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id19"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id20"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id21"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id22"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id23"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id24"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id25"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id26"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id27"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id28"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id29"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id30"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id31"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id32"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id33"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id34"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id35"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id36"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id37"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id38"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id39"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id40"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id41"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id42"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id43"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id44"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id45"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id46"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id47"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id48"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id49"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id50"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id51"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id52"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id53"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id54"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id55"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id56"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id57"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id58"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id59"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id60"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id61"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id62"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id63"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id64"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id65"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id66"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id67"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id68"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id69"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id70"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id71"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id72"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id73"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id74"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id75"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id76"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>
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
class_name GD1SpecialAnimationOtherEventGDNodes
extends SpecialAnimation

const jinterfaces_GD1SpecialAnimationOtherEventGDNodes = " "
const jclassname_GD1SpecialAnimationOtherEventGDNodes = "org.allbinary.game.canvas.GD1SpecialAnimationOtherEventGDNodes"
var stringUtil_pGD1SpecialAnimationOtherEventGDNodes = null
var nullUtil_pGD1SpecialAnimationOtherEventGDNodes = null
var arrayUtil_pGD1SpecialAnimationOtherEventGDNodes = null
var gameTickDisplayInfoSingleton_pGD1SpecialAnimationOtherEventGDNodes = null
var smallIntegerSingletonFactory_pGD1SpecialAnimationOtherEventGDNodes = null
var objectStrings_pGD1SpecialAnimationOtherEventGDNodes = null
var gdUtil_pGD1SpecialAnimationOtherEventGDNodes = null
var gameGlobals_pGD1SpecialAnimationOtherEventGDNodes = null
var gdExtensionGDNodes_pGD1SpecialAnimationOtherEventGDNodes = null
var globals_pGD1SpecialAnimationOtherEventGDNodes = null
var gdObjectsFactory_pGD1SpecialAnimationOtherEventGDNodes = null
var imageResources_pGD1SpecialAnimationOtherEventGDNodes = null
var resources_pGD1SpecialAnimationOtherEventGDNodes = null
static var instance = null
static func jget_instance():
    jclinit_GD1SpecialAnimationOtherEventGDNodes()
    return instance
static func jset_instance(value):
    jclinit_GD1SpecialAnimationOtherEventGDNodes()
    instance = value
    return value

static var jclinitstate_GD1SpecialAnimationOtherEventGDNodes = false
static func jclinit_GD1SpecialAnimationOtherEventGDNodes():
    if jclinitstate_GD1SpecialAnimationOtherEventGDNodes:
        return
    jclinitstate_GD1SpecialAnimationOtherEventGDNodes = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD1SpecialAnimationOtherEventGDNodes():
    self.stringUtil_pGD1SpecialAnimationOtherEventGDNodes = StringUtil.getInstance_0()
    self.nullUtil_pGD1SpecialAnimationOtherEventGDNodes = NullUtil.getInstance_0()
    self.arrayUtil_pGD1SpecialAnimationOtherEventGDNodes = ArrayUtil.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD1SpecialAnimationOtherEventGDNodes = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD1SpecialAnimationOtherEventGDNodes = SmallIntegerSingletonFactory.getInstance_0()
    self.objectStrings_pGD1SpecialAnimationOtherEventGDNodes = GDObjectStrings.getInstance_0()
    self.gdUtil_pGD1SpecialAnimationOtherEventGDNodes = GDUtil.getInstance_0()
    self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD1SpecialAnimationOtherEventGDNodes = GDExtensionGDNodes.getInstance_0()
    self.globals_pGD1SpecialAnimationOtherEventGDNodes = GD1SpecialAnimationGlobals.getInstance_0()
    self.gdObjectsFactory_pGD1SpecialAnimationOtherEventGDNodes = GD1GDObjectsFactory.getInstance_0()
    self.imageResources_pGD1SpecialAnimationOtherEventGDNodes = GD1SpecialAnimationImageResources.getInstance_0()
    self.resources_pGD1SpecialAnimationOtherEventGDNodes = GD1SpecialAnimationGDResources.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GD1SpecialAnimationOtherEventGDNodes()
    if J.jsame(GD1SpecialAnimationOtherEventGDNodes.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD1SpecialAnimationOtherEventGDNodes.instance = GD1SpecialAnimationOtherEventGDNodes.new().jinit_GD1SpecialAnimationOtherEventGDNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD1SpecialAnimationOtherEventGDNodes.instance

func jinit_GD1SpecialAnimationOtherEventGDNodes_0():
    jclinit_GD1SpecialAnimationOtherEventGDNodes()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD1SpecialAnimationOtherEventGDNodes()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scale = GD1LayoutUtil.getInstance_0().scale
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scaleLayout = 1
        var scaleTouchButtons = GDConfig.getInstance_0().getGameScale_3(1.0, 1.0, 1.0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] = GD1BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id77"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>] = GD1BuiltIn1GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>] != null):
            JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("</xsl:text><xsl:value-of select="$id78"/><xsl:text>"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationOtherEventGDNodes.NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>] = GD1BuiltIn0GDNodes.getInstance_0().NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>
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
