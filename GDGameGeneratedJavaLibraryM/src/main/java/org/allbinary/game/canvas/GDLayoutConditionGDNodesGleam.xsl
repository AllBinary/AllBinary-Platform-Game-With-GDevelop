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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class(), c6_class(), c7_class(), c8_class(), c9_class(), c10_class(), c11_class(), c12_class(), c13_class(), c14_class(), c15_class(), c16_class(), c17_class(), c18_class(), c19_class(), c20_class(), c21_class(), c22_class(), c23_class(), c24_class(), c25_class(), c26_class(), c27_class(), c28_class(), c29_class(), c30_class(), c31_class(), c32_class(), c33_class(), c34_class(), c35_class(), c36_class(), c37_class(), c38_class(), c39_class(), c40_class(), c41_class(), c42_class(), c43_class(), c44_class(), c45_class(), c46_class(), c47_class(), c48_class(), c49_class(), c50_class(), c51_class(), c52_class(), c53_class(), c54_class(), c55_class(), c56_class(), c57_class(), c58_class(), c59_class(), c60_class(), c61_class()]
}

// class GD0SpecialAnimationConditionGDNodes

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "EMPTY_STRING", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "touchScreenFactory", jr.call_static("TouchScreenFactory", "getInstance_0", []))
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.set_field(this, "rectangleCollisionUtil", jr.call_static("RectangleCollisionUtil", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "groupLayerManagerListener", jr.call_static("GroupLayerManagerListener", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "gdNodes", jr.call(jr.call_static("GDNodeUtil", "getInstance_0", []), "getOrCreateInstance_1", [jr.JInt(0)]))
    jr.set_field(this, "objectStrings", jr.call_static("GDObjectStrings", "getInstance_0", []))
    jr.set_field(this, "gdNodeStatsFactory", jr.call_static("GDNodeStatsFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickTimeDelayHelper", jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "gdBehaviorUtil", jr.call_static("GDBehaviorUtil", "getInstance_0", []))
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
    jr.set_static("GD0SpecialAnimationConditionGDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0SpecialAnimationConditionGDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0SpecialAnimationConditionGDNodes", "instance", jr.new("GD0SpecialAnimationConditionGDNodes", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0SpecialAnimationConditionGDNodes", "instance")
}

fn c1_jinit26(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            let l__n_o_d_e__</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = jr.new_with("GD0SpecialAnimationConditionGDNodes$1", this, [], [jr.JInt(</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>"), l__n_o_d_e__</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)
            let l__n_o_d_e__17961 = jr.new_with("GD0SpecialAnimationConditionGDNodes$2", this, [], [jr.JInt(17961)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17961")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17961")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17961"), l__n_o_d_e__17961)
            let l__n_o_d_e__17981 = jr.new_with("GD0SpecialAnimationConditionGDNodes$3", this, [], [jr.JInt(17981)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17981")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("17981")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_17981"), l__n_o_d_e__17981)
            let l__n_o_d_e__18246 = jr.new_with("GD0SpecialAnimationConditionGDNodes$4", this, [], [jr.JInt(18246)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18246")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18246")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18246"), l__n_o_d_e__18246)
            let l__n_o_d_e__18306 = jr.new_with("GD0SpecialAnimationConditionGDNodes$5", this, [], [jr.JInt(18306)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18306")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18306")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18306"), l__n_o_d_e__18306)
            let l__n_o_d_e__18380 = jr.new_with("GD0SpecialAnimationConditionGDNodes$6", this, [], [jr.JInt(18380)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18380")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18380")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18380"), l__n_o_d_e__18380)
            let l__n_o_d_e__18461 = jr.new_with("GD0SpecialAnimationConditionGDNodes$7", this, [], [jr.JInt(18461)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18461")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18461")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18461"), l__n_o_d_e__18461)
            let l__n_o_d_e__18463 = jr.new_with("GD0SpecialAnimationConditionGDNodes$8", this, [], [jr.JInt(18463)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18463")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18463")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18463"), l__n_o_d_e__18463)
            let l__n_o_d_e__18481 = jr.new_with("GD0SpecialAnimationConditionGDNodes$9", this, [], [jr.JInt(18481)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18481")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18481")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18481"), l__n_o_d_e__18481)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            let l__n_o_d_e__18615 = jr.new_with("GD0SpecialAnimationConditionGDNodes$10", this, [], [jr.JInt(18615)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18615")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18615")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18615"), l__n_o_d_e__18615)
            let l__n_o_d_e__18617 = jr.new_with("GD0SpecialAnimationConditionGDNodes$11", this, [], [jr.JInt(18617)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18617")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18617")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18617"), l__n_o_d_e__18617)
            let l__n_o_d_e__18635 = jr.new_with("GD0SpecialAnimationConditionGDNodes$12", this, [], [jr.JInt(18635)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18635")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18635")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18635"), l__n_o_d_e__18635)
            let l__n_o_d_e__18775 = jr.new_with("GD0SpecialAnimationConditionGDNodes$13", this, [], [jr.JInt(18775)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18775")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18775")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18775"), l__n_o_d_e__18775)
            let l__n_o_d_e__18777 = jr.new_with("GD0SpecialAnimationConditionGDNodes$14", this, [], [jr.JInt(18777)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18777")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18777")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18777"), l__n_o_d_e__18777)
            let l__n_o_d_e__18795 = jr.new_with("GD0SpecialAnimationConditionGDNodes$15", this, [], [jr.JInt(18795)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18795")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18795")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18795"), l__n_o_d_e__18795)
            let l__n_o_d_e__18975 = jr.new_with("GD0SpecialAnimationConditionGDNodes$16", this, [], [jr.JInt(18975)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18975")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("18975")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18975"), l__n_o_d_e__18975)
            let l__n_o_d_e__19034 = jr.new_with("GD0SpecialAnimationConditionGDNodes$17", this, [], [jr.JInt(19034)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19034")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19034")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19034"), l__n_o_d_e__19034)
            let l__n_o_d_e__19077 = jr.new_with("GD0SpecialAnimationConditionGDNodes$18", this, [], [jr.JInt(19077)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19077")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19077")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19077"), l__n_o_d_e__19077)
            let l__n_o_d_e__19171 = jr.new_with("GD0SpecialAnimationConditionGDNodes$19", this, [], [jr.JInt(19171)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19171")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19171")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19171"), l__n_o_d_e__19171)
            let l__n_o_d_e__19241 = jr.new_with("GD0SpecialAnimationConditionGDNodes$20", this, [], [jr.JInt(19241)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19241")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19241")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19241"), l__n_o_d_e__19241)
            let l__n_o_d_e__19301 = jr.new_with("GD0SpecialAnimationConditionGDNodes$21", this, [], [jr.JInt(19301)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19301")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19301")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19301"), l__n_o_d_e__19301)
            let l__n_o_d_e__19361 = jr.new_with("GD0SpecialAnimationConditionGDNodes$22", this, [], [jr.JInt(19361)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19361")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19361")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19361"), l__n_o_d_e__19361)
            let l__n_o_d_e__19421 = jr.new_with("GD0SpecialAnimationConditionGDNodes$23", this, [], [jr.JInt(19421)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19421")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19421")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19421"), l__n_o_d_e__19421)
            let l__n_o_d_e__19481 = jr.new_with("GD0SpecialAnimationConditionGDNodes$24", this, [], [jr.JInt(19481)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19481")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19481")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19481"), l__n_o_d_e__19481)
            let l__n_o_d_e__19564 = jr.new_with("GD0SpecialAnimationConditionGDNodes$25", this, [], [jr.JInt(19564)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19564")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19564")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19564"), l__n_o_d_e__19564)
            let l__n_o_d_e__19657 = jr.new_with("GD0SpecialAnimationConditionGDNodes$26", this, [], [jr.JInt(19657)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19657")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19657")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19657"), l__n_o_d_e__19657)
            jr.call(jr.get_field(jr.get_field(this, "gdNodes"), "runnableList"), "add_1", [jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19657"))])
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            let l__n_o_d_e__19681 = jr.new_with("GD0SpecialAnimationConditionGDNodes$28", this, [], [jr.JInt(19681)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19681")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19681")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19681"), l__n_o_d_e__19681)
            let l__n_o_d_e__19724 = jr.new_with("GD0SpecialAnimationConditionGDNodes$29", this, [], [jr.JInt(19724)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19724")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19724")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19724"), l__n_o_d_e__19724)
            jr.call(jr.get_field(jr.get_field(this, "gdNodes"), "runnableList"), "add_1", [jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19724"))])
            let l__n_o_d_e__19748 = jr.new_with("GD0SpecialAnimationConditionGDNodes$31", this, [], [jr.JInt(19748)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19748")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19748")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19748"), l__n_o_d_e__19748)
            let l__n_o_d_e__19791 = jr.new_with("GD0SpecialAnimationConditionGDNodes$32", this, [], [jr.JInt(19791)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19791")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19791")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19791"), l__n_o_d_e__19791)
            jr.call(jr.get_field(jr.get_field(this, "gdNodes"), "runnableList"), "add_1", [jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19791"))])
            let l__n_o_d_e__19815 = jr.new_with("GD0SpecialAnimationConditionGDNodes$34", this, [], [jr.JInt(19815)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19815")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19815")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19815"), l__n_o_d_e__19815)
            let l__n_o_d_e__19911 = jr.new_with("GD0SpecialAnimationConditionGDNodes$35", this, [], [jr.JInt(19911)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19911")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19911")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19911"), l__n_o_d_e__19911)
            let l__n_o_d_e__19930 = jr.new_with("GD0SpecialAnimationConditionGDNodes$38", this, [], [jr.JInt(19930)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19930")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19930")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19930"), l__n_o_d_e__19930)
            let l__n_o_d_e__19973 = jr.new_with("GD0SpecialAnimationConditionGDNodes$39", this, [], [jr.JInt(19973)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19973")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19973")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19973"), l__n_o_d_e__19973)
            let l__n_o_d_e__19992 = jr.new_with("GD0SpecialAnimationConditionGDNodes$42", this, [], [jr.JInt(19992)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19992")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("19992")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19992"), l__n_o_d_e__19992)
            let l__n_o_d_e__20035 = jr.new_with("GD0SpecialAnimationConditionGDNodes$43", this, [], [jr.JInt(20035)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20035")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20035")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20035"), l__n_o_d_e__20035)
            let l__n_o_d_e__20054 = jr.new_with("GD0SpecialAnimationConditionGDNodes$46", this, [], [jr.JInt(20054)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20054")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20054")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20054"), l__n_o_d_e__20054)
            let l__n_o_d_e__20149 = jr.new_with("GD0SpecialAnimationConditionGDNodes$47", this, [], [jr.JInt(20149)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20149")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20149")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20149"), l__n_o_d_e__20149)
            let l__n_o_d_e__20263 = jr.new_with("GD0SpecialAnimationConditionGDNodes$48", this, [], [jr.JInt(20263)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20263")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20263")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20263"), l__n_o_d_e__20263)
            let l__n_o_d_e__20359 = jr.new_with("GD0SpecialAnimationConditionGDNodes$49", this, [], [jr.JInt(20359)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20359")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20359")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20359"), l__n_o_d_e__20359)
            let l__n_o_d_e__20460 = jr.new_with("GD0SpecialAnimationConditionGDNodes$50", this, [], [jr.JInt(20460)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20460")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20460")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20460"), l__n_o_d_e__20460)
            let l__n_o_d_e__20548 = jr.new_with("GD0SpecialAnimationConditionGDNodes$51", this, [], [jr.JInt(20548)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20548")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20548")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20548"), l__n_o_d_e__20548)
            let l__n_o_d_e__20608 = jr.new_with("GD0SpecialAnimationConditionGDNodes$52", this, [], [jr.JInt(20608)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20608")), jr.JNull)) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20608")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20608"), l__n_o_d_e__20608)
            let l__n_o_d_e__20727 = jr.new_with("GD0SpecialAnimationConditionGDNodes$53", this, [], [jr.JInt(20727)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20727")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20727")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20727"), l__n_o_d_e__20727)
            let l__n_o_d_e__20749 = jr.new_with("GD0SpecialAnimationConditionGDNodes$54", this, [], [jr.JInt(20749)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20749")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20749")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20749"), l__n_o_d_e__20749)
            let l__n_o_d_e__20833 = jr.new_with("GD0SpecialAnimationConditionGDNodes$55", this, [], [jr.JInt(20833)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20833")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20833")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20833"), l__n_o_d_e__20833)
            let l__n_o_d_e__20882 = jr.new_with("GD0SpecialAnimationConditionGDNodes$56", this, [], [jr.JInt(20882)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20882")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("20882")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20882"), l__n_o_d_e__20882)
            let l__n_o_d_e__21019 = jr.new_with("GD0SpecialAnimationConditionGDNodes$57", this, [], [jr.JInt(21019)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21019")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("21019")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21019"), l__n_o_d_e__21019)
            let l__n_o_d_e__21177 = jr.new_with("GD0SpecialAnimationConditionGDNodes$58", this, [], [jr.JInt(21177)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21177")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("21177")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21177"), l__n_o_d_e__21177)
            let l__n_o_d_e__21179 = jr.new_with("GD0SpecialAnimationConditionGDNodes$59", this, [], [jr.JInt(21179)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21179")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("21179")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21179"), l__n_o_d_e__21179)
            let l__n_o_d_e__21198 = jr.new_with("GD0SpecialAnimationConditionGDNodes$60", this, [], [jr.JInt(21198)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21198")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("21198")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21198"), l__n_o_d_e__21198)
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes",
        "SpecialAnimation",
        [],
        False,
        [#("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("EMPTY_STRING", jr.JNull), #("touchScreenFactory", jr.JNull), #("touchMotionGestureFactory", jr.JNull), #("rectangleCollisionUtil", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("groupLayerManagerListener", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdNodes", jr.JNull), #("objectStrings", jr.JNull), #("gdNodeStatsFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit26)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$1

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>", jr.JStr("Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,"))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m3__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.get_field(jr.get_field(this, "gameGlobalsFactory"), "newCanvas")) {
                        True -&gt; {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$1", "logUtil"), "putF_3", [jr.get_field(this, "CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$1", "commonStrings"), "PROCESS")])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c2_m4__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c2_m5__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$1", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$1", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$1", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c2_m6__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c2_m7__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$1",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$1",
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c2_m3__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c2_m4__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c2_m5__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c2_m6__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c2_m7__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$2

fn c3_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_17961", jr.JStr("Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: "))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c3_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "invader1Count"), jr.JInt(9))) {
                        True -&gt; {
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c3_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c3_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "invader1Count"), jr.JInt(9))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$2", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$2", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_17961")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$2", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c3_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c3_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c3_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c3_jfields(this)
    this
}

fn c3_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$2",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$2",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_17961", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c3_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c3_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c3_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c3_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c3_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c3_jinit)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$3

fn c4_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_17981", jr.JStr("Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: "))
    jr.JNull
}

fn c4_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c4_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "invader1Count"), jr.JInt(9))) {
                        True -&gt; {
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c4_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c4_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "invader1Count"), jr.JInt(9))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$3", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$3", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_17981")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$3", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c4_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c4_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c4_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c4_jfields(this)
    this
}

fn c4_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$3",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$3",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_17981", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c4_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c4_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c4_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c4_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c4_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c4_jinit)],
        c4_jfields,
        c4_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$4

fn c5_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gameTickTimeDelayHelper", jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_18246", jr.JStr("Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,"))
    jr.JNull
}

fn c5_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c5_m7__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    let l_result = jr.cell(jr.JBool(False))
                    case jr.truth(jr.eq(jr.get_field(jr.get_field(this, "gameGlobals"), "controlsTimeoutTime"), jr.JLong(-1))) {
                        True -&gt; {
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                        jr.set(l_result, jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        Nil
                    }
                    }
                    jr.call_super("GDNode", this, "processStatsE_0", [])
    jr.get(l_result)
}

fn c5_m8__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
                    jr.call_super("GDNode", this, "processIndexStats_1", [l_index])
    jr.call(this, "process_0", [])
}

fn c5_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c5_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$4", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$4", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_18246")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$4", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c5_m11__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c5_m12__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c5_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c5_jfields(this)
    this
}

fn c5_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$4",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$4",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_18246", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c5_m7__process), 
            jr.Method("processIndex_1", ["int"], False, c5_m8__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c5_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c5_m10__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c5_m11__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c5_m12__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c5_jinit)],
        c5_jfields,
        c5_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$5

fn c6_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gameTickTimeDelayHelper", jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_18306", jr.JStr("Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,"))
    jr.JNull
}

fn c6_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c6_m7__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    let l_result = jr.cell(jr.JBool(False))
                    case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "gameGlobals"), "controlsTimeoutTime"), jr.sub(jr.get_field(jr.get_field(this, "gameTickTimeDelayHelper"), "startTime"), jr.JInt(3000)))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        Nil
                    }
                    }
                    jr.call_super("GDNode", this, "processStatsE_0", [])
    jr.get(l_result)
}

fn c6_m8__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
                    jr.call_super("GDNode", this, "processIndexStats_1", [l_index])
    jr.call(this, "process_0", [])
}

fn c6_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c6_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$5", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$5", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_18306")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$5", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c6_m11__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c6_m12__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c6_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c6_jfields(this)
    this
}

fn c6_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$5",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$5",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_18306", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c6_m7__process), 
            jr.Method("processIndex_1", ["int"], False, c6_m8__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c6_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c6_m10__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c6_m11__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c6_m12__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c6_jinit)],
        c6_jfields,
        c6_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$6

fn c7_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gameTickTimeDelayHelper", jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_18375", jr.JStr("Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable="))
    jr.set_field(this, "CONDITION_AS_STRING_18380", jr.JStr("Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,"))
    jr.JNull
}

fn c7_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c7_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        jr.set_field(jr.get_field(jr.get_field(this, "globals"), "InvaderTimerTimeDelayHelper"), "delay", jr.to_i(jr.div(jr.mul(jr.JInt(1000), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "delayNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")]))))
                        case jr.truth(jr.call(jr.get_field(jr.get_field(this, "globals"), "InvaderTimerTimeDelayHelper"), "isTime_1", [jr.get_field(jr.get_field(this, "gameTickTimeDelayHelper"), "startTime")])) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
        jr.JNull
    })
}

fn c7_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    jr.call(this, "process_0", [])
}

fn c7_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$6", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$6", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_18380")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$6", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c7_m11__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c7_m12__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c7_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c7_jfields(this)
    this
}

fn c7_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$6",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$6",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("resources", jr.JNull), #("EVENT_AS_STRING_18375", jr.JNull), #("CONDITION_AS_STRING_18380", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c7_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c7_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c7_m10__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c7_m11__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c7_m12__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c7_jinit)],
        c7_jfields,
        c7_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$7

fn c8_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_18461", jr.JStr("Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters="))
    jr.JNull
}

fn c8_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c8_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    let l_result = jr.cell(jr.JBool(True))
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18463")), "process_0", []))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18481")), "process_0", []))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.get(l_result)) {
                        True -&gt; {
                        jr.call(this, "processSub_0", [])
                        Nil
                    }
                        False -&gt; Nil
                    }
    jr.get(l_result)
}

fn c8_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
                    let l_result = jr.cell(jr.JBool(True))
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18463")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input]))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18481")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input]))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.get(l_result)) {
                        True -&gt; {
                        jr.call(this, "processMotionSub_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                        Nil
                    }
                        False -&gt; Nil
                    }
    jr.get(l_result)
}

fn c8_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
                    jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                    let l_result = jr.cell(jr.JBool(True))
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18463")), "processGD_1", [l_game_layer_array]))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18481")), "processGD_1", [l_game_layer_array]))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.get(l_result)) {
                        True -&gt; {
                        jr.call(this, "processArraySub_1", [l_game_layer_array])
                        Nil
                    }
                        False -&gt; Nil
                    }
    jr.get(l_result)
}

fn c8_m8__processsub(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18506")), "processCreate_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18528")), "process_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18506")), "processEnd_0", [])
    jr.JNull
}

fn c8_m9__processmotionsub(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18506")), "processCreate_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18528")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18506")), "processEnd_0", [])
    jr.JNull
}

fn c8_m10__processarraysub(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18506")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18528")), "processGD_1", [l_game_layer_array])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18506")), "processEnd_0", [])
    jr.JNull
}

