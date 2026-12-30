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
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExtensionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDExtensionGDNodes

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdNodeStatsFactory", jr.call_static("GDNodeStatsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GDExtensionGDNodes", "instance", jr.new("GDExtensionGDNodes", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GDExtensionGDNodes", "instance")
}

fn c1_m10__mod(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_value, l_mod] = jargs
    let l_value = jr.as_i(l_value)
    let l_mod = jr.as_i(l_mod)
    jr.as_i(jr.rem(l_value, l_mod))
}

fn c1_m11__round(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.as_i(l_value)
}

fn c1_m12__round(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_j(l_value)
    jr.as_j(l_value)
}

fn c1_m13__round(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_f(l_value)
    jr.as_f(jr.to_f(jr.call_static("Math", "round_1", [l_value])))
}

fn c1_m14__getargumentasnumber(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
    jr.as_i(l_value)
}

fn c1_jinit9(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "GDExtensionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDExtensionGDNodes", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GDExtensionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            jr.call(jr.get_inherited(this, "GDExtensionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDExtensionGDNodes", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GDExtensionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDExtensionGDNodes", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDExtensionGDNodes", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GDExtensionGDNodes", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDExtensionGDNodes",
        "org.allbinary.game.canvas.GDExtensionGDNodes",
        "SpecialAnimation",
        [],
        False,
        [#("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdNodeStatsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("mod_2", ["int", "int"], False, c1_m10__mod), 
            jr.Method("round_1", ["int"], False, c1_m11__round), 
            jr.Method("round_1", ["long"], False, c1_m12__round), 
            jr.Method("round_1", ["float"], False, c1_m13__round), 
            jr.Method("GetArgumentAsNumber_1", ["int"], False, c1_m14__getargumentasnumber), 
            jr.Method("jinit_0", [], False, c1_jinit9)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
