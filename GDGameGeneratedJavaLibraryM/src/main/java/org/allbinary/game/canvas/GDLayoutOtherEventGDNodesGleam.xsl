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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD0SpecialAnimationOtherEventGDNodes

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "objectStrings", jr.call_static("GDObjectStrings", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0SpecialAnimationOtherEventGDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0SpecialAnimationOtherEventGDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0SpecialAnimationOtherEventGDNodes", "instance", jr.new("GD0SpecialAnimationOtherEventGDNodes", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0SpecialAnimationOtherEventGDNodes", "instance")
}

fn c1_jinit16(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationOtherEventGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationOtherEventGDNodes", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationOtherEventGDNodes", "commonStrings"), "CONSTRUCTOR")])
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17091"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17114"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17688")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17688")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17688"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_17688"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17722")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17722")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17722"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_17722"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17773")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17773")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17773"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_17773"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17831")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17831")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17831"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_17831"))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17859")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17859")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17859"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_17859"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17910")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17910")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17910"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_17910"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17956")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17956")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17956"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_17956"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17979")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17979")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17979"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_17979"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18127")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18127")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18127"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_18127"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18188")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18188")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18188"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_18188"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18241")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18241")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18241"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_18241"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18301")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18301")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18301"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_18301"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18375")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18375")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18375"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_18375"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18397")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18397")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18397"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_18397"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18456")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18456")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18456"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_18456"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18551")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18551")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18551"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_18551"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18610")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18610")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18610"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_18610"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18701")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18701")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18701"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_18701"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18711")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18711")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18711"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_18711"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18770")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18770")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18770"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_18770"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18890")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18890")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18890"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_18890"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18965")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18965")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18965"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_18965"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18970")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18970")]))
                Nil
            }
                False -&gt; Nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18970"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_18970"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19029")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19029")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19029"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_19029"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19072")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19072")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19072"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_19072"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19166")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19166")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19166"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_19166"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19236")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19236")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19236"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_19236"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19296")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19296")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19296"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_19296"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19356")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19356")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19356"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_19356"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19416")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19416")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19416"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_19416"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19476")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19476")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19476"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_19476"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node19536"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19559")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19559")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19559"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_19559"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19652")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19652")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19652"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_19652"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19676")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19676")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19676"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_19676"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19719")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19719")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19719"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_19719"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19743")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19743")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19743"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_19743"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19786")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19786")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19786"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_19786"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19810")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19810")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19810"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_19810"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19883")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19883")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19883"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_19883"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19906")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19906")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19906"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_19906"))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19925")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19925")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19925"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_19925"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19968")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19968")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19968"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_19968"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19987")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19987")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19987"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_19987"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20030")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20030")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20030"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_20030"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20049")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20049")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20049"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_20049"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20121")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20121")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20121"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_20121"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20144")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20144")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20144"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_20144"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20258")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20258")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20258"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_20258"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20354")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20354")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20354"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_20354"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20432")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20432")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20432"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_20432"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20455")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20455")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20455"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_20455"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20497")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20497")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20497"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_20497"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20520")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20520")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20520"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_20520"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20543")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20543")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20543"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_20543"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20603")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20603")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20603"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_20603"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20699")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20699")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20699"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_20699"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20722")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20722")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20722"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_20722"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20744")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20744")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20744"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_20744"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20805")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20805")]))
                Nil
            }
                False -&gt; Nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20805"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_20805"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20828")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20828")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20828"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_20828"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20877")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20877")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20877"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_20877"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20991")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20991")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20991"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_20991"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21014")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("21014")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21014"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_21014"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21072")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("21072")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21072"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_21072"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21095")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("21095")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21095"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_21095"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node21119"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21172")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("21172")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21172"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_21172"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21241")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("21241")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21241"), jr.get_field(jr.call_static("GD0BuiltIn0GDNodes", "getInstance_0", []), "NODE_21241"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21267")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("21267")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21267"), jr.get_field(jr.call_static("GD0BuiltIn1GDNodes", "getInstance_0", []), "NODE_21267"))
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationOtherEventGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationOtherEventGDNodes", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationOtherEventGDNodes", "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationOtherEventGDNodes", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationOtherEventGDNodes", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationOtherEventGDNodes", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationOtherEventGDNodes",
        "org.allbinary.game.canvas.GD0SpecialAnimationOtherEventGDNodes",
        "SpecialAnimation",
        [],
        False,
        [#("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("objectStrings", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit16)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD1SpecialAnimationOtherEventGDNodes

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "objectStrings", jr.call_static("GDObjectStrings", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD1GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD1SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD1SpecialAnimationGDResources", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1SpecialAnimationOtherEventGDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1SpecialAnimationOtherEventGDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD1SpecialAnimationOtherEventGDNodes", "instance", jr.new("GD1SpecialAnimationOtherEventGDNodes", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD1SpecialAnimationOtherEventGDNodes", "instance")
}

fn c1_jinit16(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationOtherEventGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationOtherEventGDNodes", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationOtherEventGDNodes", "commonStrings"), "CONSTRUCTOR")])
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22250")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22250")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22250"), jr.get_field(jr.call_static("GD1BuiltIn0GDNodes", "getInstance_0", []), "NODE_22250"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22387")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22387")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22387"), jr.get_field(jr.call_static("GD1BuiltIn1GDNodes", "getInstance_0", []), "NODE_22387"))
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22424")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22424")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22424"), jr.get_field(jr.call_static("GD1BuiltIn0GDNodes", "getInstance_0", []), "NODE_22424"))
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationOtherEventGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationOtherEventGDNodes", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationOtherEventGDNodes", "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationOtherEventGDNodes", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationOtherEventGDNodes", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationOtherEventGDNodes", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1SpecialAnimationOtherEventGDNodes",
        "org.allbinary.game.canvas.GD1SpecialAnimationOtherEventGDNodes",
        "SpecialAnimation",
        [],
        False,
        [#("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("objectStrings", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit16)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