fn c8_m11__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c8_m12__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c8_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c8_jfields(this)
    this
}

fn c8_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$7",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$7",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_18461", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c8_m5__process), 
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c8_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c8_m7__processgd), 
            jr.Method("processSub_0", [], False, c8_m8__processsub), 
            jr.Method("processMotionSub_2", ["MotionGestureEvent", "MotionGestureInput"], False, c8_m9__processmotionsub), 
            jr.Method("processArraySub_1", ["GDGameLayerArr"], False, c8_m10__processarraysub), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c8_m11__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c8_m12__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c8_jinit)],
        c8_jfields,
        c8_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$8

fn c9_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_18463", jr.JStr("Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "))
    jr.JNull
}

fn c9_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c9_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "bombCount"), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "BOMB_MAX")]))) {
                        True -&gt; {
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c9_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c9_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
                        let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "bombCount"), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "BOMB_MAX")]))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$8", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$8", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_18463")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$8", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c9_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c9_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c9_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c9_jfields(this)
    this
}

fn c9_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$8",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$8",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_18463", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c9_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c9_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c9_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c9_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c9_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c9_jinit)],
        c9_jfields,
        c9_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$9

fn c10_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_18481", jr.JStr("Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "))
    jr.JNull
}

fn c10_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c10_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "randomValue"), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "bombFrequency")]))) {
                        True -&gt; {
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c10_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c10_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        let l__invader1_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(4))
                        let l__invader1 = jr.get_field(l__invader1_g_d_game_layer, "gdObject")
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "randomValue"), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "bombFrequency")]))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$9", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$9", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_18481")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$9", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c10_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c10_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c10_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c10_jfields(this)
    this
}

fn c10_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$9",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$9",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_18481", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c10_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c10_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c10_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c10_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c10_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c10_jinit)],
        c10_jfields,
        c10_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$10

fn c11_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_18615", jr.JStr("Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters="))
    jr.JNull
}

fn c11_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c11_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    let l_result = jr.cell(jr.JBool(True))
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18617")), "process_0", []))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18635")), "process_0", []))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.get(l_result)) {
                        True -&gt; {
                        jr.call(this, "processSub_0", [])
                        Nil
                    }
                        False -&gt; Nil
                    }
    jr.get(l_result)
}

fn c11_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
                    let l_result = jr.cell(jr.JBool(True))
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18617")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input]))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18635")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input]))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.get(l_result)) {
                        True -&gt; {
                        jr.call(this, "processMotionSub_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                        Nil
                    }
                        False -&gt; Nil
                    }
    jr.get(l_result)
}

fn c11_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
                    jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                    let l_result = jr.cell(jr.JBool(True))
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18617")), "processGD_1", [l_game_layer_array]))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18635")), "processGD_1", [l_game_layer_array]))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.get(l_result)) {
                        True -&gt; {
                        jr.call(this, "processArraySub_1", [l_game_layer_array])
                        Nil
                    }
                        False -&gt; Nil
                    }
    jr.get(l_result)
}

fn c11_m8__processsub(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18660")), "processCreate_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18682")), "process_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18660")), "processEnd_0", [])
    jr.JNull
}

fn c11_m9__processmotionsub(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18660")), "processCreate_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18682")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18660")), "processEnd_0", [])
    jr.JNull
}

fn c11_m10__processarraysub(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18660")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18682")), "processGD_1", [l_game_layer_array])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18660")), "processEnd_0", [])
    jr.JNull
}

fn c11_m11__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c11_m12__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c11_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c11_jfields(this)
    this
}

fn c11_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$10",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$10",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_18615", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c11_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c11_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c11_m7__processgd), 
            jr.Method("processSub_0", [], False, c11_m8__processsub), 
            jr.Method("processMotionSub_2", ["MotionGestureEvent", "MotionGestureInput"], False, c11_m9__processmotionsub), 
            jr.Method("processArraySub_1", ["GDGameLayerArr"], False, c11_m10__processarraysub), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c11_m11__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c11_m12__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c11_jinit)],
        c11_jfields,
        c11_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$11

fn c12_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_18617", jr.JStr("Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "))
    jr.JNull
}

fn c12_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c12_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "bombCount"), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "BOMB_MAX")]))) {
                        True -&gt; {
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c12_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c12_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        let l__invader2_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(5))
                        let l__invader2 = jr.get_field(l__invader2_g_d_game_layer, "gdObject")
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "bombCount"), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "BOMB_MAX")]))) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$11", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$11", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_18617")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$11", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c12_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c12_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c12_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c12_jfields(this)
    this
}

fn c12_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$11",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$11",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_18617", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c12_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c12_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c12_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c12_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c12_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c12_jinit)],
        c12_jfields,
        c12_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$12

fn c13_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_18635", jr.JStr("Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "))
    jr.JNull
}

fn c13_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c13_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "randomValue"), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "bombFrequency")]))) {
                        True -&gt; {
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c13_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c13_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        let l__invader2_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(5))
                        let l__invader2 = jr.get_field(l__invader2_g_d_game_layer, "gdObject")
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "randomValue"), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "bombFrequency")]))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$12", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$12", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_18635")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$12", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c13_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c13_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c13_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c13_jfields(this)
    this
}

fn c13_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$12",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$12",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_18635", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c13_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c13_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c13_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c13_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c13_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c13_jinit)],
        c13_jfields,
        c13_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$13

fn c14_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_18775", jr.JStr("Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters="))
    jr.JNull
}

fn c14_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c14_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    let l_result = jr.cell(jr.JBool(True))
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18777")), "process_0", []))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18795")), "process_0", []))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.get(l_result)) {
                        True -&gt; {
                        jr.call(this, "processSub_0", [])
                        Nil
                    }
                        False -&gt; Nil
                    }
    jr.get(l_result)
}

fn c14_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
                    let l_result = jr.cell(jr.JBool(True))
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18777")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input]))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18795")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input]))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.get(l_result)) {
                        True -&gt; {
                        jr.call(this, "processMotionSub_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                        Nil
                    }
                        False -&gt; Nil
                    }
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    jr.get(l_result)
}

fn c14_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
                    jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                    let l_result = jr.cell(jr.JBool(True))
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18777")), "processGD_1", [l_game_layer_array]))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.not(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18795")), "processGD_1", [l_game_layer_array]))) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    case jr.truth(jr.get(l_result)) {
                        True -&gt; {
                        jr.call(this, "processArraySub_1", [l_game_layer_array])
                        Nil
                    }
                        False -&gt; Nil
                    }
    jr.get(l_result)
}

fn c14_m8__processsub(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")), "processCreate_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18842")), "process_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18860")), "process_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")), "processEnd_0", [])
    jr.JNull
}

fn c14_m9__processmotionsub(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")), "processCreate_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18842")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18860")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")), "processEnd_0", [])
    jr.JNull
}

fn c14_m10__processarraysub(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")), "processGD_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray")])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18842")), "processGD_1", [l_game_layer_array])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_18860")), "processGD_1", [l_game_layer_array])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")), "processEnd_0", [])
    jr.JNull
}

fn c14_m11__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c14_m12__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c14_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c14_jfields(this)
    this
}

fn c14_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$13",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$13",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_18775", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c14_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c14_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c14_m7__processgd), 
            jr.Method("processSub_0", [], False, c14_m8__processsub), 
            jr.Method("processMotionSub_2", ["MotionGestureEvent", "MotionGestureInput"], False, c14_m9__processmotionsub), 
            jr.Method("processArraySub_1", ["GDGameLayerArr"], False, c14_m10__processarraysub), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c14_m11__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c14_m12__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c14_jinit)],
        c14_jfields,
        c14_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$14

fn c15_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_18777", jr.JStr("Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "))
    jr.JNull
}

fn c15_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c15_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "bombCount"), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "BOMB_MAX")]))) {
                        True -&gt; {
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c15_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c15_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        let l__invader3_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(6))
                        let l__invader3 = jr.get_field(l__invader3_g_d_game_layer, "gdObject")
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "bombCount"), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "BOMB_MAX")]))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$14", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$14", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_18777")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$14", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c15_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c15_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c15_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c15_jfields(this)
    this
}

fn c15_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$14",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$14",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_18777", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c15_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c15_m6__processmotion), 
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            jr.Method("processGD_1", ["GDGameLayerArr"], False, c15_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c15_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c15_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c15_jinit)],
        c15_jfields,
        c15_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$15

fn c16_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_18795", jr.JStr("Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "))
    jr.JNull
}

fn c16_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c16_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "randomValue"), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "bombFrequency")]))) {
                        True -&gt; {
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c16_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c16_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        let l__invader3_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(6))
                        let l__invader3 = jr.get_field(l__invader3_g_d_game_layer, "gdObject")
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "randomValue"), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(jr.get_field(this, "globals"), "bombFrequency")]))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$15", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$15", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_18795")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$15", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c16_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c16_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c16_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c16_jfields(this)
    this
}

fn c16_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$15",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$15",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_18795", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c16_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c16_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c16_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c16_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c16_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c16_jinit)],
        c16_jfields,
        c16_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$16

fn c17_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_18975", jr.JStr("Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,"))
    jr.JNull
}

fn c17_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c17_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    jr.call_super("GDNode", this, "processStatsE_0", [])
    jr.JBool(False)
}

fn c17_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c17_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(0))
                        let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                        case jr.truth(jr.lt(jr.call(l__enemy_g_d_game_layer, "getXP_0", []), jr.JInt(60))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$16", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$16", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_18975")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$16", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c17_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c17_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c17_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c17_jfields(this)
    this
}

fn c17_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$16",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$16",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_18975", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c17_m6__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c17_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c17_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c17_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c17_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c17_jinit)],
        c17_jfields,
        c17_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$17

fn c18_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19034", jr.JStr("Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: "))
    jr.JNull
}

