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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD0SpecialAnimationExternalActionGDNodes

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "abeClientInformation", jr.get_static("GDGameSoftwareInfo", "TEMP_HACK_CLIENT_INFORMATION"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0SpecialAnimationExternalActionGDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0SpecialAnimationExternalActionGDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0SpecialAnimationExternalActionGDNodes", "instance", jr.new("GD0SpecialAnimationExternalActionGDNodes", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0SpecialAnimationExternalActionGDNodes", "instance")
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationExternalActionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationExternalActionGDNodes", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationExternalActionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationExternalActionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationExternalActionGDNodes", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationExternalActionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationExternalActionGDNodes", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationExternalActionGDNodes", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationExternalActionGDNodes", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationExternalActionGDNodes",
        "org.allbinary.game.canvas.GD0SpecialAnimationExternalActionGDNodes",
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

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD1SpecialAnimationExternalActionGDNodes

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "abeClientInformation", jr.get_static("GDGameSoftwareInfo", "TEMP_HACK_CLIENT_INFORMATION"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1SpecialAnimationExternalActionGDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1SpecialAnimationExternalActionGDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD1SpecialAnimationExternalActionGDNodes", "instance", jr.new("GD1SpecialAnimationExternalActionGDNodes", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD1SpecialAnimationExternalActionGDNodes", "instance")
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationExternalActionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalActionGDNodes", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalActionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationExternalActionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalActionGDNodes", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalActionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationExternalActionGDNodes", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalActionGDNodes", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalActionGDNodes", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1SpecialAnimationExternalActionGDNodes",
        "org.allbinary.game.canvas.GD1SpecialAnimationExternalActionGDNodes",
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
