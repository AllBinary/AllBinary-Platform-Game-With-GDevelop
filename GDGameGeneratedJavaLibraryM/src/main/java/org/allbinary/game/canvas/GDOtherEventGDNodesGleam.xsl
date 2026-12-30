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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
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
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/><xsl:call-template name="fragment41"/><xsl:call-template name="fragment42"/><xsl:call-template name="fragment43"/><xsl:call-template name="fragment44"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment45"/><xsl:call-template name="fragment46"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment47"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class(), c6_class(), c7_class(), c8_class(), c9_class(), c10_class(), c11_class(), c12_class(), c13_class(), c14_class(), c15_class(), c16_class(), c17_class(), c18_class(), c19_class(), c20_class(), c21_class(), c22_class(), c23_class(), c24_class(), c25_class(), c26_class(), c27_class(), c28_class(), c29_class(), c30_class(), c31_class(), c32_class(), c33_class(), c34_class(), c35_class(), c36_class(), c37_class(), c38_class(), c39_class(), c40_class(), c41_class()]
}

// class GD0BuiltIn0GDNodes

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>", jr.new_with("GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode", this, [], []))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>", jr.new_with("GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode", this, [], []))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>", jr.new_with("GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode", this, [], []))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>", jr.new_with("GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode", this, [], []))
    jr.set_field(this, "NODE_17722", jr.new_with("GD0BuiltIn0GDNodes$GD17722GDNode", this, [], []))
    jr.set_field(this, "NODE_17773", jr.new_with("GD0BuiltIn0GDNodes$GD17773GDNode", this, [], []))
    jr.set_field(this, "NODE_17801", jr.new_with("GD0BuiltIn0GDNodes$GD17801GDNode", this, [], []))
    jr.set_field(this, "NODE_17831", jr.new_with("GD0BuiltIn0GDNodes$GD17831GDNode", this, [], []))
    jr.set_field(this, "NODE_17910", jr.new_with("GD0BuiltIn0GDNodes$GD17910GDNode", this, [], []))
    jr.set_field(this, "NODE_18211", jr.new_with("GD0BuiltIn0GDNodes$GD18211GDNode", this, [], []))
    jr.set_field(this, "NODE_18241", jr.new_with("GD0BuiltIn0GDNodes$GD18241GDNode", this, [], []))
    jr.set_field(this, "NODE_18301", jr.new_with("GD0BuiltIn0GDNodes$GD18301GDNode", this, [], []))
    jr.set_field(this, "NODE_18551", jr.new_with("GD0BuiltIn0GDNodes$GD18551GDNode", this, [], []))
    jr.set_field(this, "NODE_18610", jr.new_with("GD0BuiltIn0GDNodes$GD18610GDNode", this, [], []))
    jr.set_field(this, "NODE_18701", jr.new_with("GD0BuiltIn0GDNodes$GD18701GDNode", this, [], []))
    jr.set_field(this, "NODE_18711", jr.new_with("GD0BuiltIn0GDNodes$GD18711GDNode", this, [], []))
    jr.set_field(this, "NODE_18770", jr.new_with("GD0BuiltIn0GDNodes$GD18770GDNode", this, [], []))
    jr.set_field(this, "NODE_18890", jr.new_with("GD0BuiltIn0GDNodes$GD18890GDNode", this, [], []))
    jr.set_field(this, "NODE_18970", jr.new_with("GD0BuiltIn0GDNodes$GD18970GDNode", this, [], []))
    jr.set_field(this, "NODE_19072", jr.new_with("GD0BuiltIn0GDNodes$GD19072GDNode", this, [], []))
    jr.set_field(this, "NODE_19652", jr.new_with("GD0BuiltIn0GDNodes$GD19652GDNode", this, [], []))
    jr.set_field(this, "NODE_19743", jr.new_with("GD0BuiltIn0GDNodes$GD19743GDNode", this, [], []))
    jr.set_field(this, "NODE_19810", jr.new_with("GD0BuiltIn0GDNodes$GD19810GDNode", this, [], []))
    jr.set_field(this, "NODE_19883", jr.new_with("GD0BuiltIn0GDNodes$GD19883GDNode", this, [], []))
    jr.set_field(this, "NODE_20030", jr.new_with("GD0BuiltIn0GDNodes$GD20030GDNode", this, [], []))
    jr.set_field(this, "NODE_20121", jr.new_with("GD0BuiltIn0GDNodes$GD20121GDNode", this, [], []))
    jr.set_field(this, "NODE_20144", jr.new_with("GD0BuiltIn0GDNodes$GD20144GDNode", this, [], []))
    jr.set_field(this, "NODE_20354", jr.new_with("GD0BuiltIn0GDNodes$GD20354GDNode", this, [], []))
    jr.set_field(this, "NODE_20432", jr.new_with("GD0BuiltIn0GDNodes$GD20432GDNode", this, [], []))
    jr.set_field(this, "NODE_20520", jr.new_with("GD0BuiltIn0GDNodes$GD20520GDNode", this, [], []))
    jr.set_field(this, "NODE_20543", jr.new_with("GD0BuiltIn0GDNodes$GD20543GDNode", this, [], []))
    jr.set_field(this, "NODE_20603", jr.new_with("GD0BuiltIn0GDNodes$GD20603GDNode", this, [], []))
    jr.set_field(this, "NODE_20722", jr.new_with("GD0BuiltIn0GDNodes$GD20722GDNode", this, [], []))
    jr.set_field(this, "NODE_20744", jr.new_with("GD0BuiltIn0GDNodes$GD20744GDNode", this, [], []))
    jr.set_field(this, "NODE_20991", jr.new_with("GD0BuiltIn0GDNodes$GD20991GDNode", this, [], []))
    jr.set_field(this, "NODE_21014", jr.new_with("GD0BuiltIn0GDNodes$GD21014GDNode", this, [], []))
    jr.set_field(this, "NODE_21072", jr.new_with("GD0BuiltIn0GDNodes$GD21072GDNode", this, [], []))
    jr.set_field(this, "NODE_21142", jr.new_with("GD0BuiltIn0GDNodes$GD21142GDNode", this, [], []))
    jr.set_field(this, "NODE_21172", jr.new_with("GD0BuiltIn0GDNodes$GD21172GDNode", this, [], []))
    jr.set_field(this, "NODE_21241", jr.new_with("GD0BuiltIn0GDNodes$GD21241GDNode", this, [], []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0BuiltIn0GDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0BuiltIn0GDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0BuiltIn0GDNodes", "instance", jr.new("GD0BuiltIn0GDNodes", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0BuiltIn0GDNodes", "instance")
}

fn c1_jinit16(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("gdObjectsFactory", jr.JNull), #("globals", jr.JNull), #("imageResources", jr.JNull), #("NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>", jr.JNull), #("NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>", jr.JNull), #("NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>", jr.JNull), #("NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>", jr.JNull), #("NODE_17722", jr.JNull), #("NODE_17773", jr.JNull), #("NODE_17801", jr.JNull), #("NODE_17831", jr.JNull), #("NODE_17910", jr.JNull), #("NODE_18211", jr.JNull), #("NODE_18241", jr.JNull), #("NODE_18301", jr.JNull), #("NODE_18551", jr.JNull), #("NODE_18610", jr.JNull), #("NODE_18701", jr.JNull), #("NODE_18711", jr.JNull), #("NODE_18770", jr.JNull), #("NODE_18890", jr.JNull), #("NODE_18970", jr.JNull), #("NODE_19072", jr.JNull), #("NODE_19652", jr.JNull), #("NODE_19743", jr.JNull), #("NODE_19810", jr.JNull), #("NODE_19883", jr.JNull), #("NODE_20030", jr.JNull), #("NODE_20121", jr.JNull), #("NODE_20144", jr.JNull), #("NODE_20354", jr.JNull), #("NODE_20432", jr.JNull), #("NODE_20520", jr.JNull), #("NODE_20543", jr.JNull), #("NODE_20603", jr.JNull), #("NODE_20722", jr.JNull), #("NODE_20744", jr.JNull), #("NODE_20991", jr.JNull), #("NODE_21014", jr.JNull), #("NODE_21072", jr.JNull), #("NODE_21142", jr.JNull), #("NODE_21172", jr.JNull), #("NODE_21241", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit16)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>", jr.JStr("Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c2_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c2_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.JBool(True)
}

fn c2_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c2_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
    jr.JBool(True)
}

fn c2_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(</xsl:text><xsl:value-of select="$node17091"/><xsl:text>)])
            c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c2_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c2_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c2_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c2_m11__processgd), 
            jr.Method("processReleased_0", [], False, c2_m12__processreleased), 
            jr.Method("jinit_0", [], False, c2_jinit6)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode

fn c3_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>", jr.JStr("Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c3_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17688")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17831")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17956")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18127")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c3_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")), "processIndex_1", [l_index3])
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17688")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17831")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17956")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18127")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c3_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17688")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17831")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17956")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18127")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c3_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")), "processGD_1", [l_game_layer_array])
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17688")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17831")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17956")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18127")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c3_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17688")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17831")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17956")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18127")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c3_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(</xsl:text><xsl:value-of select="$node17114"/><xsl:text>)])
            c3_jfields(this)
    this
}

fn c3_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c3_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c3_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c3_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c3_m11__processgd), 
            jr.Method("processReleased_0", [], False, c3_m12__processreleased), 
            jr.Method("jinit_0", [], False, c3_jinit6)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode

fn c4_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    jr.set_field(this, "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>", jr.JStr("Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="))
    jr.JNull
}

fn c4_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c4_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c4_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c4_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c4_m11__processlist(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_layer_list] = jargs
            let l__right_g_d_game_layer = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                jr.set(l__right_g_d_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(11), jr.get(l__right_g_d_game_layer))
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                case jr.truth(jr.gt(l_initial_size, jr.call(l_gd_game_layer_list, "size_0", []))) {
                    True -&gt; {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True)
                    Nil
                }
                    False -&gt; Nil
                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
    jr.JNull
}

fn c4_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)])
            c4_jfields(this)
    this
}

fn c4_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c4_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c4_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c4_m10__processgd), 
            jr.Method("processList_1", ["BasicArrayList"], False, c4_m11__processlist), 
            jr.Method("jinit_0", [], False, c4_jinit6)],
        c4_jfields,
        c4_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode

fn c5_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>", jr.JStr("Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="))
    jr.JNull
}

fn c5_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c5_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c5_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c5_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c5_m11__processlist(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_layer_list] = jargs
            let l__ship_g_d_game_layer = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                jr.set(l__ship_g_d_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(7), jr.get(l__ship_g_d_game_layer))
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                case jr.truth(jr.gt(l_initial_size, jr.call(l_gd_game_layer_list, "size_0", []))) {
                    True -&gt; {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True)
                    Nil
                }
                    False -&gt; Nil
                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
    jr.JNull
}

