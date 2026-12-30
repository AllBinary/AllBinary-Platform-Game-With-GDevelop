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
<xsl:variable name="item" select="/game/externalLayouts[associatedLayout=$scene/name][last()]/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $item/name='Base'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance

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
    jr.set_static("GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance", "instance", jr.new("GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance", "instance")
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
                let l_width = jr.as_i(jr.to_i(jr.call(jr.get_field(l_image_resources, "BaseRectangle"), "getWidth_0", [])))
                let l_height = jr.as_i(jr.call(jr.get_field(l_image_resources, "BaseRectangle"), "getHeight_0", []))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.JFloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0), l_base_layer_scale))
                let l__base_x = jr.as_i(jr.to_i(l_temp_x))
                let l__base_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -&gt; {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -&gt; Nil
                }
                let l__base = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "BaseGDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "BASE_OBJECT_NAME")])
                jr.call(l__base, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__base_x, l__base_y, jr.JInt(201)])
                jr.set_field(l__base, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__base_g_d_game_layer = jr.call(jr.get_field(l_resources, "BaseGDGameLayerFactory"), "create_6", [jr.JInt(0), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "BASE_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__base, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__base_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList"), "add_1", [l__base_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "BaseGDInstanceGDGameLayerList"), "add_1", [l__base_g_d_game_layer])
                jr.call(l__base_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__base_g_d_game_layer])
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
        "GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance",
        "org.allbinary.game.canvas.GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance",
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
</xsl:stylesheet>
