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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameLevelBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.level
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDGamePhase1LevelBuilder

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "commonSeps", jr.call_static("CommonSeps", "getInstance_0", []))
    jr.set_field(this, "COLORS", jr.array_of("L", [jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "GREEN")]))
    jr.set_field(this, "gdResources", jr.call_static("GDResources", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m10__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
        let l_scale_layout = jr.as_i(jr.JInt(1))
        let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
        let l_layer_interface_factory = jr.call_static("LayerInterfaceFactory", "getInstance_0", [])
        jr.call(l_layer_interface_factory, "init_0", [])
        jr.set_field(jr.call_static("TempMovementBehaviorFactory", "getInstance_0", []), "movementBehavior", jr.call_static("TempNoMapMovementBehavior", "getInstance_0", []))
        let l_artificial_intelligence_interface_factory_interface_factory = jr.call_static("ArtificialIntelligenceInterfaceFactoryInterfaceFactory", "getInstance_0", [])
        jr.call(l_artificial_intelligence_interface_factory_interface_factory, "clear_0", [])
    jr.JNull
}

fn c1_m11__build(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call(this, "init_0", [])
    jr.JNull
}

fn c1_m12__visit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_layer_interface] = jargs
        jr.call(l_layer_interface, "setVisible_1", [jr.JBool(True)])
        jr.call(jr.get_field(this, "layerManager"), "append_1", [l_layer_interface])
    jr.JNull
}

fn c1_jinit9(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_layer_manager] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "layerManager", l_layer_manager)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDGamePhase1LevelBuilder",
        "org.allbinary.game.level.GDGamePhase1LevelBuilder",
        "Object",
        ["LayerInterfaceVisitor"],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("commonSeps", jr.JNull), #("COLORS", jr.JNull), #("gdResources", jr.JNull), #("layerManager", jr.JNull), #("generatedWidth", jr.JInt(0)), #("generatedHeight", jr.JInt(0))],
        [],
        [
            jr.Method("init_0", [], False, c1_m10__init), 
            jr.Method("build_0", [], False, c1_m11__build), 
            jr.Method("visit_1", ["AllBinaryLayer"], False, c1_m12__visit), 
            jr.Method("jinit_1", ["AllBinaryGameLayerManager"], False, c1_jinit9)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.level
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDGameTitleLevelBuilder

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "commonSeps", jr.call_static("CommonSeps", "getInstance_0", []))
    jr.set_field(this, "COLORS", jr.array_of("L", [jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "GREEN")]))
    jr.set_field(this, "gdResources", jr.call_static("GDResources", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m10__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
        let l_scale_layout = jr.as_i(jr.JInt(1))
        let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
        let l_layer_interface_factory = jr.call_static("LayerInterfaceFactory", "getInstance_0", [])
        jr.call(l_layer_interface_factory, "init_0", [])
        jr.set_field(jr.call_static("TempMovementBehaviorFactory", "getInstance_0", []), "movementBehavior", jr.call_static("TempNoMapMovementBehavior", "getInstance_0", []))
        let l_artificial_intelligence_interface_factory_interface_factory = jr.call_static("ArtificialIntelligenceInterfaceFactoryInterfaceFactory", "getInstance_0", [])
        jr.call(l_artificial_intelligence_interface_factory_interface_factory, "clear_0", [])
    jr.JNull
}

fn c1_m11__build(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.call(this, "init_0", [])
    jr.JNull
}

fn c1_m12__visit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_layer_interface] = jargs
        jr.call(l_layer_interface, "setVisible_1", [jr.JBool(True)])
        jr.call(jr.get_field(this, "layerManager"), "append_1", [l_layer_interface])
    jr.JNull
}

fn c1_jinit9(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_layer_manager] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "layerManager", l_layer_manager)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDGameTitleLevelBuilder",
        "org.allbinary.game.level.GDGameTitleLevelBuilder",
        "Object",
        ["LayerInterfaceVisitor"],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("commonSeps", jr.JNull), #("COLORS", jr.JNull), #("gdResources", jr.JNull), #("layerManager", jr.JNull), #("generatedWidth", jr.JInt(0)), #("generatedHeight", jr.JInt(0))],
        [],
        [
            jr.Method("init_0", [], False, c1_m10__init), 
            jr.Method("build_0", [], False, c1_m11__build), 
            jr.Method("visit_1", ["AllBinaryLayer"], False, c1_m12__visit), 
            jr.Method("jinit_1", ["AllBinaryGameLayerManager"], False, c1_jinit9)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