fn c5_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)])
            c5_jfields(this)
    this
}

fn c5_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c5_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c5_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c5_m10__processgd), 
            jr.Method("processList_1", ["BasicArrayList"], False, c5_m11__processlist), 
            jr.Method("jinit_0", [], False, c5_jinit6)],
        c5_jfields,
        c5_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD17722GDNode

fn c6_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_17722", jr.JStr("Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="))
    jr.JNull
}

fn c6_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c6_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c6_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c6_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    jr.JBool(True)
}

fn c6_m11__processlist(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_layer_list] = jargs
            let l__background_g_d_game_layer = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                jr.set(l__background_g_d_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(8), jr.get(l__background_g_d_game_layer))
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17727")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17748")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                case jr.truth(jr.gt(l_initial_size, jr.call(l_gd_game_layer_list, "size_0", []))) {
                    True -&gt; {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True)
                    Nil
                }
                    False -&gt; Nil
                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
    jr.JNull
}

fn c6_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17722)])
            c6_jfields(this)
    this
}

fn c6_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD17722GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD17722GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_17722", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c6_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c6_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c6_m10__processgd), 
            jr.Method("processList_1", ["BasicArrayList"], False, c6_m11__processlist), 
            jr.Method("jinit_0", [], False, c6_jinit6)],
        c6_jfields,
        c6_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD17773GDNode

fn c7_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_17773", jr.JStr("Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="))
    jr.JNull
}

fn c7_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c7_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c7_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c7_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c7_m11__processlist(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_layer_list] = jargs
            let l__base_g_d_game_layer = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                jr.set(l__base_g_d_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(19), jr.get(l__base_g_d_game_layer))
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17778")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                case jr.truth(jr.gt(l_initial_size, jr.call(l_gd_game_layer_list, "size_0", []))) {
                    True -&gt; {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True)
                    Nil
                }
                    False -&gt; Nil
                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
    jr.JNull
}

fn c7_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17773)])
            c7_jfields(this)
    this
}

fn c7_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD17773GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD17773GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_17773", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c7_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c7_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c7_m10__processgd), 
            jr.Method("processList_1", ["BasicArrayList"], False, c7_m11__processlist), 
            jr.Method("jinit_0", [], False, c7_jinit6)],
        c7_jfields,
        c7_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD17801GDNode

fn c8_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.JNull
}

fn c8_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c8_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17801)])
            c8_jfields(this)
    this
}

fn c8_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD17801GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD17801GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull)],
        [],
        [
            jr.Method("jinit_0", [], False, c8_jinit6)],
        c8_jfields,
        c8_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD17831GDNode

fn c9_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_17831", jr.JStr("Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c9_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c9_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")), "process_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17859")), "process_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17910")), "process_0", [])
    jr.JBool(True)
}

fn c9_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")), "processIndex_1", [l_index3])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17859")), "processIndex_1", [l_index3])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17910")), "processIndex_1", [l_index3])
    jr.JBool(True)
}

fn c9_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17859")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17910")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
    jr.JBool(True)
}

fn c9_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")), "processGD_1", [l_game_layer_array])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17859")), "processGD_1", [l_game_layer_array])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17910")), "processGD_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c9_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")), "processReleased_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17859")), "processReleased_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17910")), "processReleased_0", [])
    jr.JBool(False)
}

fn c9_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17831)])
            c9_jfields(this)
    this
}

fn c9_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD17831GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD17831GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_17831", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c9_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c9_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c9_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c9_m11__processgd), 
            jr.Method("processReleased_0", [], False, c9_m12__processreleased), 
            jr.Method("jinit_0", [], False, c9_jinit6)],
        c9_jfields,
        c9_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD17910GDNode

fn c10_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_17910", jr.JStr("Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="))
    jr.JNull
}

fn c10_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c10_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c10_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c10_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c10_m11__processlist(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_layer_list] = jargs
            let l__base_g_d_game_layer = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                jr.set(l__base_g_d_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(19), jr.get(l__base_g_d_game_layer))
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17915")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17933")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                case jr.truth(jr.gt(l_initial_size, jr.call(l_gd_game_layer_list, "size_0", []))) {
                    True -&gt; {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True)
                    Nil
                }
                    False -&gt; Nil
                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
    jr.JNull
}

fn c10_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17910)])
            c10_jfields(this)
    this
}

fn c10_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD17910GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD17910GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_17910", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c10_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c10_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c10_m10__processgd), 
            jr.Method("processList_1", ["BasicArrayList"], False, c10_m11__processlist), 
            jr.Method("jinit_0", [], False, c10_jinit6)],
        c10_jfields,
        c10_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD18211GDNode

fn c11_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.JNull
}

fn c11_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c11_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18211)])
            c11_jfields(this)
    this
}

fn c11_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD18211GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18211GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull)],
        [],
        [
            jr.Method("jinit_0", [], False, c11_jinit6)],
        c11_jfields,
        c11_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD18241GDNode

fn c12_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18241", jr.JStr("Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c12_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c12_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18246")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18264")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18282")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c12_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18246")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18264")), "processIndex_1", [l_index3])
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18282")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c12_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18246")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18264")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18282")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c12_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18246")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18264")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18282")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c12_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18246")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18264")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18282")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c12_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18241)])
            c12_jfields(this)
    this
}

fn c12_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD18241GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18241GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_18241", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c12_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c12_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c12_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c12_m11__processgd), 
            jr.Method("processReleased_0", [], False, c12_m12__processreleased), 
            jr.Method("jinit_0", [], False, c12_jinit6)],
        c12_jfields,
        c12_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD18301GDNode

fn c13_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18301", jr.JStr("Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c13_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c13_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18306")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18324")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18338")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18350")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18362")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c13_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18306")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18324")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18338")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18350")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18362")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c13_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18306")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18324")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18338")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18350")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18362")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c13_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18306")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18324")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18338")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18350")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18362")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c13_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18306")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18324")), "processReleased_0", [])
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18338")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18350")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18362")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c13_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18301)])
            c13_jfields(this)
    this
}

fn c13_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD18301GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18301GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_18301", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c13_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c13_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c13_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c13_m11__processgd), 
            jr.Method("processReleased_0", [], False, c13_m12__processreleased), 
            jr.Method("jinit_0", [], False, c13_jinit6)],
        c13_jfields,
        c13_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD18551GDNode

fn c14_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18551", jr.JStr("Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="))
    jr.JNull
}

fn c14_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c14_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader2GDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c14_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c14_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader2GDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c14_m11__processlist(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_layer_list] = jargs
            let l__invader2_g_d_game_layer = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                jr.set(l__invader2_g_d_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(5), jr.get(l__invader2_g_d_game_layer))
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18574")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18592")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18610")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18701")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                case jr.truth(jr.gt(l_initial_size, jr.call(l_gd_game_layer_list, "size_0", []))) {
                    True -&gt; {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True)
                    Nil
                }
                    False -&gt; Nil
                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
    jr.JNull
}

fn c14_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18551)])
            c14_jfields(this)
    this
}

fn c14_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD18551GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18551GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_18551", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c14_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c14_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c14_m10__processgd), 
            jr.Method("processList_1", ["BasicArrayList"], False, c14_m11__processlist), 
            jr.Method("jinit_0", [], False, c14_jinit6)],
        c14_jfields,
        c14_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD18610GDNode

fn c15_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18610", jr.JStr("Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c15_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c15_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18615")), "process_0", [])
    jr.JBool(True)
}

fn c15_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18615")), "processIndex_1", [l_index3])
    jr.JBool(True)
}

fn c15_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18615")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
    jr.JBool(True)
}

fn c15_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18615")), "processGD_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c15_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18615")), "processReleased_0", [])
    jr.JBool(False)
}

fn c15_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18610)])
            c15_jfields(this)
    this
}

fn c15_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD18610GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18610GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_18610", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c15_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c15_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c15_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c15_m11__processgd), 
            jr.Method("processReleased_0", [], False, c15_m12__processreleased), 
            jr.Method("jinit_0", [], False, c15_jinit6)],
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        c15_jfields,
        c15_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD18701GDNode

fn c16_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18701", jr.JStr("Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c16_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c16_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c16_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c16_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.JBool(True)
}

fn c16_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c16_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
    jr.JBool(False)
}

fn c16_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18701)])
            c16_jfields(this)
    this
}

fn c16_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD18701GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18701GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_18701", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c16_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c16_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c16_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c16_m11__processgd), 
            jr.Method("processReleased_0", [], False, c16_m12__processreleased), 
            jr.Method("jinit_0", [], False, c16_jinit6)],
        c16_jfields,
        c16_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD18711GDNode

fn c17_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18711", jr.JStr("Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="))
    jr.JNull
}

fn c17_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c17_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader3GDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c17_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c17_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader3GDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c17_m11__processlist(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_layer_list] = jargs
            let l__invader3_g_d_game_layer = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                jr.set(l__invader3_g_d_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(6), jr.get(l__invader3_g_d_game_layer))
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18716")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18734")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18752")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18770")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                case jr.truth(jr.gt(l_initial_size, jr.call(l_gd_game_layer_list, "size_0", []))) {
                    True -&gt; {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True)
                    Nil
                }
                    False -&gt; Nil
                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
    jr.JNull
}

fn c17_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18711)])
            c17_jfields(this)
    this
}

fn c17_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD18711GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18711GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_18711", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c17_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c17_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c17_m10__processgd), 
            jr.Method("processList_1", ["BasicArrayList"], False, c17_m11__processlist), 
            jr.Method("jinit_0", [], False, c17_jinit6)],
        c17_jfields,
        c17_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD18770GDNode

fn c18_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18770", jr.JStr("Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c18_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c18_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18775")), "process_0", [])
    jr.JBool(True)
}

fn c18_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18775")), "processIndex_1", [l_index3])
    jr.JBool(True)
}

fn c18_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18775")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
    jr.JBool(True)
}

fn c18_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18775")), "processGD_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c18_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18775")), "processReleased_0", [])
    jr.JBool(False)
}

fn c18_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18770)])
            c18_jfields(this)
    this
}

fn c18_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD18770GDNode",
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18770GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_18770", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c18_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c18_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c18_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c18_m11__processgd), 
            jr.Method("processReleased_0", [], False, c18_m12__processreleased), 
            jr.Method("jinit_0", [], False, c18_jinit6)],
        c18_jfields,
        c18_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD18890GDNode

fn c19_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18890", jr.JStr("Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c19_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c19_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18895")), "process_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18909")), "process_0", [])
    jr.JBool(True)
}

fn c19_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18895")), "processIndex_1", [l_index3])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18909")), "processIndex_1", [l_index3])
    jr.JBool(True)
}