fn c18_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c18_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.gt(jr.to_d(jr.get_field(jr.get_field(this, "globals"), "delayNominator")), jr.JDouble(0.1))) {
                        True -&gt; {
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c18_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c18_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(0))
                        let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                        case jr.truth(jr.gt(jr.to_d(jr.get_field(jr.get_field(this, "globals"), "delayNominator")), jr.JDouble(0.1))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$17", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$17", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19034")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$17", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c18_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c18_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c18_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c18_jfields(this)
    this
}

fn c18_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$17",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$17",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19034", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c18_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c18_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c18_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c18_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c18_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c18_jinit)],
        c18_jfields,
        c18_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$18

fn c19_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19077", jr.JStr("Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),"))
    jr.JNull
}

fn c19_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c19_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    jr.call_super("GDNode", this, "processStatsE_0", [])
    jr.JBool(False)
}

fn c19_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c19_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        let l__enemy_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(0))
                        let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                        case jr.truth(jr.gt(jr.call(l__enemy_g_d_game_layer, "getXP_0", []), jr.call(jr.get_field(this, "gdUtil"), "SceneWindowWidth_0", []))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$18", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$18", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19077")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$18", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c19_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c19_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c19_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c19_jfields(this)
    this
}

fn c19_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$18",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$18",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19077", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c19_m6__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c19_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c19_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c19_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c19_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c19_jinit)],
        c19_jfields,
        c19_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$19

fn c20_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19171", jr.JStr("Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,"))
    jr.JNull
}

fn c20_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c20_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        let l__enemy_size2 = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "size_0", []))
                        {
                        let l__enemy_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l__enemy_index2), l__enemy_size2) }, fn() { jr.incr(fn() { jr.get(l__enemy_index2) }, fn(jv) { jr.set(l__enemy_index2, jv) }, 1, True) Nil }, fn() {
                        let l_gd_game_layer_list2 = jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "get_1", [jr.get(l__enemy_index2)])
                        let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList")
                        let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.collision_loop(l_gd_game_layer_list2, l_gd_game_layer_list, fn() { jr.lt(jr.get(l_index2), jr.call(l_gd_game_layer_list2, "size_0", [])) }, fn() {
                            let l_initial_size2 = jr.as_i(jr.call(l_gd_game_layer_list2, "size_0", []))
                            let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [jr.get(l_index2)])
                            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                                let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                                case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                                    True -&gt; {
                                    case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                        True -&gt; {
                                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$19", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_19171"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$19", "commonStrings"), "PROCESS")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>                                        jr.ret(jr.get(l_result))
                                        Nil
                                    }
                                        False -&gt; Nil
                                    }
                                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(44), l_game_layer)
                                    jr.set(l_result, jr.JBool(True))
                                    Nil
                                }
                                    False -&gt; Nil
                                }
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
                            case jr.truth(jr.gt(l_initial_size2, jr.call(l_gd_game_layer_list2, "size_0", []))) {
                                True -&gt; {
                                jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, -1, True)
                                Nil
                            }
                                False -&gt; Nil
                            }
                            jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True)
                            Nil
                        })
                        Nil
                    })
                        Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c20_m6__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        let l__enemy_size2 = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "size_0", []))
                        {
                        let l__enemy_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l__enemy_index2), l__enemy_size2) }, fn() { jr.incr(fn() { jr.get(l__enemy_index2) }, fn(jv) { jr.set(l__enemy_index2, jv) }, 1, True) Nil }, fn() {
                        let l_gd_game_layer_list2 = jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "get_1", [jr.get(l__enemy_index2)])
                        let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList")
                        let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [l_index3])
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                            let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                            let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                            case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                                True -&gt; {
                                case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                    True -&gt; {
                                    jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$19", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_19171"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$19", "commonStrings"), "PROCESS")])
                                    jr.ret(jr.get(l_result))
                                    Nil
                                }
                                    False -&gt; Nil
                                }
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(44), l_game_layer)
                                jr.set(l_result, jr.JBool(True))
                                Nil
                            }
                                False -&gt; Nil
                            }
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
                        Nil
                    })
                        Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c20_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c20_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        let l_result = jr.cell(jr.JBool(False))
                        jr.try_catch(fn() {
                        let l__base_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList")
                        case jr.truth(jr.eq(jr.call(l__base_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                            True -&gt; {
                            jr.ret(jr.JBool(False))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        let l__base_g_d_game_layer25 = jr.call(l__base_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                        let l__base25 = jr.get_field(l__base_g_d_game_layer25, "gdObject")
                        let l_size_g = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "size_0", []))
                        {
                            let l_index_g = jr.cell(jr.as_i(jr.JInt(0)))
                            jr.for_simple(fn() { jr.lt(jr.get(l_index_g), l_size_g) }, fn() { jr.incr(fn() { jr.get(l_index_g) }, fn(jv) { jr.set(l_index_g, jv) }, 1, True) Nil }, fn() {
                            let l__enemy_g_d_game_layer_list = jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "get_1", [jr.get(l_index_g)])
                            case jr.truth(jr.eq(jr.call(l__enemy_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                                True -&gt; {
                                jr.ret(jr.JBool(False))
                                Nil
                            }
                                False -&gt; Nil
                            }
                            let l__enemy_g_d_game_layer = jr.call(l__enemy_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                            let l__enemy = jr.get_field(l__enemy_g_d_game_layer, "gdObject")
                            case jr.truth(jr.call(jr.call(l__base_g_d_game_layer25, "getCollidableInferface_0", []), "isCollision_2", [l__base_g_d_game_layer25, l__enemy_g_d_game_layer])) {
                                True -&gt; {
                                case jr.truth(jr.call(l__base_g_d_game_layer25, "isDestroyed_0", [])) {
                                    True -&gt; {
                                    jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$19", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_19171"), jr.JStr(" GD Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$19", "commonStrings"), "PROCESS")])
                                    jr.ret(jr.get(l_result))
                                    Nil
                                }
                                    False -&gt; Nil
                                }
                                jr.aset(l_game_layer_array, jr.JInt(0), l__enemy_g_d_game_layer)
                                jr.aset(l_game_layer_array, jr.JInt(44), l__base_g_d_game_layer25)
                                jr.set(l_result, jr.JBool(True))
                                Nil
                            }
                                False -&gt; Nil
                            }
                            Nil
                        })
                            Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$19", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$19", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19171")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$19", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.get(l_result))
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>        jr.JNull
    })
}

fn c20_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c20_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c20_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c20_jfields(this)
    this
}

fn c20_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$19",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$19",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19171", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c20_m5__process), 
            jr.Method("processIndex_1", ["int"], False, c20_m6__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c20_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c20_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c20_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c20_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c20_jinit)],
        c20_jfields,
        c20_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$20

fn c21_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19241", jr.JStr("Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: "))
    jr.JNull
}

fn c21_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c21_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "enemyCount"), jr.JInt(3))) {
                        True -&gt; {
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c21_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c21_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "enemyCount"), jr.JInt(3))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$20", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$20", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19241")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$20", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c21_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c21_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c21_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c21_jfields(this)
    this
}

fn c21_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$20",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$20",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19241", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c21_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c21_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c21_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c21_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c21_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c21_jinit)],
        c21_jfields,
        c21_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$21

fn c22_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19301", jr.JStr("Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: "))
    jr.JNull
}

fn c22_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c22_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "enemyCount"), jr.JInt(7))) {
                        True -&gt; {
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c22_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c22_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "enemyCount"), jr.JInt(7))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$21", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$21", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19301")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$21", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c22_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c22_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c22_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c22_jfields(this)
    this
}

fn c22_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$21",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$21",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19301", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c22_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c22_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c22_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c22_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c22_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c22_jinit)],
        c22_jfields,
        c22_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$22

fn c23_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19361", jr.JStr("Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: "))
    jr.JNull
}

fn c23_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c23_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "enemyCount"), jr.JInt(12))) {
                        True -&gt; {
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c23_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c23_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "enemyCount"), jr.JInt(12))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$22", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$22", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19361")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$22", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c23_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c23_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c23_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c23_jfields(this)
    this
}

fn c23_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$22",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$22",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19361", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c23_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c23_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c23_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c23_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c23_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c23_jinit)],
        c23_jfields,
        c23_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$23

fn c24_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19421", jr.JStr("Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: "))
    jr.JNull
}

fn c24_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c24_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "enemyCount"), jr.JInt(18))) {
                        True -&gt; {
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c24_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c24_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "enemyCount"), jr.JInt(18))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$23", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$23", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19421")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$23", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c24_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c24_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c24_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c24_jfields(this)
    this
}

fn c24_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$23",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$23",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19421", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c24_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c24_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c24_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c24_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c24_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c24_jinit)],
        c24_jfields,
        c24_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$24

fn c25_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19481", jr.JStr("Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: "))
    jr.JNull
}

fn c25_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c25_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "enemyCount"), jr.JInt(23))) {
                        True -&gt; {
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c25_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c25_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        case jr.truth(jr.lt(jr.get_field(jr.get_field(this, "globals"), "enemyCount"), jr.JInt(23))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$24", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$24", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19481")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$24", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c25_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c25_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c25_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c25_jfields(this)
    this
}

fn c25_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$24",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$24",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19481", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c25_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c25_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c25_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c25_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c25_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c25_jinit)],
        c25_jfields,
        c25_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$25

fn c26_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19564", jr.JStr("Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,"))
    jr.set_field(this, "released", jr.JBool(True))
    jr.JNull
}

fn c26_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c26_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19578")), "process_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19592")), "process_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19606")), "process_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19620")), "process_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19634")), "process_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19652")), "process_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19719")), "process_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19786")), "process_0", [])
    jr.JBool(True)
}

fn c26_m8__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
                        case jr.truth(jr.eq(jr.call(l_motion_gesture_event, "getMotionGesture_0", []), jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "RELEASED"))) {
                        True -&gt; {
                        jr.set_field(this, "released", jr.JBool(True))
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        case jr.truth(jr.eq(jr.call(l_motion_gesture_event, "getMotionGesture_0", []), jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "PRESSED"))) {
                        True -&gt; {
                        jr.set_field(this, "released", jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        case jr.truth(jr.get_field(this, "released")) {
                        True -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19578")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                        jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19592")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                        jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19606")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                        jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19620")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                        jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19634")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                        jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19652")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                        jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19719")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                        jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19786")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c26_m9__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_inherited(this, "GD0SpecialAnimationConditionGDNodes$25", "processReleasedStats_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19578")), "processReleased_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19592")), "processReleased_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19606")), "processReleased_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19620")), "processReleased_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19634")), "processReleased_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19652")), "processReleased_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19719")), "processReleased_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19786")), "processReleased_0", [])
    jr.JBool(True)
}

fn c26_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$25", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$25", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19564")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$25", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c26_m11__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>    jr.JNull
}

fn c26_m12__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c26_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c26_jfields(this)
    this
}

fn c26_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$25",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$25",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("touchMotionGestureFactory", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19564", jr.JNull), #("released", jr.JBool(False))],
        [],
        [
            jr.Method("process_0", [], False, c26_m6__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c26_m8__processmotion), 
            jr.Method("processReleased_0", [], False, c26_m9__processreleased), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c26_m10__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c26_m11__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c26_m12__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c26_jinit)],
        c26_jfields,
        c26_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$26

fn c27_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.set_field(this, "rectangleCollisionUtil", jr.call_static("RectangleCollisionUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19657", jr.JStr("Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,"))
    jr.set_field(this, "runnable", jr.new_with("GD0SpecialAnimationConditionGDNodes$27", this, [], []))
    jr.JNull
}

fn c27_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c27_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    jr.set_inherited(this, "GD0SpecialAnimationConditionGDNodes$26", "currentRunnable", jr.get_field(this, "runnable"))
    jr.JBool(True)
}

fn c27_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
                        let l_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerList"), "size_0", []))
                        let l_game_layer = jr.cell(jr.JNull)
                        {
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                        jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerList"), "get_1", [jr.get(l_index)]))
                        let l_point = jr.call(l_motion_gesture_event, "getCurrentPoint_0", [])
                        case jr.truth(jr.call(jr.get_field(this, "rectangleCollisionUtil"), "isInside_6", [jr.call(jr.get(l_game_layer), "getXP_0", []), jr.sub(jr.call(jr.get(l_game_layer), "getYP_0", []), jr.JInt(2)), jr.call(jr.get(l_game_layer), "getX2_0", []), jr.add(jr.call(jr.get(l_game_layer), "getY2_0", []), jr.JInt(2)), jr.call(l_point, "getX_0", []), jr.call(l_point, "getY_0", [])])) {
                            True -&gt; {
                            case jr.truth(jr.eq(l_last_motion_gesture_input, jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "PRESSED"))) {
                                True -&gt; {
                                jr.ret(jr.call(this, "process_0", []))
                                Nil
                            }
                                False -&gt; case jr.truth(jr.eq(l_last_motion_gesture_input, jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "RELEASED"))) {
                                True -&gt; {
                                jr.call(this, "processReleased_0", [])
                                Nil
                            }
                                False -&gt; Nil
                            }
                            }
                            Nil
                        }
                            False -&gt; {
                            jr.call(this, "processReleased_0", [])
                            Nil
                        }
                        }
                        Nil
                    })
                        Nil
                    }
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c27_m10__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processReleasedStats_0", [])
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$26", "currentRunnable"), jr.call_static("NullRunnable", "getInstance_0", []))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD0SpecialAnimationConditionGDNodes$26", "currentRunnable", jr.call_static("NullRunnable", "getInstance_0", []))
                        jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19676")), "processReleased_0", [])
                        Nil
                    }
                        False -&gt; {
                        Nil
                    }
                    }
    jr.JBool(True)
}

fn c27_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$26", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$26", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19657")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$26", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c27_m12__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c27_m13__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c27_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c27_jfields(this)
    this
}

fn c27_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$26",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$26",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("touchMotionGestureFactory", jr.JNull), #("rectangleCollisionUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19657", jr.JNull), #("runnable", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c27_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c27_m9__processmotion), 
            jr.Method("processReleased_0", [], False, c27_m10__processreleased), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c27_m11__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c27_m12__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c27_m13__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c27_jinit)],
        c27_jfields,
        c27_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$27

fn c28_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "gdNodeStatsFactory", jr.call_static("GDNodeStatsFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.JNull
}

fn c28_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c28_m7__run(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                        jr.try_catch(fn() {
                            jr.call(jr.get_field(this, "gdNodeStatsFactory"), "push_2", [jr.JInt(0), jr.JInt(19657)])
                            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19676")), "process_0", [])
                            jr.call(jr.get_field(this, "gdNodeStatsFactory"), "push_2", [jr.JInt(1), jr.JInt(19657)])
                            Nil
                        }, [#(["Exception"], fn(l_e) { {
                            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION_LABEL"), jr.JStr("Runnable")), this, jr.get_field(jr.get_field(this, "commonStrings"), "RUN"), l_e])
                            Nil
                        } })], fn() { Nil })
    jr.JNull
}

fn c28_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("ABRunnable", this, jargs)
    c28_jfields(this)
    this
}

fn c28_class() -&gt; jr.Class {
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$27",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$27",
        "ABRunnable",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("gdNodeStatsFactory", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c28_m7__run), 
            jr.Method("jinit_0", [], False, c28_jinit)],
        c28_jfields,
        c28_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$28

