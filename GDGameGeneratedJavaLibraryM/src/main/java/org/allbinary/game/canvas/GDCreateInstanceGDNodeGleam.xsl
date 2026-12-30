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
<xsl:variable name="item" select="$scene/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment11"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment12"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD0Game0CreateInstance

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0Game0CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0Game0CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0Game0CreateInstance", "instance", jr.new("GD0Game0CreateInstance", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0Game0CreateInstance", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            let l_base_layer_scale = jr.as_f(l_scale)
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            case jr.truth(jr.JBool(True)) {
                True -&gt; {
                let l_width = jr.as_i(jr.to_i(jr.call(jr.get_field(l_image_resources, "ShipRectangle"), "getWidth_0", [])))
                let l_height = jr.as_i(jr.call(jr.get_field(l_image_resources, "ShipRectangle"), "getHeight_0", []))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0), l_base_layer_scale))
                let l__ship_x = jr.as_i(jr.to_i(l_temp_x))
                let l__ship_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -&gt; Nil
                }
                let l__ship = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "ShipGDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "SHIP_OBJECT_NAME")])
                jr.call(l__ship, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__ship_x, l__ship_y, jr.JInt(201)])
                jr.set_field(l__ship, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__ship_g_d_game_layer = jr.call(jr.get_field(l_resources, "ShipGDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "SHIP_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__ship, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__ship_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList"), "add_1", [l__ship_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "ShipGDInstanceGDGameLayerList"), "add_1", [l__ship_g_d_game_layer])
                jr.call(l__ship_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__ship_g_d_game_layer])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0Game0CreateInstance",
        "org.allbinary.game.canvas.GD0Game0CreateInstance",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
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

// class GD0Game1CreateInstance

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0Game1CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0Game1CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0Game1CreateInstance", "instance", jr.new("GD0Game1CreateInstance", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0Game1CreateInstance", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            let l_base_layer_scale = jr.as_f(l_scale)
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            case jr.truth(jr.JBool(True)) {
                True -&gt; {
                let l_width = jr.as_i(jr.JInt(128))
                let l_height = jr.as_i(jr.JInt(128))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0), l_base_layer_scale))
                let l__left_x = jr.as_i(jr.to_i(l_temp_x))
                let l__left_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -&gt; Nil
                }
                let l__left = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "LeftGDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "LEFT_OBJECT_NAME")])
                jr.call(l__left, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__left_x, l__left_y, jr.JInt(604)])
                jr.set_field(l__left, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__left_g_d_game_layer = jr.call(jr.get_field(l_resources, "LeftGDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "LEFT_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__left, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__left_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerList"), "add_1", [l__left_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "LeftGDInstanceGDGameLayerList"), "add_1", [l__left_g_d_game_layer])
                jr.call(l__left_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__left_g_d_game_layer])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0Game1CreateInstance",
        "org.allbinary.game.canvas.GD0Game1CreateInstance",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD0Game2CreateInstance

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0Game2CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0Game2CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0Game2CreateInstance", "instance", jr.new("GD0Game2CreateInstance", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0Game2CreateInstance", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            let l_base_layer_scale = jr.as_f(l_scale)
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            case jr.truth(jr.JBool(True)) {
                True -&gt; {
                let l_width = jr.as_i(jr.JInt(128))
                let l_height = jr.as_i(jr.JInt(128))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0), l_base_layer_scale))
                let l__right_x = jr.as_i(jr.to_i(l_temp_x))
                let l__right_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -&gt; Nil
                }
                let l__right = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "RightGDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "RIGHT_OBJECT_NAME")])
                jr.call(l__right, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__right_x, l__right_y, jr.JInt(604)])
                jr.set_field(l__right, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__right_g_d_game_layer = jr.call(jr.get_field(l_resources, "RightGDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "RIGHT_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__right, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__right_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerList"), "add_1", [l__right_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "RightGDInstanceGDGameLayerList"), "add_1", [l__right_g_d_game_layer])
                jr.call(l__right_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__right_g_d_game_layer])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0Game2CreateInstance",
        "org.allbinary.game.canvas.GD0Game2CreateInstance",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD0Game3CreateInstance

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0Game3CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0Game3CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0Game3CreateInstance", "instance", jr.new("GD0Game3CreateInstance", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0Game3CreateInstance", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            let l_base_layer_scale = jr.as_f(l_scale)
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            case jr.truth(jr.JBool(True)) {
                True -&gt; {
                let l_width = jr.as_i(jr.JInt(128))
                let l_height = jr.as_i(jr.JInt(128))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0), l_base_layer_scale))
                let l__fire_x = jr.as_i(jr.to_i(l_temp_x))
                let l__fire_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -&gt; Nil
                }
                let l__fire = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "FireGDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "FIRE_OBJECT_NAME")])
                jr.call(l__fire, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__fire_x, l__fire_y, jr.JInt(604)])
                jr.set_field(l__fire, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__fire_g_d_game_layer = jr.call(jr.get_field(l_resources, "FireGDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "FIRE_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__fire, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__fire_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList"), "add_1", [l__fire_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "FireGDInstanceGDGameLayerList"), "add_1", [l__fire_g_d_game_layer])
                jr.call(l__fire_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__fire_g_d_game_layer])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0Game3CreateInstance",
        "org.allbinary.game.canvas.GD0Game3CreateInstance",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD0Game4CreateInstance

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0Game4CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0Game4CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0Game4CreateInstance", "instance", jr.new("GD0Game4CreateInstance", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0Game4CreateInstance", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            let l_base_layer_scale = jr.as_f(l_scale)
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            case jr.truth(jr.JBool(True)) {
                True -&gt; {
                let l_width = jr.as_i(jr.to_i(jr.call(jr.get_field(l_image_resources, "CountRectangle"), "getWidth_0", [])))
                let l_height = jr.as_i(jr.call(jr.get_field(l_image_resources, "CountRectangle"), "getHeight_0", []))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0), l_base_layer_scale))
                let l__count_x = jr.as_i(jr.to_i(l_temp_x))
                let l__count_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "CountGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "CountGDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -&gt; Nil
                }
                let l__count = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "CountGDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "COUNT_OBJECT_NAME")])
                jr.call(l__count, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__count_x, l__count_y, jr.JInt(202)])
                jr.set_field(l__count, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "CountGDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__count_g_d_game_layer = jr.call(jr.get_field(l_resources, "CountGDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "COUNT_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__count, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__count_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "CountGDGameLayerList"), "add_1", [l__count_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "CountGDInstanceGDGameLayerList"), "add_1", [l__count_g_d_game_layer])
                jr.call(l__count_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__count_g_d_game_layer])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0Game4CreateInstance",
        "org.allbinary.game.canvas.GD0Game4CreateInstance",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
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