fn c19_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18895")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18909")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
    jr.JBool(True)
}

fn c19_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18895")), "processGD_1", [l_game_layer_array])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18909")), "processGD_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c19_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18895")), "processReleased_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18909")), "processReleased_0", [])
    jr.JBool(False)
}

fn c19_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18890)])
            c19_jfields(this)
    this
}

fn c19_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD18890GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18890GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_18890", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c19_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c19_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c19_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c19_m11__processgd), 
            jr.Method("processReleased_0", [], False, c19_m12__processreleased), 
            jr.Method("jinit_0", [], False, c19_jinit6)],
        c19_jfields,
        c19_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD18970GDNode

fn c20_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18970", jr.JStr("Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c20_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c20_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18975")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18993")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19011")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19029")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c20_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18975")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18993")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19011")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19029")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c20_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18975")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18993")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19011")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19029")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c20_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18975")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18993")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19011")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19029")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            }
    jr.JBool(True)
}

fn c20_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18975")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18993")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19011")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19029")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c20_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18970)])
            c20_jfields(this)
    this
}

fn c20_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD18970GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD18970GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_18970", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c20_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c20_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c20_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c20_m11__processgd), 
            jr.Method("processReleased_0", [], False, c20_m12__processreleased), 
            jr.Method("jinit_0", [], False, c20_jinit6)],
        c20_jfields,
        c20_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD19072GDNode

fn c21_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19072", jr.JStr("Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c21_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c21_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19077")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19095")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19113")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c21_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19077")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19095")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19113")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c21_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19077")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19095")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19113")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c21_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19077")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19095")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19113")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c21_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19077")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19095")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19113")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c21_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19072)])
            c21_jfields(this)
    this
}

fn c21_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD19072GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD19072GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19072", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c21_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c21_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c21_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c21_m11__processgd), 
            jr.Method("processReleased_0", [], False, c21_m12__processreleased), 
            jr.Method("jinit_0", [], False, c21_jinit6)],
        c21_jfields,
        c21_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD19652GDNode

fn c22_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19652", jr.JStr("Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c22_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c22_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c22_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c22_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19657")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19676")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c22_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19657")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19676")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c22_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19657")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19676")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c22_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19652)])
            c22_jfields(this)
    this
}

fn c22_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD19652GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD19652GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19652", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c22_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c22_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c22_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c22_m11__processgd), 
            jr.Method("processReleased_0", [], False, c22_m12__processreleased), 
            jr.Method("jinit_0", [], False, c22_jinit6)],
        c22_jfields,
        c22_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD19743GDNode

fn c23_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19743", jr.JStr("Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c23_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c23_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19748")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c23_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19748")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c23_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19748")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c23_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19748")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c23_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19748")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c23_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19743)])
            c23_jfields(this)
    this
}

fn c23_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD19743GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD19743GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19743", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c23_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c23_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c23_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c23_m11__processgd), 
            jr.Method("processReleased_0", [], False, c23_m12__processreleased), 
            jr.Method("jinit_0", [], False, c23_jinit6)],
        c23_jfields,
        c23_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD19810GDNode

fn c24_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19810", jr.JStr("Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c24_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c24_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19815")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19833")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19855")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19833")), "processEnd_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c24_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19815")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19833")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19855")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19833")), "processEnd_0", [])
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c24_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19815")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19833")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19855")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19833")), "processEnd_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c24_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19815")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19833")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19855")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19833")), "processEnd_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c24_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19815")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19855")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19833")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c24_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19810)])
            c24_jfields(this)
    this
}

fn c24_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD19810GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD19810GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19810", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c24_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c24_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c24_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c24_m11__processgd), 
            jr.Method("processReleased_0", [], False, c24_m12__processreleased), 
            jr.Method("jinit_0", [], False, c24_jinit6)],
        c24_jfields,
        c24_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD19883GDNode

fn c25_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19883", jr.JStr("Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="))
    jr.JNull
}

fn c25_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c25_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c25_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c25_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.JBool(True)
}

fn c25_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c25_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
    jr.JBool(True)
}

fn c25_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19883)])
            c25_jfields(this)
    this
}

fn c25_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD19883GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD19883GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19883", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c25_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c25_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c25_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c25_m11__processgd), 
            jr.Method("processReleased_0", [], False, c25_m12__processreleased), 
            jr.Method("jinit_0", [], False, c25_jinit6)],
        c25_jfields,
        c25_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD20030GDNode

fn c26_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20030", jr.JStr("Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c26_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c26_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c26_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c26_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20035")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20049")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c26_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20035")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20049")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c26_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20035")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20049")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>}

fn c26_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20030)])
            c26_jfields(this)
    this
}

fn c26_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD20030GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20030GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20030", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c26_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c26_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c26_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c26_m11__processgd), 
            jr.Method("processReleased_0", [], False, c26_m12__processreleased), 
            jr.Method("jinit_0", [], False, c26_jinit6)],
        c26_jfields,
        c26_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD20121GDNode

fn c27_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20121", jr.JStr("Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="))
    jr.JNull
}

fn c27_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c27_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c27_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c27_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.JBool(True)
}

fn c27_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c27_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
    jr.JBool(True)
}

fn c27_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20121)])
            c27_jfields(this)
    this
}

fn c27_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD20121GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20121GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20121", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c27_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c27_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c27_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c27_m11__processgd), 
            jr.Method("processReleased_0", [], False, c27_m12__processreleased), 
            jr.Method("jinit_0", [], False, c27_jinit6)],
        c27_jfields,
        c27_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD20144GDNode

fn c28_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20144", jr.JStr("Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c28_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c28_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20149")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20168")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20182")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20196")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20232")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c28_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20149")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20168")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20182")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20196")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20232")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c28_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20149")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20168")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20182")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20196")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20232")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c28_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20149")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20168")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20182")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20196")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")), "processGD_1", [l_game_layer_array])
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20232")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c28_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20149")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20168")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20182")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20196")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20232")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c28_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20144)])
            c28_jfields(this)
    this
}

fn c28_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD20144GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20144GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20144", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c28_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c28_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c28_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c28_m11__processgd), 
            jr.Method("processReleased_0", [], False, c28_m12__processreleased), 
            jr.Method("jinit_0", [], False, c28_jinit6)],
        c28_jfields,
        c28_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD20354GDNode

fn c29_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20354", jr.JStr("Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c29_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c29_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20359")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20378")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20392")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20406")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c29_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20359")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20378")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20392")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20406")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c29_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20359")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20378")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20392")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20406")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c29_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20359")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20378")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20392")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20406")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c29_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20359")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20378")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20392")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20406")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c29_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20354)])
            c29_jfields(this)
    this
}

fn c29_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD20354GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20354GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20354", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c29_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c29_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c29_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c29_m11__processgd), 
            jr.Method("processReleased_0", [], False, c29_m12__processreleased), 
            jr.Method("jinit_0", [], False, c29_jinit6)],
        c29_jfields,
        c29_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD20432GDNode

fn c30_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20432", jr.JStr("Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="))
    jr.JNull
}

fn c30_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c30_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c30_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c30_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c30_m11__processlist(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_layer_list] = jargs
            let l__bullet_g_d_game_layer = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                jr.set(l__bullet_g_d_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(9), jr.get(l__bullet_g_d_game_layer))
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20437")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20455")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                case jr.truth(jr.gt(l_initial_size, jr.call(l_gd_game_layer_list, "size_0", []))) {
                    True -&gt; {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True)
                    Nil
                }
                    False -&gt; Nil
                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
    jr.JNull
}

fn c30_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20432)])
            c30_jfields(this)
    this
}

fn c30_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD20432GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20432GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20432", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c30_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c30_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c30_m10__processgd), 
            jr.Method("processList_1", ["BasicArrayList"], False, c30_m11__processlist), 
            jr.Method("jinit_0", [], False, c30_jinit6)],
        c30_jfields,
        c30_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD20520GDNode

fn c31_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20520", jr.JStr("Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="))
    jr.JNull
}

fn c31_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c31_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c31_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c31_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c31_m11__processlist(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_layer_list] = jargs
            let l__bomb_g_d_game_layer = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                jr.set(l__bomb_g_d_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(16), jr.get(l__bomb_g_d_game_layer))
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20525")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20543")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                case jr.truth(jr.gt(l_initial_size, jr.call(l_gd_game_layer_list, "size_0", []))) {
                    True -&gt; {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True)
                    Nil
                }
                    False -&gt; Nil
                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
    jr.JNull
}

fn c31_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20520)])
            c31_jfields(this)
    this
}

fn c31_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD20520GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20520GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20520", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c31_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c31_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c31_m10__processgd), 
            jr.Method("processList_1", ["BasicArrayList"], False, c31_m11__processlist), 
            jr.Method("jinit_0", [], False, c31_jinit6)],
        c31_jfields,
        c31_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD20543GDNode

fn c32_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20543", jr.JStr("Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c32_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c32_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20548")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20566")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20580")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c32_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20548")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20566")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20580")), "processIndex_1", [l_index3])
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c32_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20548")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20566")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20580")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c32_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20548")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20566")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20580")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c32_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20548")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20566")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20580")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c32_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20543)])
            c32_jfields(this)
    this
}

fn c32_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD20543GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20543GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20543", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c32_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c32_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c32_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c32_m11__processgd), 
            jr.Method("processReleased_0", [], False, c32_m12__processreleased), 
            jr.Method("jinit_0", [], False, c32_jinit6)],
        c32_jfields,
        c32_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD20603GDNode

fn c33_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20603", jr.JStr("Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c33_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c33_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20608")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20627")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20641")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20655")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20673")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c33_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20608")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20627")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20641")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20655")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20673")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c33_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20608")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20627")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20641")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20655")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20673")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c33_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20608")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20627")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20641")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20655")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20673")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c33_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20608")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20627")), "processReleased_0", [])
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20641")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20655")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20673")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c33_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20603)])
            c33_jfields(this)
    this
}

fn c33_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD20603GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20603GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20603", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c33_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c33_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c33_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c33_m11__processgd), 
            jr.Method("processReleased_0", [], False, c33_m12__processreleased), 
            jr.Method("jinit_0", [], False, c33_jinit6)],
        c33_jfields,
        c33_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD20722GDNode

fn c34_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20722", jr.JStr("Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c34_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c34_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20727")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20744")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c34_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20727")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20744")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c34_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20727")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20744")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c34_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20727")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20744")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c34_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20727")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20744")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c34_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20722)])
            c34_jfields(this)
    this
}

fn c34_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD20722GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20722GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20722", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c34_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c34_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c34_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c34_m11__processgd), 
            jr.Method("processReleased_0", [], False, c34_m12__processreleased), 
            jr.Method("jinit_0", [], False, c34_jinit6)],
        c34_jfields,
        c34_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD20744GDNode