fn c29_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19681", jr.JStr("Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,"))
    jr.JNull
}

fn c29_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c29_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList"), "size_0", []))
                        let l__ship_g_d_game_layer = jr.cell(jr.JNull)
                        let l__ship = jr.cell(jr.JNull)
                        {
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                        jr.set(l__ship_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList"), "get_1", [jr.get(l_index)]))
                        jr.set(l__ship, jr.get_field(jr.get(l__ship_g_d_game_layer), "gdObject"))
                        case jr.truth(jr.gt(jr.call(jr.get(l__ship_g_d_game_layer), "getXP_0", []), jr.JInt(50))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    })
                        Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c29_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c29_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
                    jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                    jr.try_catch(fn() {
                        case jr.truth(jr.JBool(True)) {
                            True -&gt; {
                            jr.throw(jr.new("RuntimeException", []))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$28", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$28", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19681")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$28", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
    jr.JBool(False)
}

fn c29_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c29_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c29_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c29_jfields(this)
    this
}

fn c29_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$28",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$28",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19681", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c29_m6__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c29_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c29_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c29_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c29_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c29_jinit)],
        c29_jfields,
        c29_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$29

fn c30_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.set_field(this, "rectangleCollisionUtil", jr.call_static("RectangleCollisionUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19724", jr.JStr("Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,"))
    jr.set_field(this, "runnable", jr.new_with("GD0SpecialAnimationConditionGDNodes$30", this, [], []))
    jr.JNull
}

fn c30_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c30_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    jr.set_inherited(this, "GD0SpecialAnimationConditionGDNodes$29", "currentRunnable", jr.get_field(this, "runnable"))
    jr.JBool(True)
}

fn c30_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
                        let l_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerList"), "size_0", []))
                        let l_game_layer = jr.cell(jr.JNull)
                        {
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                        jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerList"), "get_1", [jr.get(l_index)]))
                        let l_point = jr.call(l_motion_gesture_event, "getCurrentPoint_0", [])
                        case jr.truth(jr.call(jr.get_field(this, "rectangleCollisionUtil"), "isInside_6", [jr.call(jr.get(l_game_layer), "getXP_0", []), jr.sub(jr.call(jr.get(l_game_layer), "getYP_0", []), jr.JInt(2)), jr.call(jr.get(l_game_layer), "getX2_0", []), jr.add(jr.call(jr.get(l_game_layer), "getY2_0", []), jr.JInt(2)), jr.call(l_point, "getX_0", []), jr.call(l_point, "getY_0", [])])) {
                            True -&gt; {
                            case jr.truth(jr.eq(l_last_motion_gesture_input, jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "PRESSED"))) {
                                True -&gt; {
                                jr.ret(jr.call(this, "process_0", []))
                                Nil
                            }
                                False -&gt; case jr.truth(jr.eq(l_last_motion_gesture_input, jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "RELEASED"))) {
                                True -&gt; {
                                jr.call(this, "processReleased_0", [])
                                Nil
                            }
                                False -&gt; Nil
                            }
                            }
                            Nil
                        }
                            False -&gt; {
                            jr.call(this, "processReleased_0", [])
                            Nil
                        }
                        }
                        Nil
                    })
                        Nil
                    }
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c30_m10__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processReleasedStats_0", [])
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$29", "currentRunnable"), jr.call_static("NullRunnable", "getInstance_0", []))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD0SpecialAnimationConditionGDNodes$29", "currentRunnable", jr.call_static("NullRunnable", "getInstance_0", []))
                        jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19743")), "processReleased_0", [])
                        Nil
                    }
                        False -&gt; {
                        Nil
                    }
                    }
    jr.JBool(True)
}

fn c30_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$29", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$29", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19724")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$29", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c30_m12__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c30_m13__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c30_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c30_jfields(this)
    this
}

fn c30_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$29",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$29",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("touchMotionGestureFactory", jr.JNull), #("rectangleCollisionUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19724", jr.JNull), #("runnable", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c30_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c30_m9__processmotion), 
            jr.Method("processReleased_0", [], False, c30_m10__processreleased), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c30_m11__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c30_m12__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c30_m13__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c30_jinit)],
        c30_jfields,
        c30_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$30

fn c31_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "gdNodeStatsFactory", jr.call_static("GDNodeStatsFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.JNull
}

fn c31_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c31_m7__run(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                        jr.try_catch(fn() {
                            jr.call(jr.get_field(this, "gdNodeStatsFactory"), "push_2", [jr.JInt(0), jr.JInt(19724)])
                            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19743")), "process_0", [])
                            jr.call(jr.get_field(this, "gdNodeStatsFactory"), "push_2", [jr.JInt(1), jr.JInt(19724)])
                            Nil
                        }, [#(["Exception"], fn(l_e) { {
                            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION_LABEL"), jr.JStr("Runnable")), this, jr.get_field(jr.get_field(this, "commonStrings"), "RUN"), l_e])
                            Nil
                        } })], fn() { Nil })
    jr.JNull
}

fn c31_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("ABRunnable", this, jargs)
    c31_jfields(this)
    this
}

fn c31_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$30",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$30",
        "ABRunnable",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("gdNodeStatsFactory", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c31_m7__run), 
            jr.Method("jinit_0", [], False, c31_jinit)],
        c31_jfields,
        c31_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$31

fn c32_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19748", jr.JStr("Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),"))
    jr.JNull
}

fn c32_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c32_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList"), "size_0", []))
                        let l__ship_g_d_game_layer = jr.cell(jr.JNull)
                        let l__ship = jr.cell(jr.JNull)
                        {
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                        jr.set(l__ship_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList"), "get_1", [jr.get(l_index)]))
                        jr.set(l__ship, jr.get_field(jr.get(l__ship_g_d_game_layer), "gdObject"))
                        case jr.truth(jr.lt(jr.call(jr.get(l__ship_g_d_game_layer), "getXP_0", []), jr.call(jr.get_field(this, "gdUtil"), "SceneWindowWidth_0", []))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    })
                        Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c32_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c32_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
                    jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                    jr.try_catch(fn() {
                        case jr.truth(jr.JBool(True)) {
                            True -&gt; {
                            jr.throw(jr.new("RuntimeException", []))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$31", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$31", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19748")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$31", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
    jr.JBool(False)
}

fn c32_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c32_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c32_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c32_jfields(this)
    this
}

fn c32_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$31",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$31",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19748", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c32_m6__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c32_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c32_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c32_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c32_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c32_jinit)],
        c32_jfields,
        c32_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$32

fn c33_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.set_field(this, "rectangleCollisionUtil", jr.call_static("RectangleCollisionUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>    jr.set_field(this, "CONDITION_AS_STRING_19791", jr.JStr("Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,"))
    jr.set_field(this, "runnable", jr.new_with("GD0SpecialAnimationConditionGDNodes$33", this, [], []))
    jr.JNull
}

fn c33_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c33_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    jr.set_inherited(this, "GD0SpecialAnimationConditionGDNodes$32", "currentRunnable", jr.get_field(this, "runnable"))
    jr.JBool(True)
}

fn c33_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
                        let l_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList"), "size_0", []))
                        let l_game_layer = jr.cell(jr.JNull)
                        {
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                        jr.set(l_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList"), "get_1", [jr.get(l_index)]))
                        let l_point = jr.call(l_motion_gesture_event, "getCurrentPoint_0", [])
                        case jr.truth(jr.call(jr.get_field(this, "rectangleCollisionUtil"), "isInside_6", [jr.call(jr.get(l_game_layer), "getXP_0", []), jr.sub(jr.call(jr.get(l_game_layer), "getYP_0", []), jr.JInt(2)), jr.call(jr.get(l_game_layer), "getX2_0", []), jr.add(jr.call(jr.get(l_game_layer), "getY2_0", []), jr.JInt(2)), jr.call(l_point, "getX_0", []), jr.call(l_point, "getY_0", [])])) {
                            True -&gt; {
                            case jr.truth(jr.eq(l_last_motion_gesture_input, jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "PRESSED"))) {
                                True -&gt; {
                                jr.ret(jr.call(this, "process_0", []))
                                Nil
                            }
                                False -&gt; case jr.truth(jr.eq(l_last_motion_gesture_input, jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "RELEASED"))) {
                                True -&gt; {
                                jr.call(this, "processReleased_0", [])
                                Nil
                            }
                                False -&gt; Nil
                            }
                            }
                            Nil
                        }
                            False -&gt; {
                            jr.call(this, "processReleased_0", [])
                            Nil
                        }
                        }
                        Nil
                    })
                        Nil
                    }
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c33_m10__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processReleasedStats_0", [])
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$32", "currentRunnable"), jr.call_static("NullRunnable", "getInstance_0", []))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD0SpecialAnimationConditionGDNodes$32", "currentRunnable", jr.call_static("NullRunnable", "getInstance_0", []))
                        jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19810")), "processReleased_0", [])
                        Nil
                    }
                        False -&gt; {
                        Nil
                    }
                    }
    jr.JBool(True)
}

fn c33_m11__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$32", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$32", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19791")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$32", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c33_m12__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c33_m13__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c33_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c33_jfields(this)
    this
}

fn c33_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$32",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$32",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("touchMotionGestureFactory", jr.JNull), #("rectangleCollisionUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19791", jr.JNull), #("runnable", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c33_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c33_m9__processmotion), 
            jr.Method("processReleased_0", [], False, c33_m10__processreleased), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c33_m11__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c33_m12__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c33_m13__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c33_jinit)],
        c33_jfields,
        c33_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$33

fn c34_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "gdNodeStatsFactory", jr.call_static("GDNodeStatsFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.JNull
}

fn c34_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c34_m7__run(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                        jr.try_catch(fn() {
                            jr.call(jr.get_field(this, "gdNodeStatsFactory"), "push_2", [jr.JInt(0), jr.JInt(19791)])
                            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19810")), "process_0", [])
                            jr.call(jr.get_field(this, "gdNodeStatsFactory"), "push_2", [jr.JInt(1), jr.JInt(19791)])
                            Nil
                        }, [#(["Exception"], fn(l_e) { {
                            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION_LABEL"), jr.JStr("Runnable")), this, jr.get_field(jr.get_field(this, "commonStrings"), "RUN"), l_e])
                            Nil
                        } })], fn() { Nil })
    jr.JNull
}

fn c34_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("ABRunnable", this, jargs)
    c34_jfields(this)
    this
}

fn c34_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$33",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$33",
        "ABRunnable",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("gdNodeStatsFactory", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c34_m7__run), 
            jr.Method("jinit_0", [], False, c34_jinit)],
        c34_jfields,
        c34_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$34

fn c35_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "groupLayerManagerListener", jr.call_static("GroupLayerManagerListener", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19815", jr.JStr("Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,"))
    jr.JNull
}

fn c35_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c35_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    let l_result = jr.call(this, "processC_0", [])
                    jr.call_super("GDNode", this, "processStatsE_0", [])
    l_result
}

fn c35_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c35_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$34", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$34", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19815")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$34", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c35_m9__processc(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        let l_size = jr.as_i(jr.call(jr.get_field(this, "groupLayerManagerListener"), "getGroupSize_1", [jr.get_field(jr.get_field(this, "globals"), "BulletGroupInterface")]))
                        case jr.truth(jr.lt(l_size, jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
        jr.JNull
    })
}

fn c35_m10__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c35_m11__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c35_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c35_jfields(this)
    this
}

fn c35_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$34",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$34",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("groupLayerManagerListener", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19815", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c35_m6__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c35_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c35_m8__processgd), 
            jr.Method("processC_0", [], False, c35_m9__processc), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c35_m10__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c35_m11__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c35_jinit)],
        c35_jfields,
        c35_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$35

fn c36_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19911", jr.JStr("Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),"))
    jr.JNull
}

fn c36_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c36_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$35", "logUtil"), "putF_3", [jr.get_field(this, "CONDITION_AS_STRING_19911"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$35", "commonStrings"), "PROCESS")])
                    jr.aset(jr.get_field(jr.get_field(this, "globals"), "inputProcessorArray"), jr.get_static("MidpCanvas", "LEFT"), jr.new_with("GD0SpecialAnimationConditionGDNodes$36", this, [], []))
                    let l_size = jr.as_i(jr.get_field(jr.call_static("InputFactory", "getInstance_0", []), "MAX"))
                    {
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                        case jr.truth(jr.ne(jr.get(l_index), jr.get_static("MidpCanvas", "LEFT"))) {
                            True -&gt; {
                            jr.aset(jr.get_field(jr.get_field(this, "globals"), "unmappedInputProcessorArray"), jr.get(l_index), jr.new_with("GD0SpecialAnimationConditionGDNodes$37", this, [], []))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    })
                        Nil
                    }
                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19911"), jr.new("GDNode", [jr.JInt(19911)]))
    jr.JBool(True)
}

fn c36_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c36_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$35", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$35", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19911")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$35", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c36_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c36_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c36_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c36_jfields(this)
    this
}

fn c36_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$35",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$35",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19911", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c36_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c36_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c36_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c36_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c36_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c36_jinit)],
        c36_jfields,
        c36_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$36

fn c37_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "hasPressed", jr.JBool(False))
    jr.JNull
}

fn c37_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c37_m5__processevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_game_key_event] = jargs
                            jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$36", "releasedGameInputProcessor"), "processEvent_2", [l_allbinary_layer_manager, l_game_key_event])
                            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19925")), "process_0", [])
    jr.JNull
}

fn c37_m6__processreleasedevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_game_key_event] = jargs
                            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19925")), "processReleased_0", [])
                            jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$36", "releasedGameInputProcessor"), "processReleasedEvent_2", [l_allbinary_layer_manager, l_game_key_event])
    jr.JNull
}

fn c37_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDRGameInputProcessor", this, jargs)
    c37_jfields(this)
    this
}

fn c37_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$36",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$36",
        "GDRGameInputProcessor",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("hasPressed", jr.JBool(False))],
        [],
        [
            jr.Method("processEvent_2", ["AllBinaryLayerManager", "GameKeyEvent"], False, c37_m5__processevent), 
            jr.Method("processReleasedEvent_2", ["AllBinaryLayerManager", "GameKeyEvent"], False, c37_m6__processreleasedevent), 
            jr.Method("jinit_0", [], False, c37_jinit)],
        c37_jfields,
        c37_jclinit,
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    )
}

// class GD0SpecialAnimationConditionGDNodes$37

fn c38_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "hasPressed", jr.JBool(False))
    jr.JNull
}

fn c38_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c38_m4__processevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_game_key_event] = jargs
    jr.JNull
}

fn c38_m5__processreleasedevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_game_key_event] = jargs
    jr.JNull
}

fn c38_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_key_as_integer] = jargs
    jr.JNull
}

fn c38_m7__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_key_as_integer] = jargs
    jr.JNull
}

fn c38_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GameInputProcessor", this, jargs)
    c38_jfields(this)
    this
}

