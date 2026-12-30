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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayerFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDCustomGameLayerFactory

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m5__create(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_layout_index, l_name, l_gd_object, l_scale_x, l_scale_y, l_collidable_behavior] = jargs
    let l_layout_index = jr.as_i(l_layout_index)
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
        case jr.truth(jr.not(jr.call(l_name, "startsWith_1", [jr.get_field(l_gd_object, "name")]))) {
            True -&gt; {
            let l_string_util = jr.call_static("StringUtil", "getInstance_0", [])
            jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "logUtil"), "put_4", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [l_name]), "append_1", [jr.JStr(" 0GDObject name: ")]), "append_1", [jr.get_field(l_gd_object, "name")]), "append_1", [jr.JStr(" animationInterfaceFactoryInterfaceArray size: ")]), "appendint_1", [jr.alen(jr.get_inherited(this, "GDCustomGameLayerFactory", "animationInterfaceFactoryInterfaceArray"))]), "append_1", [jr.JStr(" animationInterfaceFactoryInterfaceArray[0]: ")]), "append_1", [jr.call(l_string_util, "toString_1", [jr.aget(jr.get_inherited(this, "GDCustomGameLayerFactory", "animationInterfaceFactoryInterfaceArray"), jr.JInt(0))])]), "toString_0", []), this, jr.JStr("create"), jr.new("Exception", [])])
            Nil
        }
            False -&gt; Nil
        }
        let l_gd_object_width = jr.as_i(jr.call(l_gd_object, "Width_1", [jr.JNull]))
        let l_gd_object_height = jr.as_i(jr.call(l_gd_object, "Height_1", [jr.JNull]))
        case jr.truth(case jr.truth(case jr.truth(jr.ne(l_gd_object_width, jr.JInt(0))) { True -&gt; jr.ne(l_gd_object_height, jr.JInt(0)) False -&gt; jr.JBool(False) }) { True -&gt; case jr.truth(jr.ne(jr.get_field(this, "width"), l_gd_object_width)) { True -&gt; jr.JBool(True) False -&gt; jr.ne(jr.get_field(this, "height"), l_gd_object_height) } False -&gt; jr.JBool(False) }) {
            True -&gt; {
            jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "layerInfo"), "setWidth_1", [l_gd_object_width])
            jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "layerInfo"), "setHeight_1", [l_gd_object_height])
            Nil
        }
            False -&gt; {
            jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "layerInfo"), "setWidth_1", [jr.get_field(this, "width")])
            jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "layerInfo"), "setHeight_1", [jr.get_field(this, "height")])
            Nil
        }
        }
        let l_rectangle = jr.call(this, "init_3", [l_gd_object, l_scale_x, l_scale_y])
        let l_game_layer = jr.new("GDCustomGameLayer", [l_layout_index, jr.call(jr.get_field(this, "primitiveDrawingAnimationFactory"), "getInstance_1", [jr.JInt(0)]), jr.get_inherited(this, "GDCustomGameLayerFactory", "gameLayerList"), jr.get_inherited(this, "GDCustomGameLayerFactory", "gameLayerDestroyedList"), jr.get_inherited(this, "GDCustomGameLayerFactory", "behaviorList"), jr.get_static("RemoteInfo", "REMOTE_INFO"), jr.get_inherited(this, "GDCustomGameLayerFactory", "groupInterface"), l_name, jr.get_inherited(this, "GDCustomGameLayerFactory", "animationInterfaceFactoryInterfaceArray"), jr.get_inherited(this, "GDCustomGameLayerFactory", "proceduralAnimationInterfaceFactoryInterfaceArray"), l_rectangle, jr.get_inherited(this, "GDCustomGameLayerFactory", "rectangleArrayOfArrays"), l_gd_object, jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "animationBehaviorFactory"), "create_0", []), jr.get_inherited(this, "GDCustomGameLayerFactory", "resetAnimationBehavior")])
        case jr.truth(jr.call(l_game_layer, "hasCollisionMask_0", [])) {
            True -&gt; {
            jr.call(l_game_layer, "setCollidableInferface_1", [jr.new("GDCustomMaskCollidableBehavior", [l_collidable_behavior, jr.JBool(True)])])
            Nil
        }
            False -&gt; {
            jr.call(l_game_layer, "setCollidableInferface_1", [jr.new("GDCustomCollidableBehavior", [l_collidable_behavior, jr.JBool(True)])])
            Nil
        }
        }
    l_game_layer
}

fn c1_m6__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
        jr.call(l_gd_object, "updateScale_2", [l_scale_x, l_scale_y])
        let l_rectangle = jr.new("GameRectangle", [jr.get_field(jr.call_static("PointFactory", "getInstance_0", []), "ZERO_ZERO"), jr.to_i(jr.mul(jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "layerInfo"), "getWidth_0", []), l_scale_x)), jr.to_i(jr.mul(jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "layerInfo"), "getHeight_0", []), l_scale_y))])
    l_rectangle
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_primitive_drawing_animation_factory, l_game_layer_list, l_game_layer_destroyed_list, l_group_interface, l_behavior_list, l_animation_interface_factory_interface_array, l_procedural_animation_interface_factory_interface_array, l_layer_info, l_rectangle_array_of_arrays, l_animation_behavior_factory] = jargs
        jr.super_init("GDGameLayerFactory", this, [l_game_layer_list, l_game_layer_destroyed_list, l_group_interface, l_behavior_list, l_animation_interface_factory_interface_array, l_procedural_animation_interface_factory_interface_array, l_layer_info, l_rectangle_array_of_arrays, l_animation_behavior_factory, jr.JBool(True)])
        c1_jfields(this)
        jr.set_field(this, "primitiveDrawingAnimationFactory", l_primitive_drawing_animation_factory)
        jr.set_field(this, "width", jr.as_i(jr.call(l_layer_info, "getWidth_0", [])))
        jr.set_field(this, "height", jr.as_i(jr.call(l_layer_info, "getHeight_0", [])))
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDCustomGameLayerFactory",
        "org.allbinary.game.layer.GDCustomGameLayerFactory",
        "GDGameLayerFactory",
        [],
        False,
        [#("primitiveDrawingAnimationFactory", jr.JNull), #("width", jr.JInt(0)), #("height", jr.JInt(0))],
        [],
        [
            jr.Method("create_6", ["int", "String", "GDObject", "float", "float", "GDConditionWithGroupActions"], False, c1_m5__create), 
            jr.Method("init_3", ["GDObject", "float", "float"], False, c1_m6__init), 
            jr.Method("jinit_10", ["AnimationInterfaceFactoryInterface", "BasicArrayList", "BasicArrayList", "GameGroupArr", "BasicArrayList", "AnimationInterfaceFactoryInterfaceArr", "BasicAnimationInterfaceFactoryInterfaceArr", "GameRectangle", "GameRectangleArrArr", "GDAnimationBehaviorBaseFactory"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