fn c35_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20744", jr.JStr("Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c35_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c35_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20749")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20767")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20789")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20767")), "processEnd_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c35_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20749")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20767")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20789")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20767")), "processEnd_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c35_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20749")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20767")), "processCreate_0", [])
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20789")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20767")), "processEnd_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c35_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20749")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20767")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20789")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20767")), "processEnd_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c35_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20749")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20789")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20767")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c35_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20744)])
            c35_jfields(this)
    this
}

fn c35_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD20744GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20744GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20744", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c35_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c35_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c35_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c35_m11__processgd), 
            jr.Method("processReleased_0", [], False, c35_m12__processreleased), 
            jr.Method("jinit_0", [], False, c35_jinit6)],
        c35_jfields,
        c35_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD20991GDNode

fn c36_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20991", jr.JStr("Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="))
    jr.JNull
}

fn c36_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c36_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c36_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c36_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.JBool(True)
}

fn c36_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c36_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
    jr.JBool(True)
}

fn c36_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20991)])
            c36_jfields(this)
    this
}

fn c36_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD20991GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD20991GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20991", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c36_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c36_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c36_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c36_m11__processgd), 
            jr.Method("processReleased_0", [], False, c36_m12__processreleased), 
            jr.Method("jinit_0", [], False, c36_jinit6)],
        c36_jfields,
        c36_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD21014GDNode

fn c37_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_21014", jr.JStr("Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c37_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c37_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21019")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21037")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c37_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21019")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21037")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c37_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21019")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21037")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c37_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21019")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21037")), "processGD_1", [l_game_layer_array])
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c37_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21019")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21037")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c37_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(21014)])
            c37_jfields(this)
    this
}

fn c37_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD21014GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD21014GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_21014", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c37_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c37_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c37_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c37_m11__processgd), 
            jr.Method("processReleased_0", [], False, c37_m12__processreleased), 
            jr.Method("jinit_0", [], False, c37_jinit6)],
        c37_jfields,
        c37_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD21072GDNode

fn c38_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_21072", jr.JStr("Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="))
    jr.JNull
}

fn c38_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c38_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c38_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c38_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.JBool(True)
}

fn c38_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c38_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
    jr.JBool(True)
}

fn c38_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(21072)])
            c38_jfields(this)
    this
}

fn c38_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD21072GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD21072GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_21072", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c38_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c38_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c38_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c38_m11__processgd), 
            jr.Method("processReleased_0", [], False, c38_m12__processreleased), 
            jr.Method("jinit_0", [], False, c38_jinit6)],
        c38_jfields,
        c38_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD21142GDNode

fn c39_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.JNull
}

fn c39_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c39_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(21142)])
            c39_jfields(this)
    this
}

fn c39_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD21142GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD21142GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull)],
        [],
        [
            jr.Method("jinit_0", [], False, c39_jinit6)],
        c39_jfields,
        c39_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD21172GDNode

fn c40_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_21172", jr.JStr("Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c40_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c40_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21177")), "process_0", [])
    jr.JBool(True)
}

fn c40_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21177")), "processIndex_1", [l_index3])
    jr.JBool(True)
}

fn c40_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21177")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
    jr.JBool(True)
}

fn c40_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21177")), "processGD_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c40_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21177")), "processReleased_0", [])
    jr.JBool(False)
}

fn c40_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(21172)])
            c40_jfields(this)
    this
}

fn c40_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD21172GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD21172GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_21172", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c40_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c40_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c40_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c40_m11__processgd), 
            jr.Method("processReleased_0", [], False, c40_m12__processreleased), 
            jr.Method("jinit_0", [], False, c40_jinit6)],
        c40_jfields,
        c40_jclinit,
    )
}

// class GD0BuiltIn0GDNodes$GD21241GDNode

fn c41_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_21241", jr.JStr("Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true"))
    jr.JNull
}

fn c41_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c41_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(21241)])
            c41_jfields(this)
    this
}

fn c41_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn0GDNodes$GD21241GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes$GD21241GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_21241", jr.JNull)],
        [],
        [
            jr.Method("jinit_0", [], False, c41_jinit6)],
        c41_jfields,
        c41_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class(), c6_class(), c7_class(), c8_class(), c9_class(), c10_class(), c11_class(), c12_class(), c13_class(), c14_class(), c15_class(), c16_class(), c17_class(), c18_class(), c19_class(), c20_class(), c21_class(), c22_class(), c23_class(), c24_class(), c25_class(), c26_class(), c27_class(), c28_class(), c29_class(), c30_class(), c31_class(), c32_class(), c33_class(), c34_class(), c35_class(), c36_class(), c37_class(), c38_class(), c39_class(), c40_class(), c41_class(), c42_class(), c43_class(), c44_class(), c45_class(), c46_class(), c47_class(), c48_class()]
}

// class GD0BuiltIn1GDNodes

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD0SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>", jr.new_with("GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode", this, [], []))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>", jr.new_with("GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode", this, [], []))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>", jr.new_with("GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode", this, [], []))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>", jr.new_with("GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode", this, [], []))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>", jr.new_with("GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode", this, [], []))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>", jr.new_with("GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode", this, [], []))
    jr.set_field(this, "NODE_17658", jr.new_with("GD0BuiltIn1GDNodes$GD17658GDNode", this, [], []))
    jr.set_field(this, "NODE_17688", jr.new_with("GD0BuiltIn1GDNodes$GD17688GDNode", this, [], []))
    jr.set_field(this, "NODE_17859", jr.new_with("GD0BuiltIn1GDNodes$GD17859GDNode", this, [], []))
    jr.set_field(this, "NODE_17956", jr.new_with("GD0BuiltIn1GDNodes$GD17956GDNode", this, [], []))
    jr.set_field(this, "NODE_17979", jr.new_with("GD0BuiltIn1GDNodes$GD17979GDNode", this, [], []))
    jr.set_field(this, "NODE_18127", jr.new_with("GD0BuiltIn1GDNodes$GD18127GDNode", this, [], []))
    jr.set_field(this, "NODE_18188", jr.new_with("GD0BuiltIn1GDNodes$GD18188GDNode", this, [], []))
    jr.set_field(this, "NODE_18375", jr.new_with("GD0BuiltIn1GDNodes$GD18375GDNode", this, [], []))
    jr.set_field(this, "NODE_18397", jr.new_with("GD0BuiltIn1GDNodes$GD18397GDNode", this, [], []))
    jr.set_field(this, "NODE_18456", jr.new_with("GD0BuiltIn1GDNodes$GD18456GDNode", this, [], []))
    jr.set_field(this, "NODE_18935", jr.new_with("GD0BuiltIn1GDNodes$GD18935GDNode", this, [], []))
    jr.set_field(this, "NODE_18965", jr.new_with("GD0BuiltIn1GDNodes$GD18965GDNode", this, [], []))
    jr.set_field(this, "NODE_19029", jr.new_with("GD0BuiltIn1GDNodes$GD19029GDNode", this, [], []))
    jr.set_field(this, "NODE_19136", jr.new_with("GD0BuiltIn1GDNodes$GD19136GDNode", this, [], []))
    jr.set_field(this, "NODE_19166", jr.new_with("GD0BuiltIn1GDNodes$GD19166GDNode", this, [], []))
    jr.set_field(this, "NODE_19206", jr.new_with("GD0BuiltIn1GDNodes$GD19206GDNode", this, [], []))
    jr.set_field(this, "NODE_19236", jr.new_with("GD0BuiltIn1GDNodes$GD19236GDNode", this, [], []))
    jr.set_field(this, "NODE_19296", jr.new_with("GD0BuiltIn1GDNodes$GD19296GDNode", this, [], []))
    jr.set_field(this, "NODE_19356", jr.new_with("GD0BuiltIn1GDNodes$GD19356GDNode", this, [], []))
    jr.set_field(this, "NODE_19416", jr.new_with("GD0BuiltIn1GDNodes$GD19416GDNode", this, [], []))
    jr.set_field(this, "NODE_19476", jr.new_with("GD0BuiltIn1GDNodes$GD19476GDNode", this, [], []))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>", jr.new_with("GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode", this, [], []))
    jr.set_field(this, "NODE_19559", jr.new_with("GD0BuiltIn1GDNodes$GD19559GDNode", this, [], []))
    jr.set_field(this, "NODE_19676", jr.new_with("GD0BuiltIn1GDNodes$GD19676GDNode", this, [], []))
    jr.set_field(this, "NODE_19719", jr.new_with("GD0BuiltIn1GDNodes$GD19719GDNode", this, [], []))
    jr.set_field(this, "NODE_19786", jr.new_with("GD0BuiltIn1GDNodes$GD19786GDNode", this, [], []))
    jr.set_field(this, "NODE_19906", jr.new_with("GD0BuiltIn1GDNodes$GD19906GDNode", this, [], []))
    jr.set_field(this, "NODE_19925", jr.new_with("GD0BuiltIn1GDNodes$GD19925GDNode", this, [], []))
    jr.set_field(this, "NODE_19968", jr.new_with("GD0BuiltIn1GDNodes$GD19968GDNode", this, [], []))
    jr.set_field(this, "NODE_19987", jr.new_with("GD0BuiltIn1GDNodes$GD19987GDNode", this, [], []))
    jr.set_field(this, "NODE_20049", jr.new_with("GD0BuiltIn1GDNodes$GD20049GDNode", this, [], []))
    jr.set_field(this, "NODE_20258", jr.new_with("GD0BuiltIn1GDNodes$GD20258GDNode", this, [], []))
    jr.set_field(this, "NODE_20455", jr.new_with("GD0BuiltIn1GDNodes$GD20455GDNode", this, [], []))
    jr.set_field(this, "NODE_20497", jr.new_with("GD0BuiltIn1GDNodes$GD20497GDNode", this, [], []))
    jr.set_field(this, "NODE_20699", jr.new_with("GD0BuiltIn1GDNodes$GD20699GDNode", this, [], []))
    jr.set_field(this, "NODE_20805", jr.new_with("GD0BuiltIn1GDNodes$GD20805GDNode", this, [], []))
    jr.set_field(this, "NODE_20828", jr.new_with("GD0BuiltIn1GDNodes$GD20828GDNode", this, [], []))
    jr.set_field(this, "NODE_20877", jr.new_with("GD0BuiltIn1GDNodes$GD20877GDNode", this, [], []))
    jr.set_field(this, "NODE_21095", jr.new_with("GD0BuiltIn1GDNodes$GD21095GDNode", this, [], []))
    jr.set_field(this, "NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>", jr.new_with("GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode", this, [], []))
    jr.set_field(this, "NODE_21267", jr.new_with("GD0BuiltIn1GDNodes$GD21267GDNode", this, [], []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0BuiltIn1GDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0BuiltIn1GDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0BuiltIn1GDNodes", "instance", jr.new("GD0BuiltIn1GDNodes", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0BuiltIn1GDNodes", "instance")
}

