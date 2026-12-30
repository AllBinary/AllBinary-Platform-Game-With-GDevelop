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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayer</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDCustomGameLayer

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "basicGeographicMapUtil", jr.call_static("BasicGeographicMapUtil", "getInstance_0", []))
    jr.set_field(this, "gdBehaviorUtil", jr.call_static("GDBehaviorUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "groupCommonFactory", jr.call_static("GroupCommonFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m8__onmeasure(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        let l_text_interface = jr.aget(jr.get_inherited(this, "GDCustomGameLayer", "initIndexedAnimationInterfaceArrayP"), jr.JInt(0))
        jr.set_field(jr.get_inherited(this, "GDCustomGameLayer", "gdObject"), "width", jr.to_i(jr.div(jr.to_f(jr.call(l_text_interface, "getWidth_0", [])), jr.get_field(this, "scale"))))
        jr.set_field(jr.get_inherited(this, "GDCustomGameLayer", "gdObject"), "height", jr.call(l_text_interface, "getFontHeight_0", []))
        jr.call_inherited(this, "GDCustomGameLayer", "setWidth_1", [jr.get_field(jr.get_inherited(this, "GDCustomGameLayer", "gdObject"), "width")])
        jr.call_inherited(this, "GDCustomGameLayer", "setHeight_1", [jr.get_field(jr.get_inherited(this, "GDCustomGameLayer", "gdObject"), "height")])
    jr.JNull
}

fn c1_m9__upp(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_m10__leftp(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_m11__rightp(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_m12__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_m13__terrainmove(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_dx, l_dy] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
    jr.JNull
}

fn c1_m14__terrainevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_dx, l_dy, l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
    jr.JNull
}

fn c1_m15__setvalue(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
        jr.call(jr.call(jr.call_inherited(this, "GDCustomGameLayer", "getDimensionalBehavior_0", []), "getAnimationBehavior_0", []), "setValue_1", [l_value])
    jr.JNull
}

fn c1_m16__value(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.as_i(jr.call(jr.call(jr.call_inherited(this, "GDCustomGameLayer", "getDimensionalBehavior_0", []), "getAnimationBehavior_0", []), "Value_0", []))
}

fn c1_m17__handlelayout0(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_m18__handlelayout1(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_layout_index, l_primitive_drawing, l_game_layer_list, l_game_layer_destroyed_list, l_behavior_list, l_remote_info, l_group_interface, l_gd_name, l_animation_interface_factory_interface_array, l_procedural_animation_interface_factory_interface_array, l_layer_info, l_rectangle_array_of_arrays, l_gd_object, l_animation_behavior, l_reset_animation_behavior] = jargs
    let l_layout_index = jr.as_i(l_layout_index)
        jr.super_init("GDGameLayer", this, [l_primitive_drawing, l_game_layer_list, l_game_layer_destroyed_list, l_behavior_list, jr.new("VelocityProperties", [jr.JInt(9600), jr.JInt(9600)]), l_remote_info, l_group_interface, l_gd_name, l_animation_interface_factory_interface_array, l_procedural_animation_interface_factory_interface_array, l_layer_info, l_rectangle_array_of_arrays, jr.call_static("ViewPosition", "getInstanceD_0", []), l_gd_object, l_animation_behavior, l_reset_animation_behavior])
        c1_jfields(this)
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
        case jr.truth(jr.eq(l_layout_index, jr.JInt(0))) {
            True -&gt; {
            jr.call(this, "handleLayout0_0", [])
            jr.set_field(this, "scale", jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getScaleThreed_1", [jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")])))
            Nil
        }
            False -&gt; Nil
        }
        case jr.truth(jr.eq(l_layout_index, jr.JInt(1))) {
            True -&gt; {
            jr.call(this, "handleLayout1_0", [])
            jr.set_field(this, "scale", jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getScaleThreed_1", [jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale")])))
            Nil
        }
            False -&gt; Nil
        }
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDCustomGameLayer",
        "org.allbinary.game.layer.GDCustomGameLayer",
        "GDGameLayer",
        ["TopViewCharacterInterface"],
        False,
        [#("basicGeographicMapUtil", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("groupCommonFactory", jr.JNull), #("scale", jr.JFloat(0.0))],
        [],
        [
            jr.Method("onMeasure_0", [], False, c1_m8__onmeasure), 
            jr.Method("upp_0", [], False, c1_m9__upp), 
            jr.Method("leftp_0", [], False, c1_m10__leftp), 
            jr.Method("rightp_0", [], False, c1_m11__rightp), 
            jr.Method("reset_0", [], False, c1_m12__reset), 
            jr.Method("terrainMove_4", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "int", "int"], False, c1_m13__terrainmove), 
            jr.Method("terrainEvent_5", ["int", "int", "BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition"], False, c1_m14__terrainevent), 
            jr.Method("setValue_1", ["int"], False, c1_m15__setvalue), 
            jr.Method("Value_0", [], False, c1_m16__value), 
            jr.Method("handleLayout0_0", [], False, c1_m17__handlelayout0), 
            jr.Method("handleLayout1_0", [], False, c1_m18__handlelayout1), 
            jr.Method("jinit_15", ["int", "Animation", "BasicArrayList", "BasicArrayList", "BasicArrayList", "RemoteInfo", "GameGroupArr", "String", "AnimationInterfaceFactoryInterfaceArr", "BasicAnimationInterfaceFactoryInterfaceArr", "GameRectangle", "GameRectangleArrArr", "GDObject", "GDAnimationBehaviorBase", "boolean"], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
