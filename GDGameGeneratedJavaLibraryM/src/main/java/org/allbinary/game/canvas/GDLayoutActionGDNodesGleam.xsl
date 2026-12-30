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
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD0SpecialAnimationActionGDNodes

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "abeClientInformation", jr.get_static("GDGameSoftwareInfo", "TEMP_HACK_CLIENT_INFORMATION"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0SpecialAnimationActionGDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0SpecialAnimationActionGDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0SpecialAnimationActionGDNodes", "instance", jr.new("GD0SpecialAnimationActionGDNodes", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0SpecialAnimationActionGDNodes", "instance")
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationActionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationActionGDNodes", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationActionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            let l_global_image_resources = jr.call_static("GDGlobalSpecialAnimationImageResources", "getInstanceOrCreate_0", [])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")), jr.JNull)) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17421"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17439"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17466"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17484"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17511"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17529"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17556"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17574"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17634")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17634")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17634"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_17634"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17699")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17699")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17699"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_17699"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17727")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17727")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17727"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_17727"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17748")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17748")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17748"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_17748"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17778")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17778")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17778"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_17778"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")]))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17864")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17864")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17864"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_17864"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17885")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17885")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17885"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_17885"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17915")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17915")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17915"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_17915"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17933")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17933")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17933"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_17933"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18027")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18027")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18027"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_18027"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18045")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18045")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18045"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_18045"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18067")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18067")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18067"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_18067"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18085")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18085")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18085"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_18085"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18107")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18107")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18107"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_18107"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18132")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18132")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18132"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18132"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18150")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18150")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18150"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18150"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18168")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18168")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18168"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_18168"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18264")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18264")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18264"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18264"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18282")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18282")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18282"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18282"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18324")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18324")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18324"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18324"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18338")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18338")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18338"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_18338"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18350")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18350")]))
                Nil
            }
                False -&gt; Nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18350"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18350"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18362")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18362")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18362"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18362"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18402")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18402")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18402"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18402"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18420")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18420")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18420"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18420"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18438")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18438")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18438"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_18438"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18506")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18506")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18506"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_18506"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18528")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18528")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18528"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_18528"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node18556"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18574")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18574")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18574"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18574"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18592")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18592")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18592"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18592"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18660")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18660")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18660"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18660"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18682")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18682")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18682"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18682"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18716")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18716")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18716"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_18716"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18734")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18734")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18734"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18734"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18752")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18752")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18752"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18752"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18842")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18842")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18842"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18842"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18860")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18860")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18860"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18860"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18895")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18895")]))
                Nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18895"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_18895"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18909")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18909")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18909"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_18909"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18993")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18993")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18993"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_18993"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19011")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19011")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19011"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_19011"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19052")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19052")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19052"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_19052"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19095")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19095")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19095"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19095"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19113")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19113")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19113"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_19113"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19190")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19190")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19190"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_19190"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19259")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19259")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19259"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19259"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19277")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19277")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19277"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19277"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19319")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19319")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19319"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19319"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19337")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19337")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19337"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19337"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19379")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19379")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19379"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19379"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19397")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19397")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19397"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19397"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19439")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19439")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19439"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19439"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19457")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19457")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19457"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19457"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19499")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19499")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19499"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19499"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19517")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19517")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19517"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19517"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19578")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19578")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19578"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19578"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19592")), jr.JNull)) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19592")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19592"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_19592"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19606")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19606")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19606"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19606"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19620")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19620")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19620"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_19620"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19634")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19634")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19634"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_19634"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19699")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19699")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19699"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19699"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19833")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19833")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19833"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_19833"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19855")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19855")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19855"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19855"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19948")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19948")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19948"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_19948"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20010")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20010")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20010"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_20010"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20072")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20072")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20072"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_20072"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20094")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20094")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20094"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_20094"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20168")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20168")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20168"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20168"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20182")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20182")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20182"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_20182"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20196")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20196")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20196"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20196"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20232")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20232")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20232"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_20232"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20282")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20282")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20282"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_20282"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20296")), jr.JNull)) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20296")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20296"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20296"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20328")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20328")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20328"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20328"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20378")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20378")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20378"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20378"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20392")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20392")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20392"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_20392"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20406")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20406")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20406"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20406"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20437")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20437")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20437"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20437"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20478")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20478")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20478"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20478"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20525")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20525")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20525"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20525"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20566")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20566")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20566"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20566"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20580")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20580")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20580"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_20580"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20627")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20627")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20627"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20627"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20641")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20641")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20641"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_20641"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20655")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20655")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20655"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20655"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20673")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20673")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20673"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_20673"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20767")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20767")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20767"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20767"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20789")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20789")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20789"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20789"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20810")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20810")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20810"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_20810"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20847")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20847")]))
                Nil
            }
                False -&gt; Nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20847"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20847"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20901")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20901")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20901"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_20901"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20915")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20915")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20915"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20915"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20929")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20929")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20929"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20929"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20947")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20947")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20947"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20947"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20965")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20965")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20965"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_20965"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21037")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("21037")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21037"), jr.get_field(jr.call_static("GD0Action1GDNodes", "getInstance_0", []), "NODE_21037"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21100")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("21100")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21100"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_21100"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21224")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("21224")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21224"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_21224"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21272")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("21272")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21272"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_21272"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21290")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("21290")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21290"), jr.get_field(jr.call_static("GD0Action0GDNodes", "getInstance_0", []), "NODE_21290"))
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationActionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationActionGDNodes", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationActionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationActionGDNodes", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationActionGDNodes", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationActionGDNodes", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationActionGDNodes",
        "org.allbinary.game.canvas.GD0SpecialAnimationActionGDNodes",
        "SpecialAnimation",
        [],
        False,
        [#("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("abeClientInformation", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD1SpecialAnimationActionGDNodes

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "abeClientInformation", jr.get_static("GDGameSoftwareInfo", "TEMP_HACK_CLIENT_INFORMATION"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1SpecialAnimationActionGDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1SpecialAnimationActionGDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD1SpecialAnimationActionGDNodes", "instance", jr.new("GD1SpecialAnimationActionGDNodes", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD1SpecialAnimationActionGDNodes", "instance")
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationActionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationActionGDNodes", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationActionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
            let l_global_image_resources = jr.call_static("GDGlobalSpecialAnimationImageResources", "getInstanceOrCreate_0", [])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22266")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22266")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22266"), jr.get_field(jr.call_static("GD1Action1GDNodes", "getInstance_0", []), "NODE_22266"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22284")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22284")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22284"), jr.get_field(jr.call_static("GD1Action0GDNodes", "getInstance_0", []), "NODE_22284"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22302")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22302")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22302"), jr.get_field(jr.call_static("GD1Action0GDNodes", "getInstance_0", []), "NODE_22302"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22320")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22320")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22320"), jr.get_field(jr.call_static("GD1Action0GDNodes", "getInstance_0", []), "NODE_22320"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22338")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22338")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22338"), jr.get_field(jr.call_static("GD1Action1GDNodes", "getInstance_0", []), "NODE_22338"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22406")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22406")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22406"), jr.get_field(jr.call_static("GD1Action1GDNodes", "getInstance_0", []), "NODE_22406"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22440")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22440")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22440"), jr.get_field(jr.call_static("GD1Action0GDNodes", "getInstance_0", []), "NODE_22440"))
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationActionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationActionGDNodes", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationActionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationActionGDNodes", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationActionGDNodes", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationActionGDNodes", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1SpecialAnimationActionGDNodes",
        "org.allbinary.game.canvas.GD1SpecialAnimationActionGDNodes",
        "SpecialAnimation",
        [],
        False,
        [#("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("abeClientInformation", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