fn c1_jinit16(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("gdObjectsFactory", jr.JNull), #("globals", jr.JNull), #("imageResources", jr.JNull), #("NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>", jr.JNull), #("NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>", jr.JNull), #("NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>", jr.JNull), #("NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>", jr.JNull), #("NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>", jr.JNull), #("NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>", jr.JNull), #("NODE_17658", jr.JNull), #("NODE_17688", jr.JNull), #("NODE_17859", jr.JNull), #("NODE_17956", jr.JNull), #("NODE_17979", jr.JNull), #("NODE_18127", jr.JNull), #("NODE_18188", jr.JNull), #("NODE_18375", jr.JNull), #("NODE_18397", jr.JNull), #("NODE_18456", jr.JNull), #("NODE_18935", jr.JNull), #("NODE_18965", jr.JNull), #("NODE_19029", jr.JNull), #("NODE_19136", jr.JNull), #("NODE_19166", jr.JNull), #("NODE_19206", jr.JNull), #("NODE_19236", jr.JNull), #("NODE_19296", jr.JNull), #("NODE_19356", jr.JNull), #("NODE_19416", jr.JNull), #("NODE_19476", jr.JNull), #("NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>", jr.JNull), #("NODE_19559", jr.JNull), #("NODE_19676", jr.JNull), #("NODE_19719", jr.JNull), #("NODE_19786", jr.JNull), #("NODE_19906", jr.JNull), #("NODE_19925", jr.JNull), #("NODE_19968", jr.JNull), #("NODE_19987", jr.JNull), #("NODE_20049", jr.JNull), #("NODE_20258", jr.JNull), #("NODE_20455", jr.JNull), #("NODE_20497", jr.JNull), #("NODE_20699", jr.JNull), #("NODE_20805", jr.JNull), #("NODE_20828", jr.JNull), #("NODE_20877", jr.JNull), #("NODE_21095", jr.JNull), #("NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>", jr.JNull), #("NODE_21267", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit16)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>
fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(</xsl:text><xsl:value-of select="$node17356"/><xsl:text>)])
            c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull)],
        [],
        [
            jr.Method("jinit_0", [], False, c2_jinit6)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode

fn c3_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c3_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(</xsl:text><xsl:value-of select="$node17386"/><xsl:text>)])
            c3_jfields(this)
    this
}

fn c3_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull)],
        [],
        [
            jr.Method("jinit_0", [], False, c3_jinit6)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode

fn c4_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>", jr.JStr("Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="))
    jr.JNull
}

fn c4_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c4_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c4_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c4_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c4_m11__processlist(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_layer_list] = jargs
            let l__left_g_d_game_layer = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                jr.set(l__left_g_d_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(10), jr.get(l__left_g_d_game_layer))
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                case jr.truth(jr.gt(l_initial_size, jr.call(l_gd_game_layer_list, "size_0", []))) {
                    True -&gt; {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True)
                    Nil
                }
                    False -&gt; Nil
                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
    jr.JNull
}

fn c4_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)])
            c4_jfields(this)
    this
}

fn c4_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c4_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c4_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c4_m10__processgd), 
            jr.Method("processList_1", ["BasicArrayList"], False, c4_m11__processlist), 
            jr.Method("jinit_0", [], False, c4_jinit6)],
        c4_jfields,
        c4_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode

fn c5_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>", jr.JStr("Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="))
    jr.JNull
}

fn c5_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c5_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c5_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c5_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c5_m11__processlist(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_layer_list] = jargs
            let l__fire_g_d_game_layer = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                jr.set(l__fire_g_d_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(12), jr.get(l__fire_g_d_game_layer))
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                case jr.truth(jr.gt(l_initial_size, jr.call(l_gd_game_layer_list, "size_0", []))) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>                    True -&gt; {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True)
                    Nil
                }
                    False -&gt; Nil
                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
    jr.JNull
}

fn c5_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)])
            c5_jfields(this)
    this
}

fn c5_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c5_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c5_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c5_m10__processgd), 
            jr.Method("processList_1", ["BasicArrayList"], False, c5_m11__processlist), 
            jr.Method("jinit_0", [], False, c5_jinit6)],
        c5_jfields,
        c5_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode

fn c6_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.JNull
}

fn c6_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c6_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(</xsl:text><xsl:value-of select="$node17596"/><xsl:text>)])
            c6_jfields(this)
    this
}

fn c6_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull)],
        [],
        [
            jr.Method("jinit_0", [], False, c6_jinit6)],
        c6_jfields,
        c6_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode

fn c7_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>", jr.JStr("Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true"))
    jr.JNull
}

fn c7_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c7_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)])
            c7_jfields(this)
    this
}

fn c7_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>", jr.JNull)],
        [],
        [
            jr.Method("jinit_0", [], False, c7_jinit6)],
        c7_jfields,
        c7_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD17658GDNode

fn c8_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.JNull
}

fn c8_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c8_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17658)])
            c8_jfields(this)
    this
}

fn c8_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD17658GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD17658GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull)],
        [],
        [
            jr.Method("jinit_0", [], False, c8_jinit6)],
        c8_jfields,
        c8_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD17688GDNode

fn c9_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_17688", jr.JStr("Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true"))
    jr.JNull
}

fn c9_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c9_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17688)])
            c9_jfields(this)
    this
}

fn c9_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD17688GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD17688GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_17688", jr.JNull)],
        [],
        [
            jr.Method("jinit_0", [], False, c9_jinit6)],
        c9_jfields,
        c9_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD17859GDNode

fn c10_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_17859", jr.JStr("Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="))
    jr.JNull
}

fn c10_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c10_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c10_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c10_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c10_m11__processlist(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_layer_list] = jargs
            let l__background_g_d_game_layer = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                jr.set(l__background_g_d_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(8), jr.get(l__background_g_d_game_layer))
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17864")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17885")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                case jr.truth(jr.gt(l_initial_size, jr.call(l_gd_game_layer_list, "size_0", []))) {
                    True -&gt; {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True)
                    Nil
                }
                    False -&gt; Nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
    jr.JNull
}

fn c10_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17859)])
            c10_jfields(this)
    this
}

fn c10_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD17859GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD17859GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_17859", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c10_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c10_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c10_m10__processgd), 
            jr.Method("processList_1", ["BasicArrayList"], False, c10_m11__processlist), 
            jr.Method("jinit_0", [], False, c10_jinit6)],
        c10_jfields,
        c10_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD17956GDNode

fn c11_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_17956", jr.JStr("Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c11_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c11_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17961")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17979")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c11_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17961")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17979")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c11_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17961")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17979")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c11_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17961")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17979")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c11_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17961")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17979")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c11_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17956)])
            c11_jfields(this)
    this
}

fn c11_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD17956GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD17956GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_17956", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c11_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c11_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c11_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c11_m11__processgd), 
            jr.Method("processReleased_0", [], False, c11_m12__processreleased), 
            jr.Method("jinit_0", [], False, c11_jinit6)],
        c11_jfields,
        c11_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD17979GDNode

fn c12_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdStrings", jr.call_static("GDStrings", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_17979", jr.JStr("Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable="))
    jr.JNull
}

fn c12_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c12_m10__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.set_field(this, "iterationTotal", jr.as_j(jr.JLong(0)))
            jr.while_simple(fn() { jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17981")), "process_0", []) }, fn() {
                jr.incr(fn() { jr.get_field(this, "iterationTotal") }, fn(jv) { jr.set_field(this, "iterationTotal", jv) }, 1, True)
                case jr.truth(jr.eq(jr.rem(jr.get_field(this, "iterationTotal"), jr.JLong(10000)), jr.JLong(0))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.outer(this, 1), "logUtil"), "putF_3", [jr.concat(jr.concat(jr.get_field(this, "EVENT_AS_STRING_17979"), jr.get_field(jr.get_field(this, "gdStrings"), "LONG_RUNNING_WHILE_LOOP")), jr.get_field(this, "iterationTotal")), this, jr.get_field(jr.get_field(jr.outer(this, 1), "commonStrings"), "PROCESS")])
                    Nil
                }
                    False -&gt; Nil
                }
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18027")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18045")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18067")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18085")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18107")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")), "processEnd_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18045")), "processEnd_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18085")), "processEnd_0", [])
                Nil
            })
    jr.JBool(True)
}

fn c12_m11__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.set_field(this, "iterationTotal", jr.as_j(jr.JLong(0)))
            jr.while_simple(fn() { jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17981")), "processIndex_1", [l_index3]) }, fn() {
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>                jr.incr(fn() { jr.get_field(this, "iterationTotal") }, fn(jv) { jr.set_field(this, "iterationTotal", jv) }, 1, True)
                case jr.truth(jr.eq(jr.rem(jr.get_field(this, "iterationTotal"), jr.JLong(10000)), jr.JLong(0))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.outer(this, 1), "logUtil"), "putF_3", [jr.concat(jr.concat(jr.get_field(this, "EVENT_AS_STRING_17979"), jr.get_field(jr.get_field(this, "gdStrings"), "LONG_RUNNING_WHILE_LOOP")), jr.get_field(this, "iterationTotal")), this, jr.get_field(jr.get_field(jr.outer(this, 1), "commonStrings"), "PROCESS")])
                    Nil
                }
                    False -&gt; Nil
                }
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18027")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18045")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18067")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18085")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18107")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")), "processEnd_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18045")), "processEnd_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18085")), "processEnd_0", [])
                Nil
            })
    jr.JBool(True)
}

fn c12_m12__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            jr.set_field(this, "iterationTotal", jr.as_j(jr.JLong(0)))
            jr.while_simple(fn() { jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17981")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input]) }, fn() {
                jr.incr(fn() { jr.get_field(this, "iterationTotal") }, fn(jv) { jr.set_field(this, "iterationTotal", jv) }, 1, True)
                case jr.truth(jr.eq(jr.rem(jr.get_field(this, "iterationTotal"), jr.JLong(10000)), jr.JLong(0))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.outer(this, 1), "logUtil"), "putF_3", [jr.concat(jr.concat(jr.get_field(this, "EVENT_AS_STRING_17979"), jr.get_field(jr.get_field(this, "gdStrings"), "LONG_RUNNING_WHILE_LOOP")), jr.get_field(this, "iterationTotal")), this, jr.get_field(jr.get_field(jr.outer(this, 1), "commonStrings"), "PROCESS")])
                    Nil
                }
                    False -&gt; Nil
                }
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18027")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18045")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18067")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18085")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18107")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")), "processEnd_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18045")), "processEnd_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18085")), "processEnd_0", [])
                Nil
            })
    jr.JBool(True)
}