// class GD0Game5CreateInstance

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0Game5CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0Game5CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0Game5CreateInstance", "instance", jr.new("GD0Game5CreateInstance", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0Game5CreateInstance", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            let l_base_layer_scale = jr.as_f(l_scale)
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            case jr.truth(jr.JBool(True)) {
                True -&gt; {
                let l_width = jr.as_i(jr.JInt(89))
                let l_height = jr.as_i(jr.JInt(20))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0), l_base_layer_scale))
                let l__score_n_u_m_x = jr.as_i(jr.to_i(l_temp_x))
                let l__score_n_u_m_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "ScoreNUMGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "ScoreNUMGDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -&gt; Nil
                }
                let l__score_n_u_m = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "ScoreNUMGDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "SCORENUM_OBJECT_NAME")])
                jr.call(l__score_n_u_m, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__score_n_u_m_x, l__score_n_u_m_y, jr.JInt(202)])
                jr.set_field(l__score_n_u_m, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "ScoreNUMGDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__score_n_u_m_g_d_game_layer = jr.call(jr.get_field(l_resources, "ScoreNUMGDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "SCORENUM_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__score_n_u_m, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__score_n_u_m_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "ScoreNUMGDGameLayerList"), "add_1", [l__score_n_u_m_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "ScoreNUMGDInstanceGDGameLayerList"), "add_1", [l__score_n_u_m_g_d_game_layer])
                jr.call(l__score_n_u_m_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__score_n_u_m_g_d_game_layer])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0Game5CreateInstance",
        "org.allbinary.game.canvas.GD0Game5CreateInstance",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD0Game6CreateInstance

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0Game6CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0Game6CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0Game6CreateInstance", "instance", jr.new("GD0Game6CreateInstance", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0Game6CreateInstance", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            let l_base_layer_scale = jr.as_f(l_scale)
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            case jr.truth(jr.JBool(True)) {
                True -&gt; {
                let l_width = jr.as_i(jr.to_i(jr.call(jr.get_field(l_image_resources, "ScoreTEXTRectangle"), "getWidth_0", [])))
                let l_height = jr.as_i(jr.call(jr.get_field(l_image_resources, "ScoreTEXTRectangle"), "getHeight_0", []))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0), l_base_layer_scale))
                let l__score_t_e_x_t_x = jr.as_i(jr.to_i(l_temp_x))
                let l__score_t_e_x_t_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "ScoreTEXTGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "ScoreTEXTGDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -&gt; Nil
                }
                let l__score_t_e_x_t = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "ScoreTEXTGDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "SCORETEXT_OBJECT_NAME")])
                jr.call(l__score_t_e_x_t, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__score_t_e_x_t_x, l__score_t_e_x_t_y, jr.JInt(202)])
                jr.set_field(l__score_t_e_x_t, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "ScoreTEXTGDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__score_t_e_x_t_g_d_game_layer = jr.call(jr.get_field(l_resources, "ScoreTEXTGDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "SCORETEXT_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__score_t_e_x_t, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__score_t_e_x_t_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "ScoreTEXTGDGameLayerList"), "add_1", [l__score_t_e_x_t_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "ScoreTEXTGDInstanceGDGameLayerList"), "add_1", [l__score_t_e_x_t_g_d_game_layer])
                jr.call(l__score_t_e_x_t_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__score_t_e_x_t_g_d_game_layer])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0Game6CreateInstance",
        "org.allbinary.game.canvas.GD0Game6CreateInstance",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD0Game7CreateInstance

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0Game7CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0Game7CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0Game7CreateInstance", "instance", jr.new("GD0Game7CreateInstance", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0Game7CreateInstance", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            let l_base_layer_scale = jr.as_f(l_scale)
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            case jr.truth(jr.JBool(True)) {
                True -&gt; {
                let l_width = jr.as_i(jr.to_i(jr.call(jr.get_field(l_image_resources, "BombTextNUMRectangle"), "getWidth_0", [])))
                let l_height = jr.as_i(jr.call(jr.get_field(l_image_resources, "BombTextNUMRectangle"), "getHeight_0", []))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0), l_base_layer_scale))
                let l__bomb_text_n_u_m_x = jr.as_i(jr.to_i(l_temp_x))
                let l__bomb_text_n_u_m_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "BombTextNUMGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "BombTextNUMGDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -&gt; Nil
                }
                let l__bomb_text_n_u_m = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BombTextNUMGDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "BOMBTEXTNUM_OBJECT_NAME")])
                jr.call(l__bomb_text_n_u_m, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__bomb_text_n_u_m_x, l__bomb_text_n_u_m_y, jr.JInt(202)])
                jr.set_field(l__bomb_text_n_u_m, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "BombTextNUMGDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__bomb_text_n_u_m_g_d_game_layer = jr.call(jr.get_field(l_resources, "BombTextNUMGDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "BOMBTEXTNUM_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__bomb_text_n_u_m, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__bomb_text_n_u_m_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "BombTextNUMGDGameLayerList"), "add_1", [l__bomb_text_n_u_m_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "BombTextNUMGDInstanceGDGameLayerList"), "add_1", [l__bomb_text_n_u_m_g_d_game_layer])
                jr.call(l__bomb_text_n_u_m_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__bomb_text_n_u_m_g_d_game_layer])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0Game7CreateInstance",
        "org.allbinary.game.canvas.GD0Game7CreateInstance",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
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

