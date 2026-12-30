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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDGlobalsGDResources

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "basicColorUtil", jr.call_static("BasicColorUtil", "getInstance_0", []))
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "smallBasicColorCacheFactory", jr.call_static("SmallBasicColorCacheFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "specialAnimationResources", jr.call_static("GDGlobalSpecialAnimationResources", "getInstance_0", []))
    jr.set_field(this, "animationInterfaceFactoryInterfaceFactory", jr.new("GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GDGlobalsGDResources", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GDGlobalsGDResources", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GDGlobalsGDResources", "instance", jr.new("GDGlobalsGDResources", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GDGlobalsGDResources", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GDGlobalsGDResources", "instance")
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.call(jr.get_inherited(this, "GDGlobalsGDResources", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGlobalsGDResources", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GDGlobalsGDResources", "commonStrings"), "CONSTRUCTOR")])
        let l_features = jr.call_static("Features", "getInstance_0", [])
        let l_open_g_l_feature_factory = jr.call_static("OpenGLFeatureFactory", "getInstance_0", [])
        let l_is_threed = jr.cell(jr.JBool(False))
        case jr.truth(case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_2D_AND_3D")])) { True -&gt; jr.JBool(True) False -&gt; jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_3D")]) }) {
            True -&gt; {
            jr.set(l_is_threed, jr.JBool(True))
            Nil
        }
            False -&gt; Nil
        }
        jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "init_1", [jr.JInt(-1)])
        let l_scale = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
        let l_color_as_int = jr.as_i(jr.JInt(0))
        let l_basic_color = jr.JNull
        let l_size = jr.as_i(jr.JInt(0))
        jr.call(jr.get_inherited(this, "GDGlobalsGDResources", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGlobalsGDResources", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GDGlobalsGDResources", "commonStrings"), "CONSTRUCTOR")])
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDGlobalsGDResources",
        "org.allbinary.game.canvas.GDGlobalsGDResources",
        "SpecialAnimation",
        [],
        False,
        [#("basicColorUtil", jr.JNull), #("pointFactory", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("specialAnimationResources", jr.JNull), #("animationInterfaceFactoryInterfaceFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstanceOrCreate_0", [], True, c1_m2__getinstanceorcreate), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