fn c12_m13__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.set_field(this, "iterationTotal", jr.as_j(jr.JLong(0)))
            jr.while_simple(fn() { jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17981")), "processGD_1", [l_game_layer_array]) }, fn() {
                jr.incr(fn() { jr.get_field(this, "iterationTotal") }, fn(jv) { jr.set_field(this, "iterationTotal", jv) }, 1, True)
                case jr.truth(jr.eq(jr.rem(jr.get_field(this, "iterationTotal"), jr.JLong(10000)), jr.JLong(0))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.outer(this, 1), "logUtil"), "putF_3", [jr.concat(jr.concat(jr.get_field(this, "EVENT_AS_STRING_17979"), jr.get_field(jr.get_field(this, "gdStrings"), "LONG_RUNNING_WHILE_LOOP")), jr.get_field(this, "iterationTotal")), this, jr.get_field(jr.get_field(jr.outer(this, 1), "commonStrings"), "PROCESS")])
                    Nil
                }
                    False -&gt; Nil
                }
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18027")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18045")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18067")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18085")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18107")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")), "processEnd_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18045")), "processEnd_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18085")), "processEnd_0", [])
                Nil
            })
    jr.JBool(True)
}

fn c12_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(17979)])
            c12_jfields(this)
    this
}

fn c12_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD17979GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD17979GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("gdStrings", jr.JNull), #("EVENT_AS_STRING_17979", jr.JNull), #("iterationTotal", jr.JLong(0))],
        [],
        [
            jr.Method("process_0", [], False, c12_m10__process), 
            jr.Method("processIndex_1", ["int"], False, c12_m11__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c12_m12__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c12_m13__processgd), 
            jr.Method("jinit_0", [], False, c12_jinit6)],
        c12_jfields,
        c12_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD18127GDNode

fn c13_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18127", jr.JStr("Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c13_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c13_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18132")), "process_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18150")), "process_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18168")), "process_0", [])
    jr.JBool(True)
}

fn c13_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18132")), "processIndex_1", [l_index3])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18150")), "processIndex_1", [l_index3])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18168")), "processIndex_1", [l_index3])
    jr.JBool(True)
}

fn c13_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18132")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18150")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18168")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
    jr.JBool(True)
}

fn c13_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18132")), "processGD_1", [l_game_layer_array])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18150")), "processGD_1", [l_game_layer_array])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18168")), "processGD_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c13_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18132")), "processReleased_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18150")), "processReleased_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18168")), "processReleased_0", [])
    jr.JBool(False)
}

fn c13_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18127)])
            c13_jfields(this)
    this
}

fn c13_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD18127GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD18127GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_18127", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c13_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c13_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c13_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c13_m11__processgd), 
            jr.Method("processReleased_0", [], False, c13_m12__processreleased), 
            jr.Method("jinit_0", [], False, c13_jinit6)],
        c13_jfields,
        c13_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD18188GDNode

fn c14_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18188", jr.JStr("Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="))
    jr.JNull
}

fn c14_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c14_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c14_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c14_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.JBool(True)
}

fn c14_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c14_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
    jr.JBool(True)
}

fn c14_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18188)])
            c14_jfields(this)
    this
}

fn c14_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD18188GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD18188GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_18188", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c14_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c14_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c14_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c14_m11__processgd), 
            jr.Method("processReleased_0", [], False, c14_m12__processreleased), 
            jr.Method("jinit_0", [], False, c14_jinit6)],
        c14_jfields,
        c14_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD18375GDNode

fn c15_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18375", jr.JStr("Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c15_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c15_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18380")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18397")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18551")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18711")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18890")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18965")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19166")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c15_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18380")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18397")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18551")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18711")), "processIndex_1", [l_index3])
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18890")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18965")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19166")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c15_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18380")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18397")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18551")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18711")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18890")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18965")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19166")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c15_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18380")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18397")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18551")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18711")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18890")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18965")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19166")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c15_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18380")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18397")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18551")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18711")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18890")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18965")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19166")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c15_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18375)])
            c15_jfields(this)
    this
}

fn c15_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD18375GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD18375GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_18375", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c15_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c15_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c15_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c15_m11__processgd), 
            jr.Method("processReleased_0", [], False, c15_m12__processreleased), 
            jr.Method("jinit_0", [], False, c15_jinit6)],
        c15_jfields,
        c15_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD18397GDNode

fn c16_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18397", jr.JStr("Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="))
    jr.JNull
}

fn c16_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c16_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader1GDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c16_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c16_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "Invader1GDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c16_m11__processlist(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_layer_list] = jargs
            let l__invader1_g_d_game_layer = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                jr.set(l__invader1_g_d_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(4), jr.get(l__invader1_g_d_game_layer))
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18402")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18420")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18438")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18456")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                case jr.truth(jr.gt(l_initial_size, jr.call(l_gd_game_layer_list, "size_0", []))) {
                    True -&gt; {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True)
                    Nil
                }
                    False -&gt; Nil
                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>                Nil
            })
    jr.JNull
}

fn c16_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18397)])
            c16_jfields(this)
    this
}

fn c16_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD18397GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD18397GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_18397", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c16_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c16_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c16_m10__processgd), 
            jr.Method("processList_1", ["BasicArrayList"], False, c16_m11__processlist), 
            jr.Method("jinit_0", [], False, c16_jinit6)],
        c16_jfields,
        c16_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD18456GDNode

fn c17_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18456", jr.JStr("Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c17_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c17_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18461")), "process_0", [])
    jr.JBool(True)
}

fn c17_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18461")), "processIndex_1", [l_index3])
    jr.JBool(True)
}

fn c17_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18461")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
    jr.JBool(True)
}

fn c17_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18461")), "processGD_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c17_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18461")), "processReleased_0", [])
    jr.JBool(False)
}

fn c17_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18456)])
            c17_jfields(this)
    this
}

fn c17_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD18456GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD18456GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_18456", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c17_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c17_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c17_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c17_m11__processgd), 
            jr.Method("processReleased_0", [], False, c17_m12__processreleased), 
            jr.Method("jinit_0", [], False, c17_jinit6)],
        c17_jfields,
        c17_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD18935GDNode

fn c18_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.JNull
}

fn c18_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c18_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18935)])
            c18_jfields(this)
    this
}

fn c18_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD18935GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD18935GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull)],
        [],
        [
            jr.Method("jinit_0", [], False, c18_jinit6)],
        c18_jfields,
        c18_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD18965GDNode

fn c19_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18965", jr.JStr("Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="))
    jr.JNull
}

fn c19_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c19_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_size3 = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "size_0", []))
            {
                let l_index3 = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index3), l_size3) }, fn() { jr.incr(fn() { jr.get(l_index3) }, fn(jv) { jr.set(l_index3, jv) }, 1, True) Nil }, fn() {
                let l_gd_game_layer_list = jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "get_1", [jr.get(l_index3)])
                jr.call(this, "processList_1", [l_gd_game_layer_list])
                Nil
            })
                Nil
            }
    jr.JBool(True)
}

fn c19_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c19_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            let l_size3 = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "size_0", []))
            {
                let l_index3 = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index3), l_size3) }, fn() { jr.incr(fn() { jr.get(l_index3) }, fn(jv) { jr.set(l_index3, jv) }, 1, True) Nil }, fn() {
                let l_gd_game_layer_list = jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "get_1", [jr.get(l_index3)])
                jr.call(this, "processList_1", [l_gd_game_layer_list])
                Nil
            })
                Nil
            }
    jr.JBool(True)
}

fn c19_m11__processlist(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_layer_list] = jargs
            let l__enemy_g_d_game_layer = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                jr.set(l__enemy_g_d_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), jr.get(l__enemy_g_d_game_layer))
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18970")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19072")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                case jr.truth(jr.gt(l_initial_size, jr.call(l_gd_game_layer_list, "size_0", []))) {
                    True -&gt; {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True)
                    Nil
                }
                    False -&gt; Nil
                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
    jr.JNull
}

fn c19_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(18965)])
            c19_jfields(this)
    this
}

fn c19_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD18965GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD18965GDNode",
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_18965", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c19_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c19_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c19_m10__processgd), 
            jr.Method("processList_1", ["BasicArrayList"], False, c19_m11__processlist), 
            jr.Method("jinit_0", [], False, c19_jinit6)],
        c19_jfields,
        c19_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19029GDNode

fn c20_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19029", jr.JStr("Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c20_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c20_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19034")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19052")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c20_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19034")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19052")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c20_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19034")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19052")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c20_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19034")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19052")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c20_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19034")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19052")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c20_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19029)])
            c20_jfields(this)
    this
}

fn c20_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19029GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19029GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19029", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c20_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c20_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c20_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c20_m11__processgd), 
            jr.Method("processReleased_0", [], False, c20_m12__processreleased), 
            jr.Method("jinit_0", [], False, c20_jinit6)],
        c20_jfields,
        c20_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19136GDNode

fn c21_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.JNull
}

fn c21_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c21_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19136)])
            c21_jfields(this)
    this
}

fn c21_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19136GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19136GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull)],
        [],
        [
            jr.Method("jinit_0", [], False, c21_jinit6)],
        c21_jfields,
        c21_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19166GDNode

fn c22_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19166", jr.JStr("Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c22_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c22_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19171")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19190")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c22_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19171")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19190")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c22_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19171")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19190")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c22_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19171")), "processGD_1", [l_game_layer_array])) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19190")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c22_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19171")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19190")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c22_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19166)])
            c22_jfields(this)
    this
}

fn c22_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19166GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19166GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19166", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c22_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c22_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c22_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c22_m11__processgd), 
            jr.Method("processReleased_0", [], False, c22_m12__processreleased), 
            jr.Method("jinit_0", [], False, c22_jinit6)],
        c22_jfields,
        c22_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19206GDNode

fn c23_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.JNull
}

fn c23_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c23_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19206)])
            c23_jfields(this)
    this
}

fn c23_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19206GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19206GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull)],
        [],
        [
            jr.Method("jinit_0", [], False, c23_jinit6)],
        c23_jfields,
        c23_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19236GDNode

fn c24_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19236", jr.JStr("Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c24_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c24_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19241")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19259")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19277")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c24_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19241")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19259")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19277")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c24_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19241")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19259")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19277")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c24_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19241")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19259")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19277")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c24_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19241")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19259")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19277")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c24_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19236)])
            c24_jfields(this)
    this
}

fn c24_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19236GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19236GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19236", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c24_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c24_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c24_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c24_m11__processgd), 
            jr.Method("processReleased_0", [], False, c24_m12__processreleased), 
            jr.Method("jinit_0", [], False, c24_jinit6)],
        c24_jfields,
        c24_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19296GDNode