fn c38_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$37",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$37",
        "GameInputProcessor",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("hasPressed", jr.JBool(False))],
        [],
        [
            jr.Method("processEvent_2", ["AllBinaryLayerManager", "GameKeyEvent"], False, c38_m4__processevent), 
            jr.Method("processReleasedEvent_2", ["AllBinaryLayerManager", "GameKeyEvent"], False, c38_m5__processreleasedevent), 
            jr.Method("process_2", ["AllBinaryLayerManager", "Integer"], False, c38_m6__process), 
            jr.Method("processReleased_2", ["AllBinaryLayerManager", "Integer"], False, c38_m7__processreleased), 
            jr.Method("jinit_0", [], False, c38_jinit)],
        c38_jfields,
        c38_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$38

fn c39_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19930", jr.JStr("Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,"))
    jr.JNull
}

fn c39_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c39_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList"), "size_0", []))
                        let l__ship_g_d_game_layer = jr.cell(jr.JNull)
                        let l__ship = jr.cell(jr.JNull)
                        {
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                        jr.set(l__ship_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList"), "get_1", [jr.get(l_index)]))
                        jr.set(l__ship, jr.get_field(jr.get(l__ship_g_d_game_layer), "gdObject"))
                        case jr.truth(jr.gt(jr.call(jr.get(l__ship_g_d_game_layer), "getXP_0", []), jr.JInt(50))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    })
                        Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c39_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c39_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
                    jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                    jr.try_catch(fn() {
                        case jr.truth(jr.JBool(True)) {
                            True -&gt; {
                            jr.throw(jr.new("RuntimeException", []))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$38", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$38", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19930")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$38", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
    jr.JBool(False)
}

fn c39_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c39_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c39_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c39_jfields(this)
    this
}

fn c39_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$38",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$38",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19930", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c39_m6__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c39_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c39_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c39_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c39_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c39_jinit)],
        c39_jfields,
        c39_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$39

fn c40_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19973", jr.JStr("Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),"))
    jr.JNull
}

fn c40_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c40_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$39", "logUtil"), "putF_3", [jr.get_field(this, "CONDITION_AS_STRING_19973"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$39", "commonStrings"), "PROCESS")])
                    jr.aset(jr.get_field(jr.get_field(this, "globals"), "inputProcessorArray"), jr.get_static("MidpCanvas", "RIGHT"), jr.new_with("GD0SpecialAnimationConditionGDNodes$40", this, [], []))
                    let l_size = jr.as_i(jr.get_field(jr.call_static("InputFactory", "getInstance_0", []), "MAX"))
                    {
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                        case jr.truth(jr.ne(jr.get(l_index), jr.get_static("MidpCanvas", "RIGHT"))) {
                            True -&gt; {
                            jr.aset(jr.get_field(jr.get_field(this, "globals"), "unmappedInputProcessorArray"), jr.get(l_index), jr.new_with("GD0SpecialAnimationConditionGDNodes$41", this, [], []))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    })
                        Nil
                    }
                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19973"), jr.new("GDNode", [jr.JInt(19973)]))
    jr.JBool(True)
}

fn c40_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c40_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$39", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$39", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19973")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$39", "commonStrings"), "PROCESS"), l_e])
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c40_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c40_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c40_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c40_jfields(this)
    this
}

fn c40_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$39",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$39",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19973", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c40_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c40_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c40_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c40_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c40_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c40_jinit)],
        c40_jfields,
        c40_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$40

fn c41_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "hasPressed", jr.JBool(False))
    jr.JNull
}

fn c41_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c41_m5__processevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_game_key_event] = jargs
                            jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$40", "releasedGameInputProcessor"), "processEvent_2", [l_allbinary_layer_manager, l_game_key_event])
                            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19987")), "process_0", [])
    jr.JNull
}

fn c41_m6__processreleasedevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_game_key_event] = jargs
                            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_19987")), "processReleased_0", [])
                            jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$40", "releasedGameInputProcessor"), "processReleasedEvent_2", [l_allbinary_layer_manager, l_game_key_event])
    jr.JNull
}

fn c41_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDRGameInputProcessor", this, jargs)
    c41_jfields(this)
    this
}

fn c41_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$40",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$40",
        "GDRGameInputProcessor",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("hasPressed", jr.JBool(False))],
        [],
        [
            jr.Method("processEvent_2", ["AllBinaryLayerManager", "GameKeyEvent"], False, c41_m5__processevent), 
            jr.Method("processReleasedEvent_2", ["AllBinaryLayerManager", "GameKeyEvent"], False, c41_m6__processreleasedevent), 
            jr.Method("jinit_0", [], False, c41_jinit)],
        c41_jfields,
        c41_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$41

fn c42_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "hasPressed", jr.JBool(False))
    jr.JNull
}

fn c42_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c42_m4__processevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_game_key_event] = jargs
    jr.JNull
}

fn c42_m5__processreleasedevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_game_key_event] = jargs
    jr.JNull
}

fn c42_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_key_as_integer] = jargs
    jr.JNull
}

fn c42_m7__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_key_as_integer] = jargs
    jr.JNull
}

fn c42_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GameInputProcessor", this, jargs)
    c42_jfields(this)
    this
}

fn c42_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$41",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$41",
        "GameInputProcessor",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("hasPressed", jr.JBool(False))],
        [],
        [
            jr.Method("processEvent_2", ["AllBinaryLayerManager", "GameKeyEvent"], False, c42_m4__processevent), 
            jr.Method("processReleasedEvent_2", ["AllBinaryLayerManager", "GameKeyEvent"], False, c42_m5__processreleasedevent), 
            jr.Method("process_2", ["AllBinaryLayerManager", "Integer"], False, c42_m6__process), 
            jr.Method("processReleased_2", ["AllBinaryLayerManager", "Integer"], False, c42_m7__processreleased), 
            jr.Method("jinit_0", [], False, c42_jinit)],
        c42_jfields,
        c42_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$42

fn c43_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_19992", jr.JStr("Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,"))
    jr.JNull
}

fn c43_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c43_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_size = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList"), "size_0", []))
                        let l__ship_g_d_game_layer = jr.cell(jr.JNull)
                        let l__ship = jr.cell(jr.JNull)
                        {
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                        jr.set(l__ship_g_d_game_layer, jr.call(jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList"), "get_1", [jr.get(l_index)]))
                        jr.set(l__ship, jr.get_field(jr.get(l__ship_g_d_game_layer), "gdObject"))
                        case jr.truth(jr.lt(jr.call(jr.get(l__ship_g_d_game_layer), "getXP_0", []), jr.sub(jr.call(jr.get_field(this, "gdUtil"), "SceneWindowWidth_0", []), jr.JInt(50)))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    })
                        Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c43_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c43_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
                    jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                    jr.try_catch(fn() {
                        case jr.truth(jr.JBool(True)) {
                            True -&gt; {
                            jr.throw(jr.new("RuntimeException", []))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$42", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$42", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_19992")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$42", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
    jr.JBool(False)
}

fn c43_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c43_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c43_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c43_jfields(this)
    this
}

fn c43_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$42",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$42",
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_19992", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c43_m6__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c43_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c43_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c43_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c43_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c43_jinit)],
        c43_jfields,
        c43_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$43

fn c44_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_20035", jr.JStr("Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),"))
    jr.JNull
}

fn c44_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c44_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$43", "logUtil"), "putF_3", [jr.get_field(this, "CONDITION_AS_STRING_20035"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$43", "commonStrings"), "PROCESS")])
                    jr.aset(jr.get_field(jr.get_field(this, "globals"), "inputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM0"), jr.new_with("GD0SpecialAnimationConditionGDNodes$44", this, [], []))
                    let l_size = jr.as_i(jr.get_field(jr.call_static("InputFactory", "getInstance_0", []), "MAX"))
                    {
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                        case jr.truth(jr.ne(jr.get(l_index), jr.get_static("MidpCanvas", "KEY_NUM0"))) {
                            True -&gt; {
                            jr.aset(jr.get_field(jr.get_field(this, "globals"), "unmappedInputProcessorArray"), jr.get(l_index), jr.new_with("GD0SpecialAnimationConditionGDNodes$45", this, [], []))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    })
                        Nil
                    }
                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20035"), jr.new("GDNode", [jr.JInt(20035)]))
    jr.JBool(True)
}

fn c44_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c44_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$43", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$43", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_20035")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$43", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c44_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c44_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c44_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c44_jfields(this)
    this
}

fn c44_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$43",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$43",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_20035", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c44_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c44_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c44_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c44_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c44_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c44_jinit)],
        c44_jfields,
        c44_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$44

fn c45_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "hasPressed", jr.JBool(False))
    jr.JNull
}

fn c45_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c45_m5__processevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_game_key_event] = jargs
                            jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$44", "releasedGameInputProcessor"), "processEvent_2", [l_allbinary_layer_manager, l_game_key_event])
                            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20049")), "process_0", [])
    jr.JNull
}

fn c45_m6__processreleasedevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_game_key_event] = jargs
                            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_20049")), "processReleased_0", [])
                            jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$44", "releasedGameInputProcessor"), "processReleasedEvent_2", [l_allbinary_layer_manager, l_game_key_event])
    jr.JNull
}

fn c45_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDRGameInputProcessor", this, jargs)
    c45_jfields(this)
    this
}

fn c45_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$44",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$44",
        "GDRGameInputProcessor",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("hasPressed", jr.JBool(False))],
        [],
        [
            jr.Method("processEvent_2", ["AllBinaryLayerManager", "GameKeyEvent"], False, c45_m5__processevent), 
            jr.Method("processReleasedEvent_2", ["AllBinaryLayerManager", "GameKeyEvent"], False, c45_m6__processreleasedevent), 
            jr.Method("jinit_0", [], False, c45_jinit)],
        c45_jfields,
        c45_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$45

fn c46_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "hasPressed", jr.JBool(False))
    jr.JNull
}

fn c46_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c46_m4__processevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_game_key_event] = jargs
    jr.JNull
}

fn c46_m5__processreleasedevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_game_key_event] = jargs
    jr.JNull
}

fn c46_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_key_as_integer] = jargs
    jr.JNull
}

fn c46_m7__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_key_as_integer] = jargs
    jr.JNull
}

fn c46_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GameInputProcessor", this, jargs)
    c46_jfields(this)
    this
}

fn c46_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$45",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$45",
        "GameInputProcessor",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("hasPressed", jr.JBool(False))],
        [],
        [
            jr.Method("processEvent_2", ["AllBinaryLayerManager", "GameKeyEvent"], False, c46_m4__processevent), 
            jr.Method("processReleasedEvent_2", ["AllBinaryLayerManager", "GameKeyEvent"], False, c46_m5__processreleasedevent), 
            jr.Method("process_2", ["AllBinaryLayerManager", "Integer"], False, c46_m6__process), 
            jr.Method("processReleased_2", ["AllBinaryLayerManager", "Integer"], False, c46_m7__processreleased), 
            jr.Method("jinit_0", [], False, c46_jinit)],
        c46_jfields,
        c46_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$46

fn c47_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "groupLayerManagerListener", jr.call_static("GroupLayerManagerListener", "getInstance_0", []))
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_20054", jr.JStr("Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,"))
    jr.JNull
}

fn c47_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c47_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    let l_result = jr.call(this, "processC_0", [])
                    jr.call_super("GDNode", this, "processStatsE_0", [])
    l_result
}

fn c47_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c47_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$46", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$46", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_20054")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$46", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c47_m9__processc(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        let l_size = jr.as_i(jr.call(jr.get_field(this, "groupLayerManagerListener"), "getGroupSize_1", [jr.get_field(jr.get_field(this, "globals"), "BulletGroupInterface")]))
                        case jr.truth(jr.lt(l_size, jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
        jr.JNull
    })
}

fn c47_m10__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c47_m11__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c47_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c47_jfields(this)
    this
}

fn c47_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$46",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$46",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("groupLayerManagerListener", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_20054", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c47_m6__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c47_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c47_m8__processgd), 
            jr.Method("processC_0", [], False, c47_m9__processc), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c47_m10__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c47_m11__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c47_jinit)],
        c47_jfields,
        c47_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$47

fn c48_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_20149", jr.JStr("Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,"))
    jr.JNull
}

fn c48_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c48_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        let l_gd_game_layer_list2 = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                        let l__enemy_size3 = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "size_0", []))
                        {
                        let l__enemy_index3 = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l__enemy_index3), l__enemy_size3) }, fn() { jr.incr(fn() { jr.get(l__enemy_index3) }, fn(jv) { jr.set(l__enemy_index3, jv) }, 1, True) Nil }, fn() {
                        let l_gd_game_layer_list = jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "get_1", [jr.get(l__enemy_index3)])
                        let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.collision_loop(l_gd_game_layer_list2, l_gd_game_layer_list, fn() { jr.lt(jr.get(l_index2), jr.call(l_gd_game_layer_list2, "size_0", [])) }, fn() {
                            let l_initial_size2 = jr.as_i(jr.call(l_gd_game_layer_list2, "size_0", []))
                            let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [jr.get(l_index2)])
                            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                                let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                                case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                                    True -&gt; {
                                    case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                        True -&gt; {
                                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$47", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_20149"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$47", "commonStrings"), "PROCESS")])
                                        jr.ret(jr.get(l_result))
                                        Nil
                                    }
                                        False -&gt; Nil
                                    }
                                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(9), l_game_layer2)
                                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(25), l_game_layer)
                                    jr.set(l_result, jr.JBool(True))
                                    Nil
                                }
                                    False -&gt; Nil
                                }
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
                            case jr.truth(jr.gt(l_initial_size2, jr.call(l_gd_game_layer_list2, "size_0", []))) {
                                True -&gt; {
                                jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, -1, True)
                                Nil
                            }
                                False -&gt; Nil
                            }
                            jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True)
                            Nil
                        })
                        Nil
                    })
                        Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c48_m6__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        let l_gd_game_layer_list2 = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                        let l__enemy_size3 = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "size_0", []))
                        {
                        let l__enemy_index3 = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l__enemy_index3), l__enemy_size3) }, fn() { jr.incr(fn() { jr.get(l__enemy_index3) }, fn(jv) { jr.set(l__enemy_index3, jv) }, 1, True) Nil }, fn() {
                        let l_gd_game_layer_list = jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "get_1", [jr.get(l__enemy_index3)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>                        let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [l_index3])
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                            let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                            let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                            case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                                True -&gt; {
                                case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                    True -&gt; {
                                    jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$47", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_20149"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$47", "commonStrings"), "PROCESS")])
                                    jr.ret(jr.get(l_result))
                                    Nil
                                }
                                    False -&gt; Nil
                                }
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(9), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(25), l_game_layer)
                                jr.set(l_result, jr.JBool(True))
                                Nil
                            }
                                False -&gt; Nil
                            }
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
                        Nil
                    })
                        Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c48_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c48_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        let l_result = jr.cell(jr.JBool(False))
                        jr.try_catch(fn() {
                        let l__bullet_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                        case jr.truth(jr.eq(jr.call(l__bullet_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                            True -&gt; {
                            jr.ret(jr.JBool(False))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        let l__bullet_g_d_game_layer = jr.call(l__bullet_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                        let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                        let l_size_g25 = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "size_0", []))
                        {
                            let l_index_g25 = jr.cell(jr.as_i(jr.JInt(0)))
                            jr.for_simple(fn() { jr.lt(jr.get(l_index_g25), l_size_g25) }, fn() { jr.incr(fn() { jr.get(l_index_g25) }, fn(jv) { jr.set(l_index_g25, jv) }, 1, True) Nil }, fn() {
                            let l__enemy_g_d_game_layer_list25 = jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "get_1", [jr.get(l_index_g25)])
                            case jr.truth(jr.eq(jr.call(l__enemy_g_d_game_layer_list25, "size_0", []), jr.JInt(0))) {
                                True -&gt; {
                                jr.ret(jr.JBool(False))
                                Nil
                            }
                                False -&gt; Nil
                            }
                            let l__enemy_g_d_game_layer25 = jr.call(l__enemy_g_d_game_layer_list25, "get_1", [jr.JInt(0)])
                            let l__enemy25 = jr.get_field(l__enemy_g_d_game_layer25, "gdObject")
                            case jr.truth(jr.call(jr.call(l__enemy_g_d_game_layer25, "getCollidableInferface_0", []), "isCollision_2", [l__enemy_g_d_game_layer25, l__bullet_g_d_game_layer])) {
                                True -&gt; {
                                case jr.truth(jr.call(l__enemy_g_d_game_layer25, "isDestroyed_0", [])) {
                                    True -&gt; {
                                    jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$47", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_20149"), jr.JStr(" GD Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$47", "commonStrings"), "PROCESS")])
                                    jr.ret(jr.get(l_result))
                                    Nil
                                }
                                    False -&gt; Nil
                                }
                                jr.aset(l_game_layer_array, jr.JInt(9), l__bullet_g_d_game_layer)
                                jr.aset(l_game_layer_array, jr.JInt(25), l__enemy_g_d_game_layer25)
                                jr.set(l_result, jr.JBool(True))
                                Nil
                            }
                                False -&gt; Nil
                            }
                            Nil
                        })
                            Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$47", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$47", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_20149")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$47", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c48_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c48_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c48_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c48_jfields(this)
    this
}

