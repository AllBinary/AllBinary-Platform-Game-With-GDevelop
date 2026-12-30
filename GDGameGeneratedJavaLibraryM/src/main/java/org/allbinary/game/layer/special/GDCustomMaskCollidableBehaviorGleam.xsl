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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomMaskCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDCustomMaskCollidableBehavior

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "rectangleCollisionUtil", jr.call_static("RectangleCollisionUtil", "getInstance_0", []))
    jr.set_field(this, "COLLISION_MASK_COLOR", jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "YELLOW"))
    jr.set_field(this, "basicColorUtil", jr.call_static("BasicColorSetUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m5__update(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.throw(jr.new("RuntimeException", [jr.get_field(jr.get_inherited(this, "GDCustomMaskCollidableBehavior", "commonStrings"), "NOT_IMPLEMENTED")]))
    jr.JNull
}

fn c1_m6__iscollision(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_owner_layer, l_collision_layer] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(l_owner_layer, l_collision_layer)) {
            True -&gt; {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -&gt; Nil
        }
            let l_game_globals = jr.call_static("GDGameGlobals", "getInstance_0", [])
            let l_custom_game_layer = l_collision_layer
            let l_collision_mask_custom_game_layer2 = l_owner_layer
            let l_frame = jr.as_i(jr.call(jr.call(l_collision_mask_custom_game_layer2, "getIndexedAnimationInterface_0", []), "getFrame_0", []))
            let l_owner_mask_rectangle = jr.aget(jr.aget(jr.get_field(l_collision_mask_custom_game_layer2, "rectangleArrayOfArrays"), jr.get_field(jr.get_field(l_collision_mask_custom_game_layer2, "gdObject"), "animation")), l_frame)
            let l_owner_mask_point = jr.call(l_owner_mask_rectangle, "getPoint_0", [])
            let l_owner_view_position = jr.call(l_owner_layer, "getViewPosition_0", [])
            let l_owner_view_x = jr.as_i(jr.call(l_owner_view_position, "getX_0", []))
            let l_owner_view_y = jr.as_i(jr.call(l_owner_view_position, "getY_0", []))
            let l_view_position = jr.call(l_custom_game_layer, "getViewPosition_0", [])
            let l_view_x = jr.as_i(jr.call(l_view_position, "getX_0", []))
            let l_view_y = jr.as_i(jr.call(l_view_position, "getY_0", []))
            case jr.truth(jr.call(l_custom_game_layer, "hasCollisionMask_0", [])) {
            True -&gt; {
            let l_frame2 = jr.as_i(jr.call(jr.call(l_custom_game_layer, "getIndexedAnimationInterface_0", []), "getFrame_0", []))
            let l_mask_rectangle = jr.aget(jr.aget(jr.get_field(l_custom_game_layer, "rectangleArrayOfArrays"), jr.get_field(jr.get_field(l_custom_game_layer, "gdObject"), "animation")), l_frame2)
            let l_mask_point = jr.call(l_mask_rectangle, "getPoint_0", [])
            jr.ret(jr.call(jr.get_field(this, "rectangleCollisionUtil"), "isCollision_8", [jr.add(l_owner_view_x, jr.call(l_owner_mask_point, "getX_0", [])), jr.add(l_owner_view_y, jr.call(l_owner_mask_point, "getY_0", [])), jr.add(jr.add(l_owner_view_x, jr.call(l_owner_mask_point, "getX_0", [])), jr.call(l_owner_mask_rectangle, "getWidth_0", [])), jr.add(jr.add(l_owner_view_y, jr.call(l_owner_mask_point, "getY_0", [])), jr.call(l_owner_mask_rectangle, "getHeight_0", [])), jr.add(l_view_x, jr.call(l_mask_point, "getX_0", [])), jr.add(l_view_y, jr.call(l_mask_point, "getY_0", [])), jr.add(jr.add(l_view_x, jr.call(l_mask_point, "getX_0", [])), jr.call(l_mask_rectangle, "getWidth_0", [])), jr.add(jr.add(l_view_y, jr.call(l_mask_point, "getY_0", [])), jr.call(l_mask_rectangle, "getHeight_0", []))]))
            Nil
        }
            False -&gt; {
            jr.ret(jr.call(jr.get_field(this, "rectangleCollisionUtil"), "isCollision_8", [jr.add(l_owner_view_x, jr.call(l_owner_mask_point, "getX_0", [])), jr.add(l_owner_view_y, jr.call(l_owner_mask_point, "getY_0", [])), jr.add(jr.add(l_owner_view_x, jr.call(l_owner_mask_point, "getX_0", [])), jr.call(l_owner_mask_rectangle, "getWidth_0", [])), jr.add(jr.add(l_owner_view_y, jr.call(l_owner_mask_point, "getY_0", [])), jr.call(l_owner_mask_rectangle, "getHeight_0", [])), l_view_x, l_view_y, jr.add(l_view_x, jr.call(l_custom_game_layer, "getWidth_0", [])), jr.add(l_view_y, jr.call(l_custom_game_layer, "getHeight_0", []))]))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m7__iscollision2(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_owner_layer, l_collision_layer] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(l_owner_layer, l_collision_layer)) {
            True -&gt; {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -&gt; Nil
        }
            let l_custom_game_layer = l_collision_layer
            case jr.truth(jr.gt(jr.call(jr.get_field(jr.get_field(jr.call(l_custom_game_layer, "getCollidableInferface_0", []), "conditionWIthGroupActions"), "groupWithActionsList"), "size_0", []), jr.JInt(0))) {
            True -&gt; {
            case jr.truth(jr.ne(jr.aget(jr.call(l_owner_layer, "getGroupInterface_0", []), jr.JInt(0)), jr.aget(jr.call(l_collision_layer, "getGroupInterface_0", []), jr.JInt(0)))) {
                True -&gt; {
                let l_collision_mack_custom_game_layer = l_owner_layer
                let l_frame = jr.as_i(jr.call(jr.call(l_collision_mack_custom_game_layer, "getIndexedAnimationInterface_0", []), "getFrame_0", []))
                let l_owner_mask_rectangle = jr.aget(jr.aget(jr.get_field(l_collision_mack_custom_game_layer, "rectangleArrayOfArrays"), jr.get_field(jr.get_field(l_collision_mack_custom_game_layer, "gdObject"), "animation")), l_frame)
                let l_owner_mask_point = jr.call(l_owner_mask_rectangle, "getPoint_0", [])
                let l_owner_view_position = jr.call(l_owner_layer, "getViewPosition_0", [])
                let l_owner_view_x = jr.as_i(jr.call(l_owner_view_position, "getX_0", []))
                let l_owner_view_y = jr.as_i(jr.call(l_owner_view_position, "getY_0", []))
                let l_view_position = jr.call(l_custom_game_layer, "getViewPosition_0", [])
                let l_view_x = jr.as_i(jr.call(l_view_position, "getX_0", []))
                let l_view_y = jr.as_i(jr.call(l_view_position, "getY_0", []))
                case jr.truth(jr.call(l_custom_game_layer, "hasCollisionMask_0", [])) {
                    True -&gt; {
                    let l_frame2 = jr.as_i(jr.call(jr.call(l_custom_game_layer, "getIndexedAnimationInterface_0", []), "getFrame_0", []))
                    let l_mask_rectangle = jr.aget(jr.aget(jr.get_field(l_custom_game_layer, "rectangleArrayOfArrays"), jr.get_field(jr.get_field(l_custom_game_layer, "gdObject"), "animation")), l_frame2)
                    let l_mask_point = jr.call(l_mask_rectangle, "getPoint_0", [])
                    jr.ret(jr.call(jr.get_field(this, "rectangleCollisionUtil"), "isCollision_8", [jr.add(l_owner_view_x, jr.call(l_owner_mask_point, "getX_0", [])), jr.add(l_owner_view_y, jr.call(l_owner_mask_point, "getY_0", [])), jr.add(jr.add(l_owner_view_x, jr.call(l_owner_mask_point, "getX_0", [])), jr.call(l_owner_mask_rectangle, "getWidth_0", [])), jr.add(jr.add(l_owner_view_y, jr.call(l_owner_mask_point, "getY_0", [])), jr.call(l_owner_mask_rectangle, "getHeight_0", [])), jr.add(l_view_x, jr.call(l_mask_point, "getX_0", [])), jr.add(l_view_y, jr.call(l_mask_point, "getY_0", [])), jr.add(jr.add(l_view_x, jr.call(l_mask_point, "getX_0", [])), jr.call(l_mask_rectangle, "getWidth_0", [])), jr.add(jr.add(l_view_y, jr.call(l_mask_point, "getY_0", [])), jr.call(l_mask_rectangle, "getHeight_0", []))]))
                    Nil
                }
                    False -&gt; {
                    jr.ret(jr.call(jr.get_field(this, "rectangleCollisionUtil"), "isCollision_8", [jr.add(l_owner_view_x, jr.call(l_owner_mask_point, "getX_0", [])), jr.add(l_owner_view_y, jr.call(l_owner_mask_point, "getY_0", [])), jr.add(jr.add(l_owner_view_x, jr.call(l_owner_mask_point, "getX_0", [])), jr.call(l_owner_mask_rectangle, "getWidth_0", [])), jr.add(jr.add(l_owner_view_y, jr.call(l_owner_mask_point, "getY_0", [])), jr.call(l_owner_mask_rectangle, "getHeight_0", [])), l_view_x, l_view_y, jr.add(l_view_x, jr.call(l_custom_game_layer, "getWidth_0", [])), jr.add(l_view_y, jr.call(l_custom_game_layer, "getHeight_0", []))]))
                    Nil
                }
                }
                Nil
            }
                False -&gt; Nil
            }
            Nil
        }
            False -&gt; {
            Nil
        }
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m8__collide(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_owner_layer, l_collision_layer] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(l_collision_layer, "isDestroyed_0", [])) {
            True -&gt; {
            jr.ret(jr.JNull)
            Nil
        }
            False -&gt; Nil
        }
            case jr.truth(jr.call(l_owner_layer, "isDestroyed_0", [])) {
            True -&gt; {
            jr.ret(jr.JNull)
            Nil
        }
            False -&gt; Nil
        }
            case jr.truth(jr.gt(jr.call(jr.get_field(jr.get_field(this, "conditionWIthGroupActions"), "groupWithActionsList"), "size_0", []), jr.JInt(0))) {
            True -&gt; {
            let l_group_interface_array = jr.call(l_collision_layer, "getGroupInterface_0", [])
            let l_size = jr.as_i(jr.alen(l_group_interface_array))
            let l_index_of_group = jr.cell(jr.as_i(jr.JInt(0)))
            let l_node = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l_index_of_group, jr.as_i(jr.call(jr.get_field(jr.get_field(this, "conditionWIthGroupActions"), "groupWithActionsList"), "indexOf_1", [jr.aget(l_group_interface_array, jr.get(l_index))])))
                case jr.truth(jr.ge(jr.get(l_index_of_group), jr.JInt(0))) {
                    True -&gt; {
                    jr.set(l_node, jr.call(jr.get_field(jr.get_field(this, "conditionWIthGroupActions"), "actionForGroupsList"), "get_1", [jr.get(l_index_of_group)]))
                    case jr.truth(jr.JBool(True)) {
                        True -&gt; {
                        jr.throw(jr.new("RuntimeException", []))
                        Nil
                    }
                        False -&gt; Nil
                    }
                    let l_temp_game_layer_util = jr.call_static("TempGameLayerUtil", "getInstance_0", [])
                    jr.call(l_temp_game_layer_util, "clear_0", [])
                    jr.aset(jr.get_field(l_temp_game_layer_util, "gameLayerArray"), jr.JInt(0), l_owner_layer)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                    jr.aset(jr.get_field(l_temp_game_layer_util, "gameLayerArray"), jr.JInt(1), l_collision_layer)
                    jr.call(l_temp_game_layer_util, "clear2_0", [])
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
            Nil
        }
            False -&gt; {
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m9__iscollisioninterface(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_owner_layer, l_collidable_interface_composite_interface] = jargs
        jr.call_static("ForcedLogUtil", "log_2", [jr.JStr("No Longer Used"), this])
    jr.JBool(False)
}

fn c1_m10__collideinterface(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_owner_layer, l_collidable_interface_composite_interface] = jargs
        jr.call_static("ForcedLogUtil", "log_2", [jr.JStr("No Longer Used"), this])
    jr.JNull
}

fn c1_m13__paint(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_owner_layer, l_graphics] = jargs
        jr.try_catch(fn() {
            let l_custom_game_layer = l_owner_layer
            let l_frame = jr.as_i(jr.call(jr.call(l_custom_game_layer, "getIndexedAnimationInterface_0", []), "getFrame_0", []))
            let l_owner_mask_rectangle = jr.aget(jr.aget(jr.get_field(l_custom_game_layer, "rectangleArrayOfArrays"), jr.get_field(jr.get_field(l_custom_game_layer, "gdObject"), "animation")), l_frame)
            let l_owner_mask_point = jr.call(l_owner_mask_rectangle, "getPoint_0", [])
            let l_view_position = jr.call(l_owner_layer, "getViewPosition_0", [])
            let l_view_x = jr.as_i(jr.call(l_view_position, "getX_0", []))
            let l_view_y = jr.as_i(jr.call(l_view_position, "getY_0", []))
            jr.call(jr.get_field(this, "basicColorUtil"), "setBasicColorP_2", [l_graphics, jr.get_field(this, "COLLISION_MASK_COLOR")])
            jr.call(l_graphics, "drawRect_4", [jr.add(l_view_x, jr.call(l_owner_mask_point, "getX_0", [])), jr.add(l_view_y, jr.call(l_owner_mask_point, "getY_0", [])), jr.call(l_owner_mask_rectangle, "getWidth_0", []), jr.call(l_owner_mask_rectangle, "getHeight_0", [])])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDCustomMaskCollidableBehavior", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GDCustomMaskCollidableBehavior", "commonStrings"), "EXCEPTION"), jr.call(l_owner_layer, "getName_0", [])), this, jr.get_field(jr.get_inherited(this, "GDCustomMaskCollidableBehavior", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m14__tostring(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_owner_layer, l_collision_layer, l_string_builder] = jargs
        let l_size = jr.cell(jr.as_i(jr.alen(jr.call(l_owner_layer, "getGroupInterface_0", []))))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(l_string_builder, "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [jr.aget(jr.call(l_owner_layer, "getGroupInterface_0", []), jr.get(l_index))])])
            Nil
        })
            Nil
        }
        jr.call(l_string_builder, "append_1", [jr.JStr(" != ")])
        jr.set(l_size, jr.as_i(jr.alen(jr.call(l_collision_layer, "getGroupInterface_0", []))))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(l_string_builder, "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [jr.aget(jr.call(l_collision_layer, "getGroupInterface_0", []), jr.get(l_index))])])
            Nil
        })
            Nil
        }
    jr.call(l_string_builder, "toString_0", [])
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_collidable_behavior, l_collidable] = jargs
        jr.super_init("CollidableBaseBehavior", this, [l_collidable])
        c1_jfields(this)
        jr.set_field(this, "conditionWIthGroupActions", l_collidable_behavior)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDCustomMaskCollidableBehavior",
        "org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior",
        "CollidableBaseBehavior",
        [],
        False,
        [#("stringUtil", jr.JNull), #("rectangleCollisionUtil", jr.JNull), #("conditionWIthGroupActions", jr.JNull), #("COLLISION_MASK_COLOR", jr.JNull), #("basicColorUtil", jr.JNull)],
        [],
        [
            jr.Method("update_0", [], False, c1_m5__update), 
            jr.Method("isCollision_2", ["CollidableCompositeLayer", "CollidableCompositeLayer"], False, c1_m6__iscollision), 
            jr.Method("isCollision2_2", ["CollidableCompositeLayer", "CollidableCompositeLayer"], False, c1_m7__iscollision2), 
            jr.Method("collide_2", ["CollidableCompositeLayer", "CollidableCompositeLayer"], False, c1_m8__collide), 
            jr.Method("isCollisionInterface_2", ["CollidableCompositeLayer", "CollidableInterfaceCompositeInterface"], False, c1_m9__iscollisioninterface), 
            jr.Method("collideInterface_2", ["CollidableCompositeLayer", "CollidableInterfaceCompositeInterface"], False, c1_m10__collideinterface), 
            jr.Method("paint_2", ["CollidableCompositeLayer", "Graphics"], False, c1_m13__paint), 
            jr.Method("toString_3", ["CollidableCompositeLayer", "CollidableCompositeLayer", "StringMaker"], False, c1_m14__tostring), 
            jr.Method("jinit_2", ["GDConditionWithGroupActions", "boolean"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