// class GD0Game8CreateInstance

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD0GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0Game8CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0Game8CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0Game8CreateInstance", "instance", jr.new("GD0Game8CreateInstance", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0Game8CreateInstance", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
            let l_base_layer_scale = jr.as_f(l_scale)
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            case jr.truth(jr.JBool(True)) {
                True -&gt; {
                let l_width = jr.as_i(jr.JInt(1000))
                let l_height = jr.as_i(jr.JInt(600))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.to_f(jr.JInt(-35)), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.to_f(jr.JInt(-32)), l_base_layer_scale))
                let l__background_x = jr.as_i(jr.to_i(l_temp_x))
                let l__background_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -&gt; Nil
                }
                let l__background = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BackgroundGDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "BACKGROUND_OBJECT_NAME")])
                jr.call(l__background, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__background_x, l__background_y, jr.JInt(0)])
                jr.set_field(l__background, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__background_g_d_game_layer = jr.call(jr.get_field(l_resources, "BackgroundGDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "BACKGROUND_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__background, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__background_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "add_1", [l__background_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDInstanceGDGameLayerList"), "add_1", [l__background_g_d_game_layer])
                jr.call(l__background_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__background_g_d_game_layer])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0Game8CreateInstance",
        "org.allbinary.game.canvas.GD0Game8CreateInstance",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD1Game0CreateInstance

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD1GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1Game0CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1Game0CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD1Game0CreateInstance", "instance", jr.new("GD1Game0CreateInstance", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD1Game0CreateInstance", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
            let l_base_layer_scale = jr.as_f(l_scale)
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            case jr.truth(jr.JBool(True)) {
                True -&gt; {
                let l_width = jr.as_i(jr.JInt(339))
                let l_height = jr.as_i(jr.JInt(40))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0), l_base_layer_scale))
                let l__title_x = jr.as_i(jr.to_i(l_temp_x))
                let l__title_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "TitleGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "TitleGDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -&gt; Nil
                }
                let l__title = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "TitleGDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "TITLE_OBJECT_NAME")])
                jr.call(l__title, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__title_x, l__title_y, jr.JInt(201)])
                jr.set_field(l__title, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "TitleGDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__title_g_d_game_layer = jr.call(jr.get_field(l_resources, "TitleGDGameLayerFactory"), "create_6", [jr.JInt(1), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "TITLE_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__title, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__title_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "TitleGDGameLayerList"), "add_1", [l__title_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "TitleGDInstanceGDGameLayerList"), "add_1", [l__title_g_d_game_layer])
                jr.call(l__title_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__title_g_d_game_layer])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1Game0CreateInstance",
        "org.allbinary.game.canvas.GD1Game0CreateInstance",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD1SpecialAnimationImageResources", "GD1SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD1Game1CreateInstance

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD1GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1Game1CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1Game1CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD1Game1CreateInstance", "instance", jr.new("GD1Game1CreateInstance", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD1Game1CreateInstance", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
            let l_base_layer_scale = jr.as_f(l_scale)
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            case jr.truth(jr.JBool(True)) {
                True -&gt; {
                let l_width = jr.as_i(jr.to_i(jr.call(jr.get_field(l_image_resources, "Instruction2Rectangle"), "getWidth_0", [])))
                let l_height = jr.as_i(jr.call(jr.get_field(l_image_resources, "Instruction2Rectangle"), "getHeight_0", []))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0), l_base_layer_scale))
                let l__instruction2_x = jr.as_i(jr.to_i(l_temp_x))
                let l__instruction2_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "Instruction2GDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction2GDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -&gt; Nil
                }
                let l__instruction2 = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Instruction2GDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "INSTRUCTION2_OBJECT_NAME")])
                jr.call(l__instruction2, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__instruction2_x, l__instruction2_y, jr.JInt(202)])
                jr.set_field(l__instruction2, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction2GDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__instruction2_g_d_game_layer = jr.call(jr.get_field(l_resources, "Instruction2GDGameLayerFactory"), "create_6", [jr.JInt(1), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "INSTRUCTION2_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__instruction2, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__instruction2_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction2GDGameLayerList"), "add_1", [l__instruction2_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction2GDInstanceGDGameLayerList"), "add_1", [l__instruction2_g_d_game_layer])
                jr.call(l__instruction2_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__instruction2_g_d_game_layer])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1Game1CreateInstance",
        "org.allbinary.game.canvas.GD1Game1CreateInstance",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD1SpecialAnimationImageResources", "GD1SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD1Game2CreateInstance

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD1GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1Game2CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1Game2CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD1Game2CreateInstance", "instance", jr.new("GD1Game2CreateInstance", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD1Game2CreateInstance", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
            let l_base_layer_scale = jr.as_f(l_scale)
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            case jr.truth(jr.JBool(True)) {
                True -&gt; {
                let l_width = jr.as_i(jr.JInt(1077))
                let l_height = jr.as_i(jr.JInt(557))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.to_f(jr.JInt(-15)), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.to_f(jr.JInt(-14)), l_base_layer_scale))
                let l__background_x = jr.as_i(jr.to_i(l_temp_x))
                let l__background_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -&gt; Nil
                }
                let l__background = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BackgroundGDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "BACKGROUND_OBJECT_NAME")])
                jr.call(l__background, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__background_x, l__background_y, jr.JInt(197)])
                jr.set_field(l__background, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__background_g_d_game_layer = jr.call(jr.get_field(l_resources, "BackgroundGDGameLayerFactory"), "create_6", [jr.JInt(1), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "BACKGROUND_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__background, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__background_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), "add_1", [l__background_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "BackgroundGDInstanceGDGameLayerList"), "add_1", [l__background_g_d_game_layer])
                jr.call(l__background_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__background_g_d_game_layer])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1Game2CreateInstance",
        "org.allbinary.game.canvas.GD1Game2CreateInstance",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD1SpecialAnimationImageResources", "GD1SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD1Game3CreateInstance

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD1GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1Game3CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1Game3CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD1Game3CreateInstance", "instance", jr.new("GD1Game3CreateInstance", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD1Game3CreateInstance", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
            let l_base_layer_scale = jr.as_f(l_scale)
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            case jr.truth(jr.JBool(True)) {
                True -&gt; {
                let l_width = jr.as_i(jr.to_i(jr.call(jr.get_field(l_image_resources, "Instruction1Rectangle"), "getWidth_0", [])))
                let l_height = jr.as_i(jr.call(jr.get_field(l_image_resources, "Instruction1Rectangle"), "getHeight_0", []))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0), l_base_layer_scale))
                let l__instruction1_x = jr.as_i(jr.to_i(l_temp_x))
                let l__instruction1_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "Instruction1GDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1GDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -&gt; Nil
                }
                let l__instruction1 = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Instruction1GDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "INSTRUCTION1_OBJECT_NAME")])
                jr.call(l__instruction1, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__instruction1_x, l__instruction1_y, jr.JInt(204)])
                jr.set_field(l__instruction1, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1GDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__instruction1_g_d_game_layer = jr.call(jr.get_field(l_resources, "Instruction1GDGameLayerFactory"), "create_6", [jr.JInt(1), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "INSTRUCTION1_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__instruction1, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__instruction1_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1GDGameLayerList"), "add_1", [l__instruction1_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1GDInstanceGDGameLayerList"), "add_1", [l__instruction1_g_d_game_layer])
                jr.call(l__instruction1_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__instruction1_g_d_game_layer])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1Game3CreateInstance",
        "org.allbinary.game.canvas.GD1Game3CreateInstance",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD1SpecialAnimationImageResources", "GD1SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD1Game4CreateInstance

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD1GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1Game4CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1Game4CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD1Game4CreateInstance", "instance", jr.new("GD1Game4CreateInstance", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD1Game4CreateInstance", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
            let l_base_layer_scale = jr.as_f(l_scale)
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            case jr.truth(jr.JBool(True)) {
                True -&gt; {
                let l_width = jr.as_i(jr.to_i(jr.call(jr.get_field(l_image_resources, "Instruction1bRectangle"), "getWidth_0", [])))
                let l_height = jr.as_i(jr.call(jr.get_field(l_image_resources, "Instruction1bRectangle"), "getHeight_0", []))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0), l_base_layer_scale))
                let l__instruction1b_x = jr.as_i(jr.to_i(l_temp_x))
                let l__instruction1b_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -&gt; Nil
                }
                let l__instruction1b = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Instruction1bGDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "INSTRUCTION1B_OBJECT_NAME")])
                jr.call(l__instruction1b, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__instruction1b_x, l__instruction1b_y, jr.JInt(205)])
                jr.set_field(l__instruction1b, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__instruction1b_g_d_game_layer = jr.call(jr.get_field(l_resources, "Instruction1bGDGameLayerFactory"), "create_6", [jr.JInt(1), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "INSTRUCTION1B_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__instruction1b, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__instruction1b_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerList"), "add_1", [l__instruction1b_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDInstanceGDGameLayerList"), "add_1", [l__instruction1b_g_d_game_layer])
                jr.call(l__instruction1b_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__instruction1b_g_d_game_layer])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1Game4CreateInstance",
        "org.allbinary.game.canvas.GD1Game4CreateInstance",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD1SpecialAnimationImageResources", "GD1SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