fn c48_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$47",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$47",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_20149", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c48_m5__process), 
            jr.Method("processIndex_1", ["int"], False, c48_m6__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c48_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c48_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c48_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c48_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c48_jinit)],
        c48_jfields,
        c48_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$48

fn c49_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_20263", jr.JStr("Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,"))
    jr.JNull
}

fn c49_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c49_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        let l_gd_game_layer_list2 = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                        let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
                        let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.collision_loop(l_gd_game_layer_list2, l_gd_game_layer_list, fn() { jr.lt(jr.get(l_index2), jr.call(l_gd_game_layer_list2, "size_0", [])) }, fn() {
                        let l_initial_size2 = jr.as_i(jr.call(l_gd_game_layer_list2, "size_0", []))
                        let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [jr.get(l_index2)])
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                            let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>                            let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                            case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                                True -&gt; {
                                case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                    True -&gt; {
                                    jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$48", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_20263"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$48", "commonStrings"), "PROCESS")])
                                    jr.ret(jr.get(l_result))
                                    Nil
                                }
                                    False -&gt; Nil
                                }
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(9), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(41), l_game_layer)
                                jr.set(l_result, jr.JBool(True))
                                Nil
                            }
                                False -&gt; Nil
                            }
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
                        case jr.truth(jr.gt(l_initial_size2, jr.call(l_gd_game_layer_list2, "size_0", []))) {
                            True -&gt; {
                            jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, -1, True)
                            Nil
                        }
                            False -&gt; Nil
                        }
                        jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True)
                        Nil
                    })
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c49_m6__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        let l_gd_game_layer_list2 = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                        let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
                        let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [l_index3])
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                        let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                        let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                        case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                            True -&gt; {
                            case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                True -&gt; {
                                jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$48", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_20263"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$48", "commonStrings"), "PROCESS")])
                                jr.ret(jr.get(l_result))
                                Nil
                            }
                                False -&gt; Nil
                            }
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(9), l_game_layer2)
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(41), l_game_layer)
                            jr.set(l_result, jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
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
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c49_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c49_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        let l_result = jr.cell(jr.JBool(False))
                        jr.try_catch(fn() {
                        let l__bullet_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                        case jr.truth(jr.eq(jr.call(l__bullet_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                            True -&gt; {
                            jr.ret(jr.JBool(False))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        let l__bullet_g_d_game_layer = jr.call(l__bullet_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                        let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                        let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
                        case jr.truth(jr.eq(jr.call(l__bomb_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                            True -&gt; {
                            jr.ret(jr.JBool(False))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        let l__bomb_g_d_game_layer25 = jr.call(l__bomb_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                        let l__bomb25 = jr.get_field(l__bomb_g_d_game_layer25, "gdObject")
                        case jr.truth(jr.call(jr.call(l__bomb_g_d_game_layer25, "getCollidableInferface_0", []), "isCollision_2", [l__bomb_g_d_game_layer25, l__bullet_g_d_game_layer])) {
                            True -&gt; {
                            case jr.truth(jr.call(l__bomb_g_d_game_layer25, "isDestroyed_0", [])) {
                                True -&gt; {
                                jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$48", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_20263"), jr.JStr(" GD Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$48", "commonStrings"), "PROCESS")])
                                jr.ret(jr.get(l_result))
                                Nil
                            }
                                False -&gt; Nil
                            }
                            jr.aset(l_game_layer_array, jr.JInt(9), l__bullet_g_d_game_layer)
                            jr.aset(l_game_layer_array, jr.JInt(41), l__bomb_g_d_game_layer25)
                            jr.set(l_result, jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$48", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$48", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_20263")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$48", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c49_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c49_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c49_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c49_jfields(this)
    this
}

fn c49_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$48",
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$48",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_20263", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c49_m5__process), 
            jr.Method("processIndex_1", ["int"], False, c49_m6__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c49_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c49_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c49_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c49_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c49_jinit)],
        c49_jfields,
        c49_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$49

fn c50_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_20359", jr.JStr("Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,"))
    jr.JNull
}

fn c50_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c50_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        let l_gd_game_layer_list2 = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                        let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList")
                        let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.collision_loop(l_gd_game_layer_list2, l_gd_game_layer_list, fn() { jr.lt(jr.get(l_index2), jr.call(l_gd_game_layer_list2, "size_0", [])) }, fn() {
                        let l_initial_size2 = jr.as_i(jr.call(l_gd_game_layer_list2, "size_0", []))
                        let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [jr.get(l_index2)])
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                            let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                            let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                            case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                                True -&gt; {
                                case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                    True -&gt; {
                                    jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$49", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_20359"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$49", "commonStrings"), "PROCESS")])
                                    jr.ret(jr.get(l_result))
                                    Nil
                                }
                                    False -&gt; Nil
                                }
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(9), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(44), l_game_layer)
                                jr.set(l_result, jr.JBool(True))
                                Nil
                            }
                                False -&gt; Nil
                            }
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
                        case jr.truth(jr.gt(l_initial_size2, jr.call(l_gd_game_layer_list2, "size_0", []))) {
                            True -&gt; {
                            jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, -1, True)
                            Nil
                        }
                            False -&gt; Nil
                        }
                        jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True)
                        Nil
                    })
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c50_m6__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        let l_gd_game_layer_list2 = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                        let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList")
                        let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [l_index3])
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                        let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                        let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                        case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                            True -&gt; {
                            case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                True -&gt; {
                                jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$49", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_20359"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$49", "commonStrings"), "PROCESS")])
                                jr.ret(jr.get(l_result))
                                Nil
                            }
                                False -&gt; Nil
                            }
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(9), l_game_layer2)
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(44), l_game_layer)
                            jr.set(l_result, jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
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
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c50_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c50_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        let l_result = jr.cell(jr.JBool(False))
                        jr.try_catch(fn() {
                        let l__bullet_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                        case jr.truth(jr.eq(jr.call(l__bullet_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                            True -&gt; {
                            jr.ret(jr.JBool(False))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        let l__bullet_g_d_game_layer = jr.call(l__bullet_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                        let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                        let l__base_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList")
                        case jr.truth(jr.eq(jr.call(l__base_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                            True -&gt; {
                            jr.ret(jr.JBool(False))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        let l__base_g_d_game_layer25 = jr.call(l__base_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                        let l__base25 = jr.get_field(l__base_g_d_game_layer25, "gdObject")
                        case jr.truth(jr.call(jr.call(l__base_g_d_game_layer25, "getCollidableInferface_0", []), "isCollision_2", [l__base_g_d_game_layer25, l__bullet_g_d_game_layer])) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>                            True -&gt; {
                            case jr.truth(jr.call(l__base_g_d_game_layer25, "isDestroyed_0", [])) {
                                True -&gt; {
                                jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$49", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_20359"), jr.JStr(" GD Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$49", "commonStrings"), "PROCESS")])
                                jr.ret(jr.get(l_result))
                                Nil
                            }
                                False -&gt; Nil
                            }
                            jr.aset(l_game_layer_array, jr.JInt(9), l__bullet_g_d_game_layer)
                            jr.aset(l_game_layer_array, jr.JInt(44), l__base_g_d_game_layer25)
                            jr.set(l_result, jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$49", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$49", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_20359")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$49", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c50_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c50_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c50_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c50_jfields(this)
    this
}

fn c50_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$49",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$49",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_20359", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c50_m5__process), 
            jr.Method("processIndex_1", ["int"], False, c50_m6__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c50_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c50_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c50_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c50_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c50_jinit)],
        c50_jfields,
        c50_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$50

fn c51_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_20460", jr.JStr("Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),"))
    jr.JNull
}

fn c51_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c51_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    jr.call_super("GDNode", this, "processStatsE_0", [])
    jr.JBool(False)
}

fn c51_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c51_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        let l__bullet_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(9))
                        let l__bullet = jr.get_field(l__bullet_g_d_game_layer, "gdObject")
                        case jr.truth(jr.lt(jr.call(l__bullet_g_d_game_layer, "getYP_0", []), jr.neg(jr.call(l__bullet, "Height_1", [jr.JNull])))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$50", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$50", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_20460")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$50", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c51_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c51_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c51_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c51_jfields(this)
    this
}

fn c51_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$50",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$50",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_20460", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c51_m6__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c51_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c51_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c51_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c51_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c51_jinit)],
        c51_jfields,
        c51_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$51

fn c52_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_20548", jr.JStr("Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),"))
    jr.JNull
}

fn c52_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c52_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    jr.call_super("GDNode", this, "processStatsE_0", [])
    jr.JBool(False)
}

fn c52_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c52_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        let l__bomb_g_d_game_layer = jr.aget(l_game_layer_array, jr.JInt(16))
                        let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                        case jr.truth(jr.gt(jr.call(l__bomb_g_d_game_layer, "getYP_0", []), jr.call(jr.get_field(this, "gdUtil"), "SceneWindowHeight_0", []))) {
                            True -&gt; {
                            jr.ret(jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$51", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$51", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_20548")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$51", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c52_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>    jr.JNull
}

fn c52_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c52_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c52_jfields(this)
    this
}

fn c52_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$51",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$51",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_20548", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c52_m6__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c52_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c52_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c52_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c52_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c52_jinit)],
        c52_jfields,
        c52_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$52

fn c53_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_20608", jr.JStr("Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,"))
    jr.JNull
}

fn c53_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c53_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        let l_gd_game_layer_list2 = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
                        let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList")
                        let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.collision_loop(l_gd_game_layer_list2, l_gd_game_layer_list, fn() { jr.lt(jr.get(l_index2), jr.call(l_gd_game_layer_list2, "size_0", [])) }, fn() {
                        let l_initial_size2 = jr.as_i(jr.call(l_gd_game_layer_list2, "size_0", []))
                        let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [jr.get(l_index2)])
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                            let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                            let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                            case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                                True -&gt; {
                                case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                    True -&gt; {
                                    jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$52", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_20608"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$52", "commonStrings"), "PROCESS")])
                                    jr.ret(jr.get(l_result))
                                    Nil
                                }
                                    False -&gt; Nil
                                }
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(16), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(44), l_game_layer)
                                jr.set(l_result, jr.JBool(True))
                                Nil
                            }
                                False -&gt; Nil
                            }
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
                        case jr.truth(jr.gt(l_initial_size2, jr.call(l_gd_game_layer_list2, "size_0", []))) {
                            True -&gt; {
                            jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, -1, True)
                            Nil
                        }
                            False -&gt; Nil
                        }
                        jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True)
                        Nil
                    })
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c53_m6__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        let l_gd_game_layer_list2 = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
                        let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList")
                        let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [l_index3])
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                        let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                        let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                        case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                            True -&gt; {
                            case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                True -&gt; {
                                jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$52", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_20608"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$52", "commonStrings"), "PROCESS")])
                                jr.ret(jr.get(l_result))
                                Nil
                            }
                                False -&gt; Nil
                            }
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(16), l_game_layer2)
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(44), l_game_layer)
                            jr.set(l_result, jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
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
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c53_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c53_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        let l_result = jr.cell(jr.JBool(False))
                        jr.try_catch(fn() {
                        let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
                        case jr.truth(jr.eq(jr.call(l__bomb_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                            True -&gt; {
                            jr.ret(jr.JBool(False))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        let l__bomb_g_d_game_layer = jr.call(l__bomb_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                        let l__bomb = jr.get_field(l__bomb_g_d_game_layer, "gdObject")
                        let l__base_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList")
                        case jr.truth(jr.eq(jr.call(l__base_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                            True -&gt; {
                            jr.ret(jr.JBool(False))
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>                            Nil
                        }
                            False -&gt; Nil
                        }
                        let l__base_g_d_game_layer25 = jr.call(l__base_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                        let l__base25 = jr.get_field(l__base_g_d_game_layer25, "gdObject")
                        case jr.truth(jr.call(jr.call(l__base_g_d_game_layer25, "getCollidableInferface_0", []), "isCollision_2", [l__base_g_d_game_layer25, l__bomb_g_d_game_layer])) {
                            True -&gt; {
                            case jr.truth(jr.call(l__base_g_d_game_layer25, "isDestroyed_0", [])) {
                                True -&gt; {
                                jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$52", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_20608"), jr.JStr(" GD Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$52", "commonStrings"), "PROCESS")])
                                jr.ret(jr.get(l_result))
                                Nil
                            }
                                False -&gt; Nil
                            }
                            jr.aset(l_game_layer_array, jr.JInt(16), l__bomb_g_d_game_layer)
                            jr.aset(l_game_layer_array, jr.JInt(44), l__base_g_d_game_layer25)
                            jr.set(l_result, jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$52", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$52", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_20608")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$52", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c53_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c53_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c53_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c53_jfields(this)
    this
}

fn c53_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$52",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$52",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_20608", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c53_m5__process), 
            jr.Method("processIndex_1", ["int"], False, c53_m6__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c53_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c53_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c53_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c53_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c53_jinit)],
        c53_jfields,
        c53_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$53

fn c54_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gameTickTimeDelayHelper", jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "resources", jr.call_static("GD0SpecialAnimationGDResources", "getInstance_0", []))
    jr.set_field(this, "EVENT_AS_STRING_20722", jr.JStr("Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable="))
    jr.set_field(this, "CONDITION_AS_STRING_20727", jr.JStr("Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,"))
    jr.JNull
}

fn c54_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c54_m8__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        jr.set_field(jr.get_field(jr.get_field(this, "globals"), "UFOTimerTimeDelayHelper"), "delay", jr.mul(jr.JInt(1000), jr.JInt(15)))
                        case jr.truth(jr.call(jr.get_field(jr.get_field(this, "globals"), "UFOTimerTimeDelayHelper"), "isTime_1", [jr.get_field(jr.get_field(this, "gameTickTimeDelayHelper"), "startTime")])) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
        jr.JNull
    })
}

fn c54_m9__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c54_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$53", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$53", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_20727")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$53", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c54_m11__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c54_m12__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c54_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c54_jfields(this)
    this
}

fn c54_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$53",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$53",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("resources", jr.JNull), #("EVENT_AS_STRING_20722", jr.JNull), #("CONDITION_AS_STRING_20727", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c54_m8__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c54_m9__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c54_m10__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c54_m11__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c54_m12__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c54_jinit)],
        c54_jfields,
        c54_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$54

fn c55_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "groupLayerManagerListener", jr.call_static("GroupLayerManagerListener", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_20749", jr.JStr("Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,"))
    jr.JNull
}

fn c55_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c55_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    let l_result = jr.call(this, "processC_0", [])
                    jr.call_super("GDNode", this, "processStatsE_0", [])
    l_result
}

fn c55_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c55_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$54", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$54", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_20749")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$54", "commonStrings"), "PROCESS"), l_e])
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c55_m9__processc(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        let l_size = jr.as_i(jr.call(jr.get_field(this, "groupLayerManagerListener"), "getGroupSize_1", [jr.get_field(jr.get_field(this, "globals"), "UFOGroupInterface")]))
                        case jr.truth(jr.lt(l_size, jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
        jr.JNull
    })
}