fn c25_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19296", jr.JStr("Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c25_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c25_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19301")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19319")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19337")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c25_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19301")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19319")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19337")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c25_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19301")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19319")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19337")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c25_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19301")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19319")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19337")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c25_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19301")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19319")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19337")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c25_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19296)])
            c25_jfields(this)
    this
}

fn c25_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19296GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19296GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19296", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c25_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c25_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c25_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c25_m11__processgd), 
            jr.Method("processReleased_0", [], False, c25_m12__processreleased), 
            jr.Method("jinit_0", [], False, c25_jinit6)],
        c25_jfields,
        c25_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19356GDNode

fn c26_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19356", jr.JStr("Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c26_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c26_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19361")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19379")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19397")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c26_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19361")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19379")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19397")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c26_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19361")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19379")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19397")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c26_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19361")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19379")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19397")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c26_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19361")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19379")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19397")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c26_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19356)])
            c26_jfields(this)
    this
}

fn c26_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19356GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19356GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19356", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c26_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c26_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c26_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c26_m11__processgd), 
            jr.Method("processReleased_0", [], False, c26_m12__processreleased), 
            jr.Method("jinit_0", [], False, c26_jinit6)],
        c26_jfields,
        c26_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19416GDNode

fn c27_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19416", jr.JStr("Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c27_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c27_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19421")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19439")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19457")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c27_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19421")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19439")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19457")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c27_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19421")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19439")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19457")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c27_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19421")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19439")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19457")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c27_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19421")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19439")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19457")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c27_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19416)])
            c27_jfields(this)
    this
}

fn c27_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19416GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19416GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19416", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c27_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c27_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c27_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c27_m11__processgd), 
            jr.Method("processReleased_0", [], False, c27_m12__processreleased), 
            jr.Method("jinit_0", [], False, c27_jinit6)],
        c27_jfields,
        c27_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19476GDNode

fn c28_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19476", jr.JStr("Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c28_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c28_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19481")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19499")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19517")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c28_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19481")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19499")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19517")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c28_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19481")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19499")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19517")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c28_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19481")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19499")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19517")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c28_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19481")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19499")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19517")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c28_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19476)])
            c28_jfields(this)
    this
}

fn c28_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19476GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19476GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19476", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c28_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c28_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c28_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c28_m11__processgd), 
            jr.Method("processReleased_0", [], False, c28_m12__processreleased), 
            jr.Method("jinit_0", [], False, c28_jinit6)],
        c28_jfields,
        c28_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode

fn c29_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>", jr.JStr("Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="))
    jr.JNull
}

fn c29_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c29_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c29_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c29_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.JBool(True)
}

fn c29_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c29_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
    jr.JBool(True)
}

fn c29_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(</xsl:text><xsl:value-of select="$node19536"/><xsl:text>)])
            c29_jfields(this)
    this
}

fn c29_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c29_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c29_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c29_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c29_m11__processgd), 
            jr.Method("processReleased_0", [], False, c29_m12__processreleased), 
            jr.Method("jinit_0", [], False, c29_jinit6)],
        c29_jfields,
        c29_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19559GDNode

fn c30_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19559", jr.JStr("Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c30_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c30_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c30_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c30_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19564")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19578")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19592")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19606")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19620")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19634")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19652")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19719")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19786")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c30_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19564")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19578")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19592")), "processGD_1", [l_game_layer_array])
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19606")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19620")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19634")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19652")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19719")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19786")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c30_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19564")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19578")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19592")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19606")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19620")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19634")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19652")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19719")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19786")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c30_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19559)])
            c30_jfields(this)
    this
}

fn c30_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19559GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19559GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19559", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c30_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c30_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c30_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c30_m11__processgd), 
            jr.Method("processReleased_0", [], False, c30_m12__processreleased), 
            jr.Method("jinit_0", [], False, c30_jinit6)],
        c30_jfields,
        c30_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19676GDNode

fn c31_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19676", jr.JStr("Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c31_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c31_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19681")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19699")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c31_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19681")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19699")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c31_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19681")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19699")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c31_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19681")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19699")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c31_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19681")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19699")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c31_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19676)])
            c31_jfields(this)
    this
}

fn c31_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19676GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19676GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19676", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c31_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c31_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c31_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c31_m11__processgd), 
            jr.Method("processReleased_0", [], False, c31_m12__processreleased), 
            jr.Method("jinit_0", [], False, c31_jinit6)],
        c31_jfields,
        c31_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19719GDNode

fn c32_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19719", jr.JStr("Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c32_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c32_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>}

fn c32_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c32_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19724")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19743")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c32_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19724")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19743")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c32_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19724")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19743")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c32_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19719)])
            c32_jfields(this)
    this
}

fn c32_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19719GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19719GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19719", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c32_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c32_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c32_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c32_m11__processgd), 
            jr.Method("processReleased_0", [], False, c32_m12__processreleased), 
            jr.Method("jinit_0", [], False, c32_jinit6)],
        c32_jfields,
        c32_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19786GDNode

fn c33_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19786", jr.JStr("Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c33_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c33_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c33_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c33_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19791")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19810")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c33_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19791")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19810")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c33_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19791")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19810")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c33_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19786)])
            c33_jfields(this)
    this
}

fn c33_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19786GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19786GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19786", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c33_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c33_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c33_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c33_m11__processgd), 
            jr.Method("processReleased_0", [], False, c33_m12__processreleased), 
            jr.Method("jinit_0", [], False, c33_jinit6)],
        c33_jfields,
        c33_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19906GDNode

fn c34_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19906", jr.JStr("Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c34_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c34_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c34_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c34_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19911")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19925")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c34_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19911")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19925")), "processGD_1", [l_game_layer_array])
                Nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c34_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19911")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19925")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c34_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19906)])
            c34_jfields(this)
    this
}

fn c34_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19906GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19906GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19906", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c34_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c34_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c34_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c34_m11__processgd), 
            jr.Method("processReleased_0", [], False, c34_m12__processreleased), 
            jr.Method("jinit_0", [], False, c34_jinit6)],
        c34_jfields,
        c34_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19925GDNode

fn c35_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19925", jr.JStr("Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c35_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c35_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19930")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19948")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c35_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19930")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19948")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c35_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19930")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19948")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c35_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19930")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19948")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c35_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19930")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19948")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c35_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19925)])
            c35_jfields(this)
    this
}

fn c35_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19925GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19925GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19925", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c35_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c35_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c35_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c35_m11__processgd), 
            jr.Method("processReleased_0", [], False, c35_m12__processreleased), 
            jr.Method("jinit_0", [], False, c35_jinit6)],
        c35_jfields,
        c35_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19968GDNode

fn c36_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19968", jr.JStr("Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c36_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c36_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c36_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c36_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19973")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19987")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c36_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19973")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19987")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c36_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19973")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19987")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c36_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19968)])
            c36_jfields(this)
    this
}

fn c36_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19968GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19968GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19968", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c36_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c36_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c36_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c36_m11__processgd), 
            jr.Method("processReleased_0", [], False, c36_m12__processreleased), 
            jr.Method("jinit_0", [], False, c36_jinit6)],
        c36_jfields,
        c36_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD19987GDNode

fn c37_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_19987", jr.JStr("Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c37_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c37_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19992")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20010")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c37_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19992")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20010")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c37_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19992")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20010")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c37_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19992")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20010")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c37_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19992")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20010")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c37_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(19987)])
            c37_jfields(this)
    this
}

fn c37_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD19987GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD19987GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_19987", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c37_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c37_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c37_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c37_m11__processgd), 
            jr.Method("processReleased_0", [], False, c37_m12__processreleased), 
            jr.Method("jinit_0", [], False, c37_jinit6)],
        c37_jfields,
        c37_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD20049GDNode

fn c38_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20049", jr.JStr("Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c38_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c38_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20054")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20072")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20094")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20072")), "processEnd_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c38_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20054")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20072")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20094")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20072")), "processEnd_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c38_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20054")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20072")), "processCreate_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20094")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20072")), "processEnd_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c38_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20054")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20072")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20094")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20072")), "processEnd_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c38_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20054")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20094")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20072")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c38_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20049)])
            c38_jfields(this)
    this
}

fn c38_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD20049GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20049GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20049", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c38_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c38_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c38_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c38_m11__processgd), 
            jr.Method("processReleased_0", [], False, c38_m12__processreleased), 
            jr.Method("jinit_0", [], False, c38_jinit6)],
        c38_jfields,
        c38_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD20258GDNode

fn c39_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20258", jr.JStr("Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c39_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c39_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20263")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20282")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20296")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20328")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c39_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20263")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20282")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20296")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20328")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c39_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20263")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20282")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20296")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20328")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c39_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20263")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20282")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20296")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20328")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c39_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20263")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20282")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20296")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20328")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c39_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20258)])
            c39_jfields(this)
    this
}

fn c39_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD20258GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20258GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20258", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c39_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c39_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c39_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c39_m11__processgd), 
            jr.Method("processReleased_0", [], False, c39_m12__processreleased), 
            jr.Method("jinit_0", [], False, c39_jinit6)],
        c39_jfields,
        c39_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD20455GDNode

fn c40_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20455", jr.JStr("Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c40_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c40_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20460")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20478")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c40_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20460")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20478")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c40_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20460")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20478")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c40_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20460")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20478")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c40_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20460")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20478")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c40_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20455)])
            c40_jfields(this)
    this
}

fn c40_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD20455GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20455GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20455", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c40_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c40_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c40_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c40_m11__processgd), 
            jr.Method("processReleased_0", [], False, c40_m12__processreleased), 
            jr.Method("jinit_0", [], False, c40_jinit6)],
        c40_jfields,
        c40_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD20497GDNode

fn c41_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20497", jr.JStr("Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="))
    jr.JNull
}

fn c41_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c41_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c41_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c41_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.JBool(True)
}

fn c41_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c41_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
    jr.JBool(True)
}

fn c41_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20497)])
            c41_jfields(this)
    this
}

fn c41_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD20497GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20497GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20497", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c41_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c41_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c41_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c41_m11__processgd), 
            jr.Method("processReleased_0", [], False, c41_m12__processreleased), 
            jr.Method("jinit_0", [], False, c41_jinit6)],
        c41_jfields,
        c41_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD20699GDNode

fn c42_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20699", jr.JStr("Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="))
    jr.JNull
}

fn c42_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c42_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c42_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c42_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.JBool(True)
}

fn c42_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c42_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
    jr.JBool(True)
}

fn c42_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20699)])
            c42_jfields(this)
    this
}

fn c42_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD20699GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20699GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20699", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c42_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c42_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c42_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c42_m11__processgd), 
            jr.Method("processReleased_0", [], False, c42_m12__processreleased), 
            jr.Method("jinit_0", [], False, c42_jinit6)],
        c42_jfields,
        c42_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD20805GDNode