fn c55_m10__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c55_m11__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c55_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c55_jfields(this)
    this
}

fn c55_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$54",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$54",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("groupLayerManagerListener", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_20749", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c55_m6__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c55_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c55_m8__processgd), 
            jr.Method("processC_0", [], False, c55_m9__processc), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c55_m10__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c55_m11__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c55_jinit)],
        c55_jfields,
        c55_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$55

fn c56_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "CONDITION_AS_STRING_20833", jr.JStr("Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,"))
    jr.JNull
}

fn c56_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c56_m2__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
    jr.JBool(True)
}

fn c56_m3__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c56_m4__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$55", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$55", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_20833")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$55", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c56_m5__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c56_m6__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c56_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c56_jfields(this)
    this
}

fn c56_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$55",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$55",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("CONDITION_AS_STRING_20833", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c56_m2__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c56_m3__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c56_m4__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c56_m5__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c56_m6__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c56_jinit)],
        c56_jfields,
        c56_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$56

fn c57_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_20882", jr.JStr("Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,"))
    jr.JNull
}

fn c57_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c57_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        let l_gd_game_layer_list2 = jr.get_field(jr.get_field(this, "globals"), "UFOGDGameLayerList")
                        let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                        let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.collision_loop(l_gd_game_layer_list2, l_gd_game_layer_list, fn() { jr.lt(jr.get(l_index2), jr.call(l_gd_game_layer_list2, "size_0", [])) }, fn() {
                        let l_initial_size2 = jr.as_i(jr.call(l_gd_game_layer_list2, "size_0", []))
                        let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [jr.get(l_index2)])
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                            let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                            let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                            case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                                True -&gt; {
                                case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                    True -&gt; {
                                    jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$56", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_20882"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$56", "commonStrings"), "PROCESS")])
                                    jr.ret(jr.get(l_result))
                                    Nil
                                }
                                    False -&gt; Nil
                                }
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(15), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(34), l_game_layer)
                                jr.set(l_result, jr.JBool(True))
                                Nil
                            }
                                False -&gt; Nil
                            }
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
                        case jr.truth(jr.gt(l_initial_size2, jr.call(l_gd_game_layer_list2, "size_0", []))) {
                            True -&gt; {
                            jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, -1, True)
                            Nil
                        }
                            False -&gt; Nil
                        }
                        jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True)
                        Nil
                    })
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c57_m6__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>                        let l_result = jr.cell(jr.JBool(False))
                        let l_gd_game_layer_list2 = jr.get_field(jr.get_field(this, "globals"), "UFOGDGameLayerList")
                        let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                        let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [l_index3])
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                        let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                        let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                        case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                            True -&gt; {
                            case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                True -&gt; {
                                jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$56", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_20882"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$56", "commonStrings"), "PROCESS")])
                                jr.ret(jr.get(l_result))
                                Nil
                            }
                                False -&gt; Nil
                            }
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(15), l_game_layer2)
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(34), l_game_layer)
                            jr.set(l_result, jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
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
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c57_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c57_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        let l_result = jr.cell(jr.JBool(False))
                        jr.try_catch(fn() {
                        let l__bullet_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList")
                        case jr.truth(jr.eq(jr.call(l__bullet_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                            True -&gt; {
                            jr.ret(jr.JBool(False))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        let l__bullet_g_d_game_layer25 = jr.call(l__bullet_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                        let l__bullet25 = jr.get_field(l__bullet_g_d_game_layer25, "gdObject")
                        let l__u_f_o_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "UFOGDGameLayerList")
                        case jr.truth(jr.eq(jr.call(l__u_f_o_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                            True -&gt; {
                            jr.ret(jr.JBool(False))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        let l__u_f_o_g_d_game_layer = jr.call(l__u_f_o_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                        let l__u_f_o = jr.get_field(l__u_f_o_g_d_game_layer, "gdObject")
                        case jr.truth(jr.call(jr.call(l__bullet_g_d_game_layer25, "getCollidableInferface_0", []), "isCollision_2", [l__bullet_g_d_game_layer25, l__u_f_o_g_d_game_layer])) {
                            True -&gt; {
                            case jr.truth(jr.call(l__bullet_g_d_game_layer25, "isDestroyed_0", [])) {
                                True -&gt; {
                                jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$56", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_20882"), jr.JStr(" GD Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$56", "commonStrings"), "PROCESS")])
                                jr.ret(jr.get(l_result))
                                Nil
                            }
                                False -&gt; Nil
                            }
                            jr.aset(l_game_layer_array, jr.JInt(15), l__u_f_o_g_d_game_layer)
                            jr.aset(l_game_layer_array, jr.JInt(34), l__bullet_g_d_game_layer25)
                            jr.set(l_result, jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$56", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$56", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_20882")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$56", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c57_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c57_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c57_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c57_jfields(this)
    this
}

fn c57_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$56",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$56",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_20882", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c57_m5__process), 
            jr.Method("processIndex_1", ["int"], False, c57_m6__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c57_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c57_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c57_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c57_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c57_jinit)],
        c57_jfields,
        c57_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$57

fn c58_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "groupLayerManagerListener", jr.call_static("GroupLayerManagerListener", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_21019", jr.JStr("Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,"))
    jr.JNull
}

fn c58_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c58_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    let l_result = jr.call(this, "processC_0", [])
                    jr.call_super("GDNode", this, "processStatsE_0", [])
    l_result
}

fn c58_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c58_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$57", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$57", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_21019")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$57", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c58_m9__processc(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>    jr.method(fn() {
                        let l_size = jr.as_i(jr.call(jr.get_field(this, "groupLayerManagerListener"), "getGroupSize_1", [jr.get_field(jr.get_field(this, "globals"), "EnemyGroupInterface")]))
                        case jr.truth(jr.eq(l_size, jr.JInt(0))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
        jr.JNull
    })
}

fn c58_m10__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c58_m11__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c58_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c58_jfields(this)
    this
}

fn c58_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$57",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$57",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("groupLayerManagerListener", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_21019", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c58_m6__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c58_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c58_m8__processgd), 
            jr.Method("processC_0", [], False, c58_m9__processc), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c58_m10__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c58_m11__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c58_jinit)],
        c58_jfields,
        c58_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$58

fn c59_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_21177", jr.JStr("Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters="))
    jr.JNull
}

fn c59_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c59_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21179")), "process_0", [])) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        case jr.truth(jr.get(l_result)) {
                        True -&gt; {
                        jr.call(this, "processSub_0", [])
                        jr.ret(jr.get(l_result))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21198")), "process_0", [])) {
                        True -&gt; {
                        jr.set(l_result, jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        case jr.truth(jr.get(l_result)) {
                        True -&gt; {
                        jr.call(this, "processSub_0", [])
                        jr.ret(jr.get(l_result))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c59_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
                        case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21179")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                        True -&gt; {
                        jr.call(this, "processMotionSub_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21198")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])) {
                        True -&gt; {
                        jr.call(this, "processMotionSub_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c59_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21179")), "processGD_1", [l_game_layer_array])) {
                        True -&gt; {
                        jr.call(this, "processArraySub_1", [l_game_layer_array])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        case jr.truth(jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21198")), "processGD_1", [l_game_layer_array])) {
                        True -&gt; {
                        jr.call(this, "processArraySub_1", [l_game_layer_array])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c59_m8__processsub(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21224")), "process_0", [])
    jr.JNull
}

fn c59_m9__processmotionsub(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21224")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
    jr.JNull
}

fn c59_m10__processarraysub(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_21224")), "processGD_1", [l_game_layer_array])
    jr.JNull
}

fn c59_m11__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c59_m12__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c59_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c59_jfields(this)
    this
}

fn c59_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$58",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$58",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_21177", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c59_m5__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c59_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c59_m7__processgd), 
            jr.Method("processSub_0", [], False, c59_m8__processsub), 
            jr.Method("processMotionSub_2", ["MotionGestureEvent", "MotionGestureInput"], False, c59_m9__processmotionsub), 
            jr.Method("processArraySub_1", ["GDGameLayerArr"], False, c59_m10__processarraysub), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c59_m11__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c59_m12__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c59_jinit)],
        c59_jfields,
        c59_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$59

fn c60_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_21179", jr.JStr("Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,"))
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>    jr.JNull
}

fn c60_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c60_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        let l_gd_game_layer_list2 = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                        let l__enemy_size3 = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "size_0", []))
                        {
                        let l__enemy_index3 = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l__enemy_index3), l__enemy_size3) }, fn() { jr.incr(fn() { jr.get(l__enemy_index3) }, fn(jv) { jr.set(l__enemy_index3, jv) }, 1, True) Nil }, fn() {
                        let l_gd_game_layer_list = jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "get_1", [jr.get(l__enemy_index3)])
                        let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.collision_loop(l_gd_game_layer_list2, l_gd_game_layer_list, fn() { jr.lt(jr.get(l_index2), jr.call(l_gd_game_layer_list2, "size_0", [])) }, fn() {
                            let l_initial_size2 = jr.as_i(jr.call(l_gd_game_layer_list2, "size_0", []))
                            let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [jr.get(l_index2)])
                            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                                let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                                let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                                case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                                    True -&gt; {
                                    case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                        True -&gt; {
                                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$59", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_21179"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$59", "commonStrings"), "PROCESS")])
                                        jr.ret(jr.get(l_result))
                                        Nil
                                    }
                                        False -&gt; Nil
                                    }
                                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(7), l_game_layer2)
                                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(25), l_game_layer)
                                    jr.set(l_result, jr.JBool(True))
                                    Nil
                                }
                                    False -&gt; Nil
                                }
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
                            case jr.truth(jr.gt(l_initial_size2, jr.call(l_gd_game_layer_list2, "size_0", []))) {
                                True -&gt; {
                                jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, -1, True)
                                Nil
                            }
                                False -&gt; Nil
                            }
                            jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True)
                            Nil
                        })
                        Nil
                    })
                        Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c60_m6__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        let l_gd_game_layer_list2 = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                        let l__enemy_size3 = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "size_0", []))
                        {
                        let l__enemy_index3 = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l__enemy_index3), l__enemy_size3) }, fn() { jr.incr(fn() { jr.get(l__enemy_index3) }, fn(jv) { jr.set(l__enemy_index3, jv) }, 1, True) Nil }, fn() {
                        let l_gd_game_layer_list = jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "get_1", [jr.get(l__enemy_index3)])
                        let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [l_index3])
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                            let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                            let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                            case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                                True -&gt; {
                                case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                    True -&gt; {
                                    jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$59", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_21179"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$59", "commonStrings"), "PROCESS")])
                                    jr.ret(jr.get(l_result))
                                    Nil
                                }
                                    False -&gt; Nil
                                }
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(7), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(25), l_game_layer)
                                jr.set(l_result, jr.JBool(True))
                                Nil
                            }
                                False -&gt; Nil
                            }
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
                        Nil
                    })
                        Nil
                    }
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c60_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c60_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        let l_result = jr.cell(jr.JBool(False))
                        jr.try_catch(fn() {
                        let l__ship_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                        case jr.truth(jr.eq(jr.call(l__ship_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                            True -&gt; {
                            jr.ret(jr.JBool(False))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        let l__ship_g_d_game_layer = jr.call(l__ship_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                        let l__ship = jr.get_field(l__ship_g_d_game_layer, "gdObject")
                        let l_size_g25 = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "size_0", []))
                        {
                            let l_index_g25 = jr.cell(jr.as_i(jr.JInt(0)))
                            jr.for_simple(fn() { jr.lt(jr.get(l_index_g25), l_size_g25) }, fn() { jr.incr(fn() { jr.get(l_index_g25) }, fn(jv) { jr.set(l_index_g25, jv) }, 1, True) Nil }, fn() {
                            let l__enemy_g_d_game_layer_list25 = jr.call(jr.get_field(jr.get_field(this, "globals"), "EnemyGDGameLayerListOfList"), "get_1", [jr.get(l_index_g25)])
                            case jr.truth(jr.eq(jr.call(l__enemy_g_d_game_layer_list25, "size_0", []), jr.JInt(0))) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>                                True -&gt; {
                                jr.ret(jr.JBool(False))
                                Nil
                            }
                                False -&gt; Nil
                            }
                            let l__enemy_g_d_game_layer25 = jr.call(l__enemy_g_d_game_layer_list25, "get_1", [jr.JInt(0)])
                            let l__enemy25 = jr.get_field(l__enemy_g_d_game_layer25, "gdObject")
                            case jr.truth(jr.call(jr.call(l__enemy_g_d_game_layer25, "getCollidableInferface_0", []), "isCollision_2", [l__enemy_g_d_game_layer25, l__ship_g_d_game_layer])) {
                                True -&gt; {
                                case jr.truth(jr.call(l__enemy_g_d_game_layer25, "isDestroyed_0", [])) {
                                    True -&gt; {
                                    jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$59", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_21179"), jr.JStr(" GD Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$59", "commonStrings"), "PROCESS")])
                                    jr.ret(jr.get(l_result))
                                    Nil
                                }
                                    False -&gt; Nil
                                }
                                jr.aset(l_game_layer_array, jr.JInt(7), l__ship_g_d_game_layer)
                                jr.aset(l_game_layer_array, jr.JInt(25), l__enemy_g_d_game_layer25)
                                jr.set(l_result, jr.JBool(True))
                                Nil
                            }
                                False -&gt; Nil
                            }
                            Nil
                        })
                            Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$59", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$59", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_21179")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$59", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c60_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c60_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c60_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c60_jfields(this)
    this
}

fn c60_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$59",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$59",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_21179", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c60_m5__process), 
            jr.Method("processIndex_1", ["int"], False, c60_m6__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c60_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c60_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c60_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c60_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c60_jinit)],
        c60_jfields,
        c60_jclinit,
    )
}

// class GD0SpecialAnimationConditionGDNodes$60

fn c61_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_21198", jr.JStr("Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,"))
    jr.JNull
}

fn c61_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c61_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        let l_gd_game_layer_list2 = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                        let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
                        let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.collision_loop(l_gd_game_layer_list2, l_gd_game_layer_list, fn() { jr.lt(jr.get(l_index2), jr.call(l_gd_game_layer_list2, "size_0", [])) }, fn() {
                        let l_initial_size2 = jr.as_i(jr.call(l_gd_game_layer_list2, "size_0", []))
                        let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [jr.get(l_index2)])
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                            let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                            let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                            case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                                True -&gt; {
                                case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                    True -&gt; {
                                    jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$60", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_21198"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$60", "commonStrings"), "PROCESS")])
                                    jr.ret(jr.get(l_result))
                                    Nil
                                }
                                    False -&gt; Nil
                                }
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(7), l_game_layer2)
                                jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(41), l_game_layer)
                                jr.set(l_result, jr.JBool(True))
                                Nil
                            }
                                False -&gt; Nil
                            }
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
                        case jr.truth(jr.gt(l_initial_size2, jr.call(l_gd_game_layer_list2, "size_0", []))) {
                            True -&gt; {
                            jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, -1, True)
                            Nil
                        }
                            False -&gt; Nil
                        }
                        jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True)
                        Nil
                    })
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c61_m6__processindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index3] = jargs
    let l_index3 = jr.as_i(l_index3)
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        let l_result = jr.cell(jr.JBool(False))
                        let l_gd_game_layer_list2 = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                        let l_gd_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
                        let l_game_layer2 = jr.call(l_gd_game_layer_list2, "get_1", [l_index3])
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_gd_game_layer_list, "size_0", [])) }, fn() {
                        let l_initial_size = jr.as_i(jr.call(l_gd_game_layer_list, "size_0", []))
                        let l_game_layer = jr.call(l_gd_game_layer_list, "get_1", [jr.get(l_index)])
                        case jr.truth(jr.call(jr.call(l_game_layer2, "getCollidableInferface_0", []), "isCollision_2", [l_game_layer2, l_game_layer])) {
                            True -&gt; {
                            case jr.truth(jr.call(l_game_layer2, "isDestroyed_0", [])) {
                                True -&gt; {
                                jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$60", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_21198"), jr.JStr(" Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$60", "commonStrings"), "PROCESS")])
                                jr.ret(jr.get(l_result))
                                Nil
                            }
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>                                False -&gt; Nil
                            }
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(0), l_game_layer2)
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(1), l_game_layer)
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(7), l_game_layer2)
                            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "tempGameLayerArray"), jr.JInt(41), l_game_layer)
                            jr.set(l_result, jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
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
                        jr.call_super("GDNode", this, "processStatsE_0", [])
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c61_m7__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c61_m8__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        let l_result = jr.cell(jr.JBool(False))
                        jr.try_catch(fn() {
                        let l__ship_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList")
                        case jr.truth(jr.eq(jr.call(l__ship_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                            True -&gt; {
                            jr.ret(jr.JBool(False))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        let l__ship_g_d_game_layer = jr.call(l__ship_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                        let l__ship = jr.get_field(l__ship_g_d_game_layer, "gdObject")
                        let l__bomb_g_d_game_layer_list = jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList")
                        case jr.truth(jr.eq(jr.call(l__bomb_g_d_game_layer_list, "size_0", []), jr.JInt(0))) {
                            True -&gt; {
                            jr.ret(jr.JBool(False))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        let l__bomb_g_d_game_layer25 = jr.call(l__bomb_g_d_game_layer_list, "get_1", [jr.JInt(0)])
                        let l__bomb25 = jr.get_field(l__bomb_g_d_game_layer25, "gdObject")
                        case jr.truth(jr.call(jr.call(l__bomb_g_d_game_layer25, "getCollidableInferface_0", []), "isCollision_2", [l__bomb_g_d_game_layer25, l__ship_g_d_game_layer])) {
                            True -&gt; {
                            case jr.truth(jr.call(l__bomb_g_d_game_layer25, "isDestroyed_0", [])) {
                                True -&gt; {
                                jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$60", "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "CONDITION_AS_STRING_21198"), jr.JStr(" GD Collision not allowed is already destroyed")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$60", "commonStrings"), "PROCESS")])
                                jr.ret(jr.get(l_result))
                                Nil
                            }
                                False -&gt; Nil
                            }
                            jr.aset(l_game_layer_array, jr.JInt(7), l__ship_g_d_game_layer)
                            jr.aset(l_game_layer_array, jr.JInt(41), l__bomb_g_d_game_layer25)
                            jr.set(l_result, jr.JBool(True))
                            Nil
                        }
                            False -&gt; Nil
                        }
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$60", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$60", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_21198")), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationConditionGDNodes$60", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.get(l_result))
        jr.JNull
    })
}

fn c61_m9__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c61_m10__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c61_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c61_jfields(this)
    this
}

fn c61_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationConditionGDNodes$60",
        "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$60",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_21198", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c61_m5__process), 
            jr.Method("processIndex_1", ["int"], False, c61_m6__processindex), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c61_m7__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c61_m8__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c61_m9__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c61_m10__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c61_jinit)],
        c61_jfields,
        c61_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class()]
}

// class GD1SpecialAnimationConditionGDNodes

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "EMPTY_STRING", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "touchScreenFactory", jr.call_static("TouchScreenFactory", "getInstance_0", []))
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.set_field(this, "rectangleCollisionUtil", jr.call_static("RectangleCollisionUtil", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "groupLayerManagerListener", jr.call_static("GroupLayerManagerListener", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "gdNodes", jr.call(jr.call_static("GDNodeUtil", "getInstance_0", []), "getOrCreateInstance_1", [jr.JInt(1)]))
    jr.set_field(this, "objectStrings", jr.call_static("GDObjectStrings", "getInstance_0", []))
    jr.set_field(this, "gdNodeStatsFactory", jr.call_static("GDNodeStatsFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickTimeDelayHelper", jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "gdBehaviorUtil", jr.call_static("GDBehaviorUtil", "getInstance_0", []))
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
    jr.set_static("GD1SpecialAnimationConditionGDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1SpecialAnimationConditionGDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD1SpecialAnimationConditionGDNodes", "instance", jr.new("GD1SpecialAnimationConditionGDNodes", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD1SpecialAnimationConditionGDNodes", "instance")
}

fn c1_jinit26(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
            let l__n_o_d_e__22255 = jr.new_with("GD1SpecialAnimationConditionGDNodes$1", this, [], [jr.JInt(22255)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22255")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22255")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22255"), l__n_o_d_e__22255)
            let l__n_o_d_e__22392 = jr.new_with("GD1SpecialAnimationConditionGDNodes$2", this, [], [jr.JInt(22392)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22392")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22392")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22392"), l__n_o_d_e__22392)
            let l__n_o_d_e__22429 = jr.new_with("GD1SpecialAnimationConditionGDNodes$3", this, [], [jr.JInt(22429)])
            case jr.truth(jr.ne(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22429")), jr.JNull)) {
                True -&gt; {
                jr.throw(jr.new("RuntimeException", [jr.JStr("22429")]))
                Nil
            }
                False -&gt; Nil
            }
            jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22429"), l__n_o_d_e__22429)
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1SpecialAnimationConditionGDNodes",
        "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes",
        "SpecialAnimation",
        [],
        False,
        [#("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("stringUtil", jr.JNull), #("EMPTY_STRING", jr.JNull), #("touchScreenFactory", jr.JNull), #("touchMotionGestureFactory", jr.JNull), #("rectangleCollisionUtil", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("groupLayerManagerListener", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdNodes", jr.JNull), #("objectStrings", jr.JNull), #("gdNodeStatsFactory", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull), #("imageResources", jr.JNull), #("resources", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit26)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD1SpecialAnimationConditionGDNodes$1

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_22255", jr.JStr("Condition nodeId=N87791 - 22255 type=DepartScene parameters=,"))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m3__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processStats_0", [])
                        case jr.truth(jr.get_field(jr.get_field(this, "gameGlobalsFactory"), "newCanvas")) {
                        True -&gt; {
                        jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$1", "logUtil"), "putF_3", [jr.get_field(this, "CONDITION_AS_STRING_22255"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$1", "commonStrings"), "PROCESS")])
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c2_m4__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c2_m5__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$1", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$1", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_22255")), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$1", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c2_m6__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>    jr.JNull
}

fn c2_m7__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GD1SpecialAnimationConditionGDNodes$1",
        "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$1",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("CONDITION_AS_STRING_22255", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c2_m3__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c2_m4__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c2_m5__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c2_m6__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c2_m7__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD1SpecialAnimationConditionGDNodes$2

fn c3_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_22392", jr.JStr("Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,"))
    jr.set_field(this, "released", jr.JBool(True))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c3_m6__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22406")), "process_0", [])
    jr.JBool(True)
}

fn c3_m8__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
                        case jr.truth(jr.eq(jr.call(l_motion_gesture_event, "getMotionGesture_0", []), jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "RELEASED"))) {
                        True -&gt; {
                        jr.set_field(this, "released", jr.JBool(True))
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        case jr.truth(jr.eq(jr.call(l_motion_gesture_event, "getMotionGesture_0", []), jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "PRESSED"))) {
                        True -&gt; {
                        jr.set_field(this, "released", jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        case jr.truth(jr.get_field(this, "released")) {
                        True -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                        False -&gt; Nil
                    }
                        jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22406")), "processMotion_2", [l_motion_gesture_event, l_last_motion_gesture_input])
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c3_m9__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_inherited(this, "GD1SpecialAnimationConditionGDNodes$2", "processReleasedStats_0", [])
                    jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22406")), "processReleased_0", [])
    jr.JBool(True)
}

fn c3_m10__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$2", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$2", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_22392")), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$2", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c3_m11__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c3_m12__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c3_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c3_jfields(this)
    this
}

fn c3_class() -&gt; jr.Class {
    jr.Class(
        "GD1SpecialAnimationConditionGDNodes$2",
        "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$2",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("touchMotionGestureFactory", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_22392", jr.JNull), #("released", jr.JBool(False))],
        [],
        [
            jr.Method("process_0", [], False, c3_m6__process), 
            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c3_m8__processmotion), 
            jr.Method("processReleased_0", [], False, c3_m9__processreleased), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c3_m10__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c3_m11__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c3_m12__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c3_jinit)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GD1SpecialAnimationConditionGDNodes$3

fn c4_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "CONDITION_AS_STRING_22429", jr.JStr("Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,"))
    jr.JNull
}

fn c4_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c4_m5__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
                    jr.call_super("GDNode", this, "processStats_0", [])
                    jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$3", "logUtil"), "putF_3", [jr.get_field(this, "CONDITION_AS_STRING_22429"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$3", "commonStrings"), "PROCESS")])
                    jr.aset(jr.get_field(jr.get_field(this, "globals"), "anyKeyProcessorArray"), jr.JInt(0), jr.new_with("GD1SpecialAnimationConditionGDNodes$4", this, [], []))
                    jr.aset(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22429"), jr.new("GDNode", [jr.JInt(22429)]))
    jr.JBool(True)
}

fn c4_m6__processmotion(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_motion_gesture_event, l_last_motion_gesture_input] = jargs
                    jr.call_super("GDNode", this, "processMotionStats_1", [l_motion_gesture_event])
    jr.call(this, "process_0", [])
}

fn c4_m7__processgd(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer_array] = jargs
    jr.method(fn() {
                        jr.call_super("GDNode", this, "processGDStats_1", [l_game_layer_array])
                        jr.try_catch(fn() {
                        jr.ret(jr.call(this, "process_0", []))
                        Nil
                    }, [#(["Exception"], fn(l_e) { {
                        jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$3", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$3", "commonStrings"), "EXCEPTION_LABEL"), jr.get_field(this, "CONDITION_AS_STRING_22429")), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$3", "commonStrings"), "PROCESS"), l_e])
                        Nil
                    } })], fn() { Nil })
                        jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c4_m8__processgdgamelayer(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_game_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    let l_gd_object = jr.get_field(l_game_layer, "gdObject")
                    jr.call(this, "processGDObject_3", [l_gd_object, l_x, l_y])
    jr.JNull
}

fn c4_m9__processgdobject(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                    jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c4_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDNode", this, jargs)
    c4_jfields(this)
    this
}

fn c4_class() -&gt; jr.Class {
    jr.Class(
        "GD1SpecialAnimationConditionGDNodes$3",
        "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$3",
        "GDNode",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("CONDITION_AS_STRING_22429", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c4_m5__process), 
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>            jr.Method("processMotion_2", ["MotionGestureEvent", "MotionGestureInput"], False, c4_m6__processmotion), 
            jr.Method("processGD_1", ["GDGameLayerArr"], False, c4_m7__processgd), 
            jr.Method("processGDGameLayer_3", ["GDGameLayer", "int", "int"], False, c4_m8__processgdgamelayer), 
            jr.Method("processGDObject_3", ["GDObject", "int", "int"], False, c4_m9__processgdobject), 
            jr.Method("jinit_1", ["Object"], False, c4_jinit)],
        c4_jfields,
        c4_jclinit,
    )
}

// class GD1SpecialAnimationConditionGDNodes$4

fn c5_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.JNull
}

fn c5_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c5_m4__process(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_key_as_integer] = jargs
                            jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$4", "releasedGameInputProcessor"), "process_2", [l_allbinary_layer_manager, l_key_as_integer])
                            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22440")), "process_0", [])
    jr.JNull
}

fn c5_m5__processreleased(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_allbinary_layer_manager, l_key_as_integer] = jargs
                            jr.call(jr.aget(jr.get_field(jr.get_field(this, "gameGlobals"), "nodeArray"), jr.get_field(jr.get_field(this, "gameGlobals"), "NODE_22440")), "processReleased_0", [])
                            jr.call(jr.get_inherited(this, "GD1SpecialAnimationConditionGDNodes$4", "releasedGameInputProcessor"), "processReleased_2", [l_allbinary_layer_manager, l_key_as_integer])
    jr.JNull
}

fn c5_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDRGameInputProcessor", this, jargs)
    c5_jfields(this)
    this
}

fn c5_class() -&gt; jr.Class {
    jr.Class(
        "GD1SpecialAnimationConditionGDNodes$4",
        "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$4",
        "GDRGameInputProcessor",
        [],
        False,
        [#("jouter", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull)],
        [],
        [
            jr.Method("process_2", ["AllBinaryLayerManager", "Integer"], False, c5_m4__process), 
            jr.Method("processReleased_2", ["AllBinaryLayerManager", "Integer"], False, c5_m5__processreleased), 
            jr.Method("jinit_0", [], False, c5_jinit)],
        c5_jfields,
        c5_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