fn c43_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20805", jr.JStr("Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="))
    jr.JNull
}

fn c43_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c43_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "UFOGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c43_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c43_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "UFOGDGameLayerList")
            jr.call(this, "processList_1", [l_gd_game_layer_list])
    jr.JBool(True)
}

fn c43_m11__processlist(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_layer_list] = jargs
            let l__u_f_o_g_d_game_layer = jr.cell(jr.JNull)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                jr.set(l__u_f_o_g_d_game_layer, jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)]))
                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(15), jr.get(l__u_f_o_g_d_game_layer))
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20810")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20828")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                case jr.truth(jr.gt(l_initial_size, jr.call(l_gd_game_layer_list, "size_0", []))) {
                    True -&gt; {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True)
                    Nil
                }
                    False -&gt; Nil
                }
                jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                Nil
            })
    jr.JNull
}

fn c43_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20805)])
            c43_jfields(this)
    this
}

fn c43_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD20805GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20805GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20805", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c43_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c43_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c43_m10__processgd), 
            jr.Method("processList_1", ["BasicArrayList"], False, c43_m11__processlist), 
            jr.Method("jinit_0", [], False, c43_jinit6)],
        c43_jfields,
        c43_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD20828GDNode

fn c44_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20828", jr.JStr("Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c44_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c44_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20833")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20847")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c44_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20833")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20847")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c44_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20833")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20847")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c44_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20833")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20847")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c44_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20833")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20847")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c44_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20828)])
            c44_jfields(this)
    this
}

fn c44_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD20828GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20828GDNode",
</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text>        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20828", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c44_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c44_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c44_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c44_m11__processgd), 
            jr.Method("processReleased_0", [], False, c44_m12__processreleased), 
            jr.Method("jinit_0", [], False, c44_jinit6)],
        c44_jfields,
        c44_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD20877GDNode

fn c45_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20877", jr.JStr("Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c45_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c45_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20882")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20901")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20915")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20929")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20947")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20965")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c45_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20882")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20901")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20915")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20929")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20947")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20965")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c45_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20882")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20901")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20915")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20929")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20947")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20965")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c45_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20882")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20901")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20915")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20929")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20947")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20965")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c45_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20882")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20901")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20915")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20929")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20947")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20965")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c45_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(20877)])
            c45_jfields(this)
    this
}

fn c45_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD20877GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD20877GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_20877", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c45_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c45_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c45_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c45_m11__processgd), 
            jr.Method("processReleased_0", [], False, c45_m12__processreleased), 
            jr.Method("jinit_0", [], False, c45_jinit6)],
        c45_jfields,
        c45_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD21095GDNode

fn c46_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
</xsl:text>
</xsl:template>

<xsl:template name="fragment43">
<xsl:text>    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_21095", jr.JStr("Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c46_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c46_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21100")), "process_0", [])
    jr.JBool(True)
}

fn c46_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21100")), "processIndex_1", [l_index3])
    jr.JBool(True)
}

fn c46_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21100")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
    jr.JBool(True)
}

fn c46_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21100")), "processGD_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c46_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21100")), "processReleased_0", [])
    jr.JBool(False)
}

fn c46_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(21095)])
            c46_jfields(this)
    this
}

fn c46_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD21095GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD21095GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_21095", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c46_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c46_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c46_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c46_m11__processgd), 
            jr.Method("processReleased_0", [], False, c46_m12__processreleased), 
            jr.Method("jinit_0", [], False, c46_jinit6)],
        c46_jfields,
        c46_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode

fn c47_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>", jr.JStr("Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="))
    jr.JNull
}

fn c47_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c47_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c47_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c47_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.JBool(True)
}

fn c47_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c47_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
    jr.JBool(True)
}

fn c47_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(</xsl:text><xsl:value-of select="$node21119"/><xsl:text>)])
            c47_jfields(this)
    this
}

fn c47_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c47_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c47_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c47_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c47_m11__processgd), 
            jr.Method("processReleased_0", [], False, c47_m12__processreleased), 
            jr.Method("jinit_0", [], False, c47_jinit6)],
        c47_jfields,
        c47_jclinit,
    )
}

// class GD0BuiltIn1GDNodes$GD21267GDNode

fn c48_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_21267", jr.JStr("Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c48_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c48_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21272")), "process_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21290")), "process_0", [])
    jr.JBool(True)
}

fn c48_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21272")), "processIndex_1", [l_index3])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21290")), "processIndex_1", [l_index3])
    jr.JBool(True)
}

fn c48_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21272")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21290")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
    jr.JBool(True)
}

fn c48_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21272")), "processGD_1", [l_game_layer_array])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21290")), "processGD_1", [l_game_layer_array])
    jr.JBool(True)
}

fn c48_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processReleasedStats_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21272")), "processReleased_0", [])
            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21290")), "processReleased_0", [])
    jr.JBool(False)
}

fn c48_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(21267)])
            c48_jfields(this)
    this
}

fn c48_class() -&gt; jr.Class {
    jr.Class(
        "GD0BuiltIn1GDNodes$GD21267GDNode",
        "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes$GD21267GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_21267", jr.JNull)],
</xsl:text>
</xsl:template>

<xsl:template name="fragment44">
<xsl:text>        [],
        [
            jr.Method("process_0", [], False, c48_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c48_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c48_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c48_m11__processgd), 
            jr.Method("processReleased_0", [], False, c48_m12__processreleased), 
            jr.Method("jinit_0", [], False, c48_jinit6)],
        c48_jfields,
        c48_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment45">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class(), c3_class()]
}

// class GD1BuiltIn0GDNodes

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD1GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD1SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "NODE_22250", jr.new_with("GD1BuiltIn0GDNodes$GD22250GDNode", this, [], []))
    jr.set_field(this, "NODE_22424", jr.new_with("GD1BuiltIn0GDNodes$GD22424GDNode", this, [], []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1BuiltIn0GDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1BuiltIn0GDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD1BuiltIn0GDNodes", "instance", jr.new("GD1BuiltIn0GDNodes", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD1BuiltIn0GDNodes", "instance")
}

fn c1_jinit16(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1BuiltIn0GDNodes",
        "org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("gdObjectsFactory", jr.JNull), #("globals", jr.JNull), #("imageResources", jr.JNull), #("NODE_22250", jr.JNull), #("NODE_22424", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit16)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD1BuiltIn0GDNodes$GD22250GDNode

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_22250", jr.JStr("Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22255")), "process_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22266")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22284")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22302")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22320")), "process_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22338")), "process_0", [])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c2_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22255")), "processIndex_1", [l_index3])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22266")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22284")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22302")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22320")), "processIndex_1", [l_index3])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22338")), "processIndex_1", [l_index3])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c2_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22255")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22266")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22284")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22302")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22320")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22338")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c2_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22255")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22266")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22284")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22302")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22320")), "processGD_1", [l_game_layer_array])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22338")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c2_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22255")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22266")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22284")), "processReleased_0", [])
</xsl:text>
</xsl:template>

<xsl:template name="fragment46">
<xsl:text>                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22302")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22320")), "processReleased_0", [])
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22338")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c2_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(22250)])
            c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GD1BuiltIn0GDNodes$GD22250GDNode",
        "org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes$GD22250GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_22250", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c2_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c2_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c2_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c2_m11__processgd), 
            jr.Method("processReleased_0", [], False, c2_m12__processreleased), 
            jr.Method("jinit_0", [], False, c2_jinit6)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD1BuiltIn0GDNodes$GD22424GDNode

fn c3_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_22424", jr.JStr("Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c3_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c3_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c3_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22429")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22440")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c3_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22429")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22440")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c3_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22429")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22440")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c3_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(22424)])
            c3_jfields(this)
    this
}

fn c3_class() -&gt; jr.Class {
    jr.Class(
        "GD1BuiltIn0GDNodes$GD22424GDNode",
        "org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes$GD22424GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_22424", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c3_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c3_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c3_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c3_m11__processgd), 
            jr.Method("processReleased_0", [], False, c3_m12__processreleased), 
            jr.Method("jinit_0", [], False, c3_jinit6)],
        c3_jfields,
        c3_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment47">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class(), c3_class()]
}

// class GD1BuiltIn1GDNodes

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD1GDObjectsFactory", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "imageResources", jr.call_static("GD1SpecialAnimationImageResources", "getInstance_0", []))
    jr.set_field(this, "NODE_22357", jr.new_with("GD1BuiltIn1GDNodes$GD22357GDNode", this, [], []))
    jr.set_field(this, "NODE_22387", jr.new_with("GD1BuiltIn1GDNodes$GD22387GDNode", this, [], []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1BuiltIn1GDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1BuiltIn1GDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD1BuiltIn1GDNodes", "instance", jr.new("GD1BuiltIn1GDNodes", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD1BuiltIn1GDNodes", "instance")
}

fn c1_jinit16(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1BuiltIn1GDNodes",
        "org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("gdObjectsFactory", jr.JNull), #("globals", jr.JNull), #("imageResources", jr.JNull), #("NODE_22357", jr.JNull), #("NODE_22387", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit16)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD1BuiltIn1GDNodes$GD22357GDNode

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(22357)])
            c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GD1BuiltIn1GDNodes$GD22357GDNode",
        "org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes$GD22357GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull)],
        [],
        [
            jr.Method("jinit_0", [], False, c2_jinit6)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD1BuiltIn1GDNodes$GD22387GDNode

fn c3_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_22387", jr.JStr("Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c3_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c3_m9__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
            jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c3_m10__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
            jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22392")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22406")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c3_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
            jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
            case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22392")), "processGD_1", [l_game_layer_array])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22406")), "processGD_1", [l_game_layer_array])
                Nil
            }
                False -&gt; Nil
            }
    jr.JBool(True)
}

fn c3_m12__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                jr.call_super("GDNode", this, "processReleasedStats_0", [])
                case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22392")), "processReleased_0", [])) {
                True -&gt; {
                jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22406")), "processReleased_0", [])
                jr.ret(jr.JBool(True))
                Nil
            }
                False -&gt; Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c3_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.super_init("GDNode", this, [jr.JInt(22387)])
            c3_jfields(this)
    this
}

fn c3_class() -&gt; jr.Class {
    jr.Class(
        "GD1BuiltIn1GDNodes$GD22387GDNode",
        "org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes$GD22387GDNode",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("nullUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("EVENT_AS_STRING_22387", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c3_m8__process), 
            jr.Method("processIndex_1", ["int"], False, c3_m9__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c3_m10__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c3_m11__processgd), 
            jr.Method("processReleased_0", [], False, c3_m12__processreleased), 
            jr.Method("jinit_0", [], False, c3_jinit6)],
        c3_jfields,
        c3_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
