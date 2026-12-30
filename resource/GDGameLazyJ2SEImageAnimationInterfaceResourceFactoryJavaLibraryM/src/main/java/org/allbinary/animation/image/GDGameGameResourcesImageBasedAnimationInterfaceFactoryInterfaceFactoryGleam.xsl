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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "specialAnimationResources", jr.call_static("GD0SpecialAnimationResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "halfScale", jr.as_f(jr.div(jr.get_field(this, "scale"), jr.JFloat(2.0))))
    jr.set_field(this, "scaleTouchButtons", jr.as_f(jr.JFloat(1.0)))
    jr.set_field(this, "animationScale", jr.as_i(jr.JInt(1)))
    jr.set_field(this, "NaN", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "angleIncrement", jr.as_s(jr.JInt(1)))
    jr.set_field(this, "sequenceArray", jr.array_of("I", [jr.JInt(-1)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m9__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
        jr.call(this, "init_2", [jr.call_static("ImageCacheFactory", "getInstance_0", []), l_level])
    jr.JNull
}

fn c1_m10__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache, l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "isInitialized_0", [])) {
            True -&gt; {
            jr.ret(jr.JNull)
            Nil
        }
            False -&gt; Nil
        }
            jr.try_catch(fn() {
            let l_game_tick_display_info_singleton = jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", [])
            jr.call(this, "addInvader1SpriteAnimations_1", [l_image_cache])
            jr.call(this, "addInvader2SpriteAnimations_1", [l_image_cache])
            jr.call(this, "addInvader3SpriteAnimations_1", [l_image_cache])
            jr.call(this, "addShipSpriteAnimations_1", [l_image_cache])
            jr.call(this, "addBackgroundSpriteAnimations_1", [l_image_cache])
            jr.call(this, "addBulletSpriteAnimations_1", [l_image_cache])
            jr.call(this, "addLeftSpriteAnimations_1", [l_image_cache])
            jr.call(this, "addRightSpriteAnimations_1", [l_image_cache])
            jr.call(this, "addFireSpriteAnimations_1", [l_image_cache])
            jr.call(this, "addScoreTEXTTextObjectAnimations_1", [l_image_cache])
            jr.call(this, "addScoreNUMTextObjectAnimations_1", [l_image_cache])
            jr.call(this, "addUFOSpriteAnimations_1", [l_image_cache])
            jr.call(this, "addBombSpriteAnimations_1", [l_image_cache])
            jr.call(this, "addCountTextObjectAnimations_1", [l_image_cache])
            jr.call(this, "addBombTextNUMTextObjectAnimations_1", [l_image_cache])
            jr.call(this, "addBaseSpriteAnimations_1", [l_image_cache])
            jr.call(jr.new("GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", [jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "getHashtable_0", []), jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "getRectangleHashtable_0", []), jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "getRectangleArrayOfArraysHashtable_0", [])]), "init_1", [jr.JInt(-1)])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
            jr.call_super("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, "init_1", [l_level])
        jr.JNull
    })
}

fn c1_m14__addinvader1spriteanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__invader1_image_array = jr.call(jr.call(l_image_cache, "getHashtableP_0", []), "get_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER1_IMAGE_ARRAY_NAME")])
        case jr.truth(jr.eq(l__invader1_image_array, jr.JNull)) {
            True -&gt; {
            jr.throw(jr.new("Exception", [jr.JStr("Invader1ImageArray was null (This happens 1 time during the initial loading)")]))
            Nil
        }
            False -&gt; {
            jr.call(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "putF_3", [jr.JStr("Invader1ImageArray found"), this, jr.get_field(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "INIT")])
            Nil
        }
        }
        let l__invader1_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("LazyImageRotationAnimationFactory", [jr.JInt(1), jr.JInt(0), jr.new("AllBinaryJ2SEImageRotationAnimationFactory", [jr.aget(l__invader1_image_array, jr.JInt(0)), jr.call(jr.aget(l__invader1_image_array, jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(l__invader1_image_array, jr.JInt(0)), "getHeight_0", []), jr.get_field(this, "angleIncrement"), jr.new("IndexedAnimationBehaviorFactory", [jr.JInt(-1), jr.JInt(1000)]), jr.JBool(True)])])])
        let l__invader1_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER1_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__invader1_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER1_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__invader1_procedural_animation_interface_factory_interface_array])])
        let l__invader1_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.call(jr.aget(l__invader1_image_array, jr.JInt(0)), "getHeight_0", []), jr.call(jr.aget(l__invader1_image_array, jr.JInt(0)), "getHeight_0", [])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER1_RECTANGLE_NAME"), l__invader1_layer_info])
    jr.JNull
}

fn c1_m15__addinvader2spriteanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__invader2_image_array = jr.call(jr.call(l_image_cache, "getHashtableP_0", []), "get_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER2_IMAGE_ARRAY_NAME")])
        case jr.truth(jr.eq(l__invader2_image_array, jr.JNull)) {
            True -&gt; {
            jr.throw(jr.new("Exception", [jr.JStr("Invader2ImageArray was null (This happens 1 time during the initial loading)")]))
            Nil
        }
            False -&gt; {
            jr.call(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "putF_3", [jr.JStr("Invader2ImageArray found"), this, jr.get_field(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "INIT")])
            Nil
        }
        }
        let l__invader2_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("LazyImageRotationAnimationFactory", [jr.JInt(1), jr.JInt(1), jr.new("AllBinaryJ2SEImageRotationAnimationFactory", [jr.aget(l__invader2_image_array, jr.JInt(0)), jr.call(jr.aget(l__invader2_image_array, jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(l__invader2_image_array, jr.JInt(0)), "getHeight_0", []), jr.get_field(this, "angleIncrement"), jr.new("IndexedAnimationBehaviorFactory", [jr.JInt(1), jr.JInt(1000)]), jr.JBool(True)])])])
        let l__invader2_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER2_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__invader2_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER2_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__invader2_procedural_animation_interface_factory_interface_array])])
        let l__invader2_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.call(jr.aget(l__invader2_image_array, jr.JInt(0)), "getHeight_0", []), jr.call(jr.aget(l__invader2_image_array, jr.JInt(0)), "getHeight_0", [])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER2_RECTANGLE_NAME"), l__invader2_layer_info])
        let l_rectangle_array_of_arrays = jr.new_array("L", 2, [jr.JInt(1), jr.JInt(360)])
        let l_hack_scale = jr.as_f(jr.get_field(this, "scale"))
        let l__invader21_collision_mask = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale)), jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale))]), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(48), jr.JInt(0))), l_hack_scale)), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(48), jr.JInt(0))), l_hack_scale))])
        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index2), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.JInt(360)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                jr.aset(jr.aget(l_rectangle_array_of_arrays, jr.get(l_index2)), jr.get(l_index), l__invader21_collision_mask)
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangleArrayOfArrays_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER2_ANIMATION_NAME"), l_rectangle_array_of_arrays])
    jr.JNull
}

fn c1_m16__addinvader3spriteanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__invader3_image_array = jr.call(jr.call(l_image_cache, "getHashtableP_0", []), "get_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER3_IMAGE_ARRAY_NAME")])
        case jr.truth(jr.eq(l__invader3_image_array, jr.JNull)) {
            True -&gt; {
            jr.throw(jr.new("Exception", [jr.JStr("Invader3ImageArray was null (This happens 1 time during the initial loading)")]))
            Nil
        }
            False -&gt; {
            jr.call(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "putF_3", [jr.JStr("Invader3ImageArray found"), this, jr.get_field(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "INIT")])
            Nil
        }
        }
        let l__invader3_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("LazyImageRotationAnimationFactory", [jr.JInt(1), jr.JInt(2), jr.new("AllBinaryJ2SEImageRotationAnimationFactory", [jr.aget(l__invader3_image_array, jr.JInt(0)), jr.call(jr.aget(l__invader3_image_array, jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(l__invader3_image_array, jr.JInt(0)), "getHeight_0", []), jr.get_field(this, "angleIncrement"), jr.new("IndexedAnimationBehaviorFactory", [jr.JInt(1), jr.JInt(1000)]), jr.JBool(True)])])])
        let l__invader3_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER3_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__invader3_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER3_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__invader3_procedural_animation_interface_factory_interface_array])])
        let l__invader3_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.call(jr.aget(l__invader3_image_array, jr.JInt(0)), "getHeight_0", []), jr.call(jr.aget(l__invader3_image_array, jr.JInt(0)), "getHeight_0", [])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER3_RECTANGLE_NAME"), l__invader3_layer_info])
        let l_rectangle_array_of_arrays = jr.new_array("L", 2, [jr.JInt(1), jr.JInt(360)])
        let l_hack_scale = jr.as_f(jr.get_field(this, "scale"))
        let l__invader31_collision_mask = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale)), jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale))]), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(48), jr.JInt(0))), l_hack_scale)), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(48), jr.JInt(0))), l_hack_scale))])
        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index2), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.JInt(360)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.aget(l_rectangle_array_of_arrays, jr.get(l_index2)), jr.get(l_index), l__invader31_collision_mask)
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangleArrayOfArrays_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER3_ANIMATION_NAME"), l_rectangle_array_of_arrays])
    jr.JNull
}

fn c1_m17__addshipspriteanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__ship_image_array = jr.call(jr.call(l_image_cache, "getHashtableP_0", []), "get_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SHIP_IMAGE_ARRAY_NAME")])
        case jr.truth(jr.eq(l__ship_image_array, jr.JNull)) {
            True -&gt; {
            jr.throw(jr.new("Exception", [jr.JStr("ShipImageArray was null (This happens 1 time during the initial loading)")]))
            Nil
        }
            False -&gt; {
            jr.call(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "putF_3", [jr.JStr("ShipImageArray found"), this, jr.get_field(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "INIT")])
            Nil
        }
        }
        let l__ship_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("LazyImageRotationAnimationFactory", [jr.JInt(1), jr.JInt(3), jr.new("AllBinaryJ2SEImageRotationAnimationFactory", [jr.aget(l__ship_image_array, jr.JInt(0)), jr.call(jr.aget(l__ship_image_array, jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(l__ship_image_array, jr.JInt(0)), "getHeight_0", []), jr.get_field(this, "angleIncrement"), jr.new("IndexedAnimationBehaviorFactory", [jr.JInt(1), jr.JInt(1000)]), jr.JBool(True)])])])
        let l__ship_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SHIP_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__ship_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SHIP_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__ship_procedural_animation_interface_factory_interface_array])])
        let l__ship_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.call(jr.aget(l__ship_image_array, jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(l__ship_image_array, jr.JInt(0)), "getHeight_0", [])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SHIP_RECTANGLE_NAME"), l__ship_layer_info])
    jr.JNull
}

fn c1_m18__addbackgroundspriteanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__background_image_array = jr.call(jr.call(l_image_cache, "getHashtableP_0", []), "get_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_IMAGE_ARRAY_NAME")])
        case jr.truth(jr.eq(l__background_image_array, jr.JNull)) {
            True -&gt; {
            jr.throw(jr.new("Exception", [jr.JStr("BackgroundImageArray was null (This happens 1 time during the initial loading)")]))
            Nil
        }
            False -&gt; {
            jr.call(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "putF_3", [jr.JStr("BackgroundImageArray found"), this, jr.get_field(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "INIT")])
            Nil
        }
        }
        let l__background_animation_interface_factory_interface_array = jr.array_of("L", [jr.new_with("GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1", this, [], [jr.JInt(1), jr.JInt(4), jr.new("AllBinaryJ2SEImageRotationAnimationFactory", [jr.aget(l__background_image_array, jr.JInt(0)), jr.call(jr.aget(l__background_image_array, jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(l__background_image_array, jr.JInt(0)), "getHeight_0", []), jr.get_field(this, "angleIncrement"), jr.new("IndexedAnimationBehaviorFactory", [jr.JInt(1), jr.JInt(1000)]), jr.JBool(True)])])])
        let l__background_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__background_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__background_procedural_animation_interface_factory_interface_array])])
        let l__background_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.JInt(1000), jr.JInt(600)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_RECTANGLE_NAME"), l__background_layer_info])
        let l_rectangle_array_of_arrays = jr.new_array("L", 2, [jr.JInt(1), jr.JInt(360)])
        let l_auto_scale = jr.as_f(jr.JFloat(1.0))
        let l_new_x = jr.as_f(jr.div(jr.sub(jr.mul(jr.to_f(jr.call(l__background_layer_info, "getWidth_0", [])), jr.JFloat(1.44)), jr.to_f(jr.call(l__background_layer_info, "getWidth_0", []))), jr.JFloat(2.0)))
        let l_new_y = jr.as_f(jr.div(jr.sub(jr.mul(jr.to_f(jr.call(l__background_layer_info, "getHeight_0", [])), jr.JFloat(1.44)), jr.to_f(jr.call(l__background_layer_info, "getHeight_0", []))), jr.JFloat(2.0)))
        let l__background_rotation_collision_mask = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.to_i(jr.mul(jr.mul(l_new_x, jr.JFloat(3.0)), l_auto_scale)), jr.to_i(jr.mul(jr.mul(l_new_y, jr.JFloat(3.0)), l_auto_scale))]), jr.to_i(jr.mul(jr.to_f(jr.mul(jr.call(l__background_layer_info, "getWidth_0", []), jr.JInt(3))), l_auto_scale)), jr.to_i(jr.mul(jr.to_f(jr.mul(jr.call(l__background_layer_info, "getHeight_0", []), jr.JInt(3))), l_auto_scale))])
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index2), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.JInt(360)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.aget(l_rectangle_array_of_arrays, jr.get(l_index2)), jr.get(l_index), l__background_rotation_collision_mask)
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangleArrayOfArrays_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_ANIMATION_NAME"), l_rectangle_array_of_arrays])
    jr.JNull
}

fn c1_m19__addbulletspriteanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__bullet_image_array = jr.call(jr.call(l_image_cache, "getHashtableP_0", []), "get_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BULLET_IMAGE_ARRAY_NAME")])
        case jr.truth(jr.eq(l__bullet_image_array, jr.JNull)) {
            True -&gt; {
            jr.throw(jr.new("Exception", [jr.JStr("BulletImageArray was null (This happens 1 time during the initial loading)")]))
            Nil
        }
            False -&gt; {
            jr.call(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "putF_3", [jr.JStr("BulletImageArray found"), this, jr.get_field(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "INIT")])
            Nil
        }
        }
        let l__bullet_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("LazyImageRotationAnimationFactory", [jr.JInt(1), jr.JInt(5), jr.new("AllBinaryJ2SEImageRotationAnimationFactory", [jr.aget(l__bullet_image_array, jr.JInt(0)), jr.call(jr.aget(l__bullet_image_array, jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(l__bullet_image_array, jr.JInt(0)), "getHeight_0", []), jr.get_field(this, "angleIncrement"), jr.new("IndexedAnimationBehaviorFactory", [jr.JInt(1), jr.JInt(1000)]), jr.JBool(True)])])])
        let l__bullet_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BULLET_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__bullet_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BULLET_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__bullet_procedural_animation_interface_factory_interface_array])])
        let l__bullet_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.call(jr.aget(l__bullet_image_array, jr.JInt(0)), "getHeight_0", []), jr.call(jr.aget(l__bullet_image_array, jr.JInt(0)), "getHeight_0", [])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BULLET_RECTANGLE_NAME"), l__bullet_layer_info])
        let l_rectangle_array_of_arrays = jr.new_array("L", 2, [jr.JInt(1), jr.JInt(360)])
        let l_hack_scale = jr.as_f(jr.get_field(this, "scale"))
        let l__bullet1_collision_mask = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale)), jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale))]), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(8), jr.JInt(0))), l_hack_scale)), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(8), jr.JInt(0))), l_hack_scale))])
        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index2), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.JInt(360)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.aget(l_rectangle_array_of_arrays, jr.get(l_index2)), jr.get(l_index), l__bullet1_collision_mask)
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangleArrayOfArrays_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BULLET_ANIMATION_NAME"), l_rectangle_array_of_arrays])
    jr.JNull
}

fn c1_m20__addleftspriteanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__left_image_array = jr.call(jr.call(l_image_cache, "getHashtableP_0", []), "get_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "LEFT_IMAGE_ARRAY_NAME")])
        case jr.truth(jr.eq(l__left_image_array, jr.JNull)) {
            True -&gt; {
            jr.throw(jr.new("Exception", [jr.JStr("LeftImageArray was null (This happens 1 time during the initial loading)")]))
            Nil
        }
            False -&gt; {
            jr.call(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "putF_3", [jr.JStr("LeftImageArray found"), this, jr.get_field(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "INIT")])
            Nil
        }
        }
        let l__left_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("LazyImageRotationAnimationFactory", [jr.JInt(1), jr.JInt(6), jr.new("AllBinaryJ2SEImageRotationAnimationFactory", [jr.aget(l__left_image_array, jr.JInt(0)), jr.call(jr.aget(l__left_image_array, jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(l__left_image_array, jr.JInt(0)), "getHeight_0", []), jr.get_field(this, "angleIncrement"), jr.new("IndexedAnimationBehaviorFactory", [jr.JInt(1), jr.JInt(1000)]), jr.JBool(True)])])])
        let l__left_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "LEFT_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__left_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "LEFT_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__left_procedural_animation_interface_factory_interface_array])])
        let l__left_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.JInt(128), jr.JInt(128)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "LEFT_RECTANGLE_NAME"), l__left_layer_info])
        let l_rectangle_array_of_arrays = jr.new_array("L", 2, [jr.JInt(1), jr.JInt(360)])
        let l_auto_scale = jr.as_f(jr.JFloat(1.0))
        let l_new_x = jr.as_f(jr.div(jr.sub(jr.mul(jr.to_f(jr.call(l__left_layer_info, "getWidth_0", [])), jr.JFloat(1.44)), jr.to_f(jr.call(l__left_layer_info, "getWidth_0", []))), jr.JFloat(2.0)))
        let l_new_y = jr.as_f(jr.div(jr.sub(jr.mul(jr.to_f(jr.call(l__left_layer_info, "getHeight_0", [])), jr.JFloat(1.44)), jr.to_f(jr.call(l__left_layer_info, "getHeight_0", []))), jr.JFloat(2.0)))
        let l__left_rotation_collision_mask = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.to_i(jr.mul(jr.mul(l_new_x, jr.JFloat(3.0)), l_auto_scale)), jr.to_i(jr.mul(jr.mul(l_new_y, jr.JFloat(3.0)), l_auto_scale))]), jr.to_i(jr.mul(jr.to_f(jr.mul(jr.call(l__left_layer_info, "getWidth_0", []), jr.JInt(3))), l_auto_scale)), jr.to_i(jr.mul(jr.to_f(jr.mul(jr.call(l__left_layer_info, "getHeight_0", []), jr.JInt(3))), l_auto_scale))])
        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index2), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.JInt(360)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.aget(l_rectangle_array_of_arrays, jr.get(l_index2)), jr.get(l_index), l__left_rotation_collision_mask)
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangleArrayOfArrays_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "LEFT_ANIMATION_NAME"), l_rectangle_array_of_arrays])
    jr.JNull
}

fn c1_m21__addrightspriteanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__right_image_array = jr.call(jr.call(l_image_cache, "getHashtableP_0", []), "get_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "RIGHT_IMAGE_ARRAY_NAME")])
        case jr.truth(jr.eq(l__right_image_array, jr.JNull)) {
            True -&gt; {
            jr.throw(jr.new("Exception", [jr.JStr("RightImageArray was null (This happens 1 time during the initial loading)")]))
            Nil
        }
            False -&gt; {
            jr.call(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "putF_3", [jr.JStr("RightImageArray found"), this, jr.get_field(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "INIT")])
            Nil
        }
        }
        let l__right_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("LazyImageRotationAnimationFactory", [jr.JInt(1), jr.JInt(7), jr.new("AllBinaryJ2SEImageRotationAnimationFactory", [jr.aget(l__right_image_array, jr.JInt(0)), jr.call(jr.aget(l__right_image_array, jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(l__right_image_array, jr.JInt(0)), "getHeight_0", []), jr.get_field(this, "angleIncrement"), jr.new("IndexedAnimationBehaviorFactory", [jr.JInt(1), jr.JInt(1000)]), jr.JBool(True)])])])
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        let l__right_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "RIGHT_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__right_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "RIGHT_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__right_procedural_animation_interface_factory_interface_array])])
        let l__right_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.JInt(128), jr.JInt(128)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "RIGHT_RECTANGLE_NAME"), l__right_layer_info])
        let l_rectangle_array_of_arrays = jr.new_array("L", 2, [jr.JInt(1), jr.JInt(360)])
        let l_hack_scale = jr.as_f(jr.get_field(this, "scale"))
        let l__right1_collision_mask = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale)), jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale))]), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(512), jr.JInt(0))), l_hack_scale)), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(512), jr.JInt(0))), l_hack_scale))])
        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index2), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.JInt(360)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.aget(l_rectangle_array_of_arrays, jr.get(l_index2)), jr.get(l_index), l__right1_collision_mask)
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangleArrayOfArrays_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "RIGHT_ANIMATION_NAME"), l_rectangle_array_of_arrays])
    jr.JNull
}

fn c1_m22__addfirespriteanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__fire_image_array = jr.call(jr.call(l_image_cache, "getHashtableP_0", []), "get_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "FIRE_IMAGE_ARRAY_NAME")])
        case jr.truth(jr.eq(l__fire_image_array, jr.JNull)) {
            True -&gt; {
            jr.throw(jr.new("Exception", [jr.JStr("FireImageArray was null (This happens 1 time during the initial loading)")]))
            Nil
        }
            False -&gt; {
            jr.call(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "putF_3", [jr.JStr("FireImageArray found"), this, jr.get_field(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "INIT")])
            Nil
        }
        }
        let l__fire_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("LazyImageRotationAnimationFactory", [jr.JInt(1), jr.JInt(8), jr.new("AllBinaryJ2SEImageRotationAnimationFactory", [jr.aget(l__fire_image_array, jr.JInt(0)), jr.call(jr.aget(l__fire_image_array, jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(l__fire_image_array, jr.JInt(0)), "getHeight_0", []), jr.get_field(this, "angleIncrement"), jr.new("IndexedAnimationBehaviorFactory", [jr.JInt(1), jr.JInt(1000)]), jr.JBool(True)])])])
        let l__fire_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "FIRE_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__fire_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "FIRE_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__fire_procedural_animation_interface_factory_interface_array])])
        let l__fire_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.JInt(128), jr.JInt(128)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "FIRE_RECTANGLE_NAME"), l__fire_layer_info])
        let l_rectangle_array_of_arrays = jr.new_array("L", 2, [jr.JInt(1), jr.JInt(360)])
        let l_auto_scale = jr.as_f(jr.JFloat(1.0))
        let l_new_x = jr.as_f(jr.div(jr.sub(jr.mul(jr.to_f(jr.call(l__fire_layer_info, "getWidth_0", [])), jr.JFloat(1.44)), jr.to_f(jr.call(l__fire_layer_info, "getWidth_0", []))), jr.JFloat(2.0)))
        let l_new_y = jr.as_f(jr.div(jr.sub(jr.mul(jr.to_f(jr.call(l__fire_layer_info, "getHeight_0", [])), jr.JFloat(1.44)), jr.to_f(jr.call(l__fire_layer_info, "getHeight_0", []))), jr.JFloat(2.0)))
        let l__fire_rotation_collision_mask = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.to_i(jr.mul(jr.mul(l_new_x, jr.JFloat(3.0)), l_auto_scale)), jr.to_i(jr.mul(jr.mul(l_new_y, jr.JFloat(3.0)), l_auto_scale))]), jr.to_i(jr.mul(jr.to_f(jr.mul(jr.call(l__fire_layer_info, "getWidth_0", []), jr.JInt(3))), l_auto_scale)), jr.to_i(jr.mul(jr.to_f(jr.mul(jr.call(l__fire_layer_info, "getHeight_0", []), jr.JInt(3))), l_auto_scale))])
        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index2), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.JInt(360)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.aget(l_rectangle_array_of_arrays, jr.get(l_index2)), jr.get(l_index), l__fire_rotation_collision_mask)
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangleArrayOfArrays_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "FIRE_ANIMATION_NAME"), l_rectangle_array_of_arrays])
    jr.JNull
}

fn c1_m23__addscoretexttextobjectanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__score_t_e_x_t_text_animation_size = jr.as_i(jr.div(jr.mul(jr.JInt(20), jr.JInt(3)), jr.JInt(2)))
        let l__score_t_e_x_t_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("CustomTextAnimationFactory", [jr.JStr("SCORE:"), l__score_t_e_x_t_text_animation_size, jr.call_static("AnimationBehaviorFactory", "getInstance_0", [])])])
        let l__score_t_e_x_t_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SCORETEXT_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__score_t_e_x_t_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SCORETEXT_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__score_t_e_x_t_procedural_animation_interface_factory_interface_array])])
        let l__score_t_e_x_t_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.mul(l__score_t_e_x_t_text_animation_size, jr.sub(jr.JInt(12), jr.JInt(1))), l__score_t_e_x_t_text_animation_size])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SCORETEXT_RECTANGLE_NAME"), l__score_t_e_x_t_layer_info])
    jr.JNull
}

fn c1_m24__addscorenumtextobjectanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__score_n_u_m_text_animation_size = jr.as_i(jr.div(jr.mul(jr.JInt(20), jr.JInt(3)), jr.JInt(2)))
        let l__score_n_u_m_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("CustomTextAnimationFactory", [jr.JStr("00000"), l__score_n_u_m_text_animation_size, jr.call_static("AnimationBehaviorFactory", "getInstance_0", [])])])
        let l__score_n_u_m_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SCORENUM_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__score_n_u_m_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SCORENUM_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__score_n_u_m_procedural_animation_interface_factory_interface_array])])
        let l__score_n_u_m_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.mul(l__score_n_u_m_text_animation_size, jr.sub(jr.JInt(12), jr.JInt(1))), l__score_n_u_m_text_animation_size])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SCORENUM_RECTANGLE_NAME"), l__score_n_u_m_layer_info])
    jr.JNull
}

fn c1_m25__addufospriteanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    let assert [l_image_cache] = jargs
        let l__u_f_o_image_array = jr.call(jr.call(l_image_cache, "getHashtableP_0", []), "get_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "UFO_IMAGE_ARRAY_NAME")])
        case jr.truth(jr.eq(l__u_f_o_image_array, jr.JNull)) {
            True -&gt; {
            jr.throw(jr.new("Exception", [jr.JStr("UFOImageArray was null (This happens 1 time during the initial loading)")]))
            Nil
        }
            False -&gt; {
            jr.call(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "putF_3", [jr.JStr("UFOImageArray found"), this, jr.get_field(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "INIT")])
            Nil
        }
        }
        let l__u_f_o_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("LazyImageRotationAnimationFactory", [jr.JInt(1), jr.JInt(11), jr.new("AllBinaryJ2SEImageRotationAnimationFactory", [jr.aget(l__u_f_o_image_array, jr.JInt(0)), jr.call(jr.aget(l__u_f_o_image_array, jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(l__u_f_o_image_array, jr.JInt(0)), "getHeight_0", []), jr.get_field(this, "angleIncrement"), jr.new("IndexedAnimationBehaviorFactory", [jr.JInt(1), jr.JInt(1000)]), jr.JBool(True)])])])
        let l__u_f_o_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "UFO_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__u_f_o_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "UFO_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__u_f_o_procedural_animation_interface_factory_interface_array])])
        let l__u_f_o_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.call(jr.aget(l__u_f_o_image_array, jr.JInt(0)), "getHeight_0", []), jr.call(jr.aget(l__u_f_o_image_array, jr.JInt(0)), "getHeight_0", [])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "UFO_RECTANGLE_NAME"), l__u_f_o_layer_info])
        let l_rectangle_array_of_arrays = jr.new_array("L", 2, [jr.JInt(1), jr.JInt(360)])
        let l_hack_scale = jr.as_f(jr.get_field(this, "scale"))
        let l__u_f_o1_collision_mask = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale)), jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale))]), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(64), jr.JInt(0))), l_hack_scale)), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(64), jr.JInt(0))), l_hack_scale))])
        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index2), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.JInt(360)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.aget(l_rectangle_array_of_arrays, jr.get(l_index2)), jr.get(l_index), l__u_f_o1_collision_mask)
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangleArrayOfArrays_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "UFO_ANIMATION_NAME"), l_rectangle_array_of_arrays])
    jr.JNull
}

fn c1_m26__addbombspriteanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__bomb_image_array = jr.call(jr.call(l_image_cache, "getHashtableP_0", []), "get_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMB_IMAGE_ARRAY_NAME")])
        case jr.truth(jr.eq(l__bomb_image_array, jr.JNull)) {
            True -&gt; {
            jr.throw(jr.new("Exception", [jr.JStr("BombImageArray was null (This happens 1 time during the initial loading)")]))
            Nil
        }
            False -&gt; {
            jr.call(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "putF_3", [jr.JStr("BombImageArray found"), this, jr.get_field(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "INIT")])
            Nil
        }
        }
        let l__bomb_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("LazyImageRotationAnimationFactory", [jr.JInt(1), jr.JInt(12), jr.new("AllBinaryJ2SEImageRotationAnimationFactory", [jr.aget(l__bomb_image_array, jr.JInt(0)), jr.call(jr.aget(l__bomb_image_array, jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(l__bomb_image_array, jr.JInt(0)), "getHeight_0", []), jr.get_field(this, "angleIncrement"), jr.new("IndexedAnimationBehaviorFactory", [jr.JInt(1), jr.JInt(1000)]), jr.JBool(True)])])])
        let l__bomb_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMB_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__bomb_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMB_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__bomb_procedural_animation_interface_factory_interface_array])])
        let l__bomb_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.call(jr.aget(l__bomb_image_array, jr.JInt(0)), "getHeight_0", []), jr.call(jr.aget(l__bomb_image_array, jr.JInt(0)), "getHeight_0", [])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMB_RECTANGLE_NAME"), l__bomb_layer_info])
        let l_rectangle_array_of_arrays = jr.new_array("L", 2, [jr.JInt(1), jr.JInt(360)])
        let l_hack_scale = jr.as_f(jr.get_field(this, "scale"))
        let l__bomb1_collision_mask = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale)), jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale))]), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(16), jr.JInt(0))), l_hack_scale)), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(16), jr.JInt(0))), l_hack_scale))])
        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index2), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.JInt(360)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.aget(l_rectangle_array_of_arrays, jr.get(l_index2)), jr.get(l_index), l__bomb1_collision_mask)
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangleArrayOfArrays_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMB_ANIMATION_NAME"), l_rectangle_array_of_arrays])
    jr.JNull
}

fn c1_m27__addcounttextobjectanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__count_text_animation_size = jr.as_i(jr.div(jr.mul(jr.JInt(20), jr.JInt(3)), jr.JInt(2)))
        let l__count_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("CustomTextAnimationFactory", [jr.JStr("24"), l__count_text_animation_size, jr.call_static("AnimationBehaviorFactory", "getInstance_0", [])])])
        let l__count_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "COUNT_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__count_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "COUNT_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__count_procedural_animation_interface_factory_interface_array])])
        let l__count_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.mul(l__count_text_animation_size, jr.sub(jr.JInt(12), jr.JInt(1))), l__count_text_animation_size])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "COUNT_RECTANGLE_NAME"), l__count_layer_info])
    jr.JNull
}

fn c1_m28__addbombtextnumtextobjectanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__bomb_text_n_u_m_text_animation_size = jr.as_i(jr.div(jr.mul(jr.JInt(20), jr.JInt(3)), jr.JInt(2)))
        let l__bomb_text_n_u_m_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("CustomTextAnimationFactory", [jr.JStr("Text"), l__bomb_text_n_u_m_text_animation_size, jr.call_static("AnimationBehaviorFactory", "getInstance_0", [])])])
        let l__bomb_text_n_u_m_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMBTEXTNUM_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__bomb_text_n_u_m_animation_interface_factory_interface_array])])
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__bomb_text_n_u_m_procedural_animation_interface_factory_interface_array])])
        let l__bomb_text_n_u_m_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.mul(l__bomb_text_n_u_m_text_animation_size, jr.sub(jr.JInt(12), jr.JInt(1))), l__bomb_text_n_u_m_text_animation_size])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMBTEXTNUM_RECTANGLE_NAME"), l__bomb_text_n_u_m_layer_info])
    jr.JNull
}

fn c1_m29__addbasespriteanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__base_image_array = jr.call(jr.call(l_image_cache, "getHashtableP_0", []), "get_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BASE_IMAGE_ARRAY_NAME")])
        case jr.truth(jr.eq(l__base_image_array, jr.JNull)) {
            True -&gt; {
            jr.throw(jr.new("Exception", [jr.JStr("BaseImageArray was null (This happens 1 time during the initial loading)")]))
            Nil
        }
            False -&gt; {
            jr.call(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "putF_3", [jr.JStr("BaseImageArray found"), this, jr.get_field(jr.get_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "INIT")])
            Nil
        }
        }
        let l__base_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("LazyImageRotationAnimationFactory", [jr.JInt(1), jr.JInt(15), jr.new("AllBinaryJ2SEImageRotationAnimationFactory", [jr.aget(l__base_image_array, jr.JInt(0)), jr.call(jr.aget(l__base_image_array, jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(l__base_image_array, jr.JInt(0)), "getHeight_0", []), jr.get_field(this, "angleIncrement"), jr.new("IndexedAnimationBehaviorFactory", [jr.JInt(1), jr.JInt(1000)]), jr.JBool(True)])])])
        let l__base_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BASE_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__base_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BASE_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__base_procedural_animation_interface_factory_interface_array])])
        let l__base_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.call(jr.aget(l__base_image_array, jr.JInt(0)), "getHeight_0", []), jr.call(jr.aget(l__base_image_array, jr.JInt(0)), "getHeight_0", [])])
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BASE_RECTANGLE_NAME"), l__base_layer_info])
        let l_rectangle_array_of_arrays = jr.new_array("L", 2, [jr.JInt(1), jr.JInt(360)])
        let l_hack_scale = jr.as_f(jr.get_field(this, "scale"))
        let l__base1_collision_mask = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale)), jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale))]), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(5), jr.JInt(0))), l_hack_scale)), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(8), jr.JInt(0))), l_hack_scale))])
        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index2), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.JInt(360)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.aget(l_rectangle_array_of_arrays, jr.get(l_index2)), jr.get(l_index), l__base1_collision_mask)
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.call_inherited(this, "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangleArrayOfArrays_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BASE_ANIMATION_NAME"), l_rectangle_array_of_arrays])
    jr.JNull
}

fn c1_m30__isloadinglevel(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(jr.eq(l_level, jr.call(jr.get_field(jr.call_static("ResourceLoadingLevelFactory", "getInstance_0", []), "LOAD_GAME"), "getLevel_0", []))) {
            True -&gt; {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -&gt; {
            jr.ret(jr.call_super("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, "isLoadingLevel_1", [l_level]))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m31__isfeature(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
            let l_features = jr.call_static("Features", "getInstance_0", [])
            case jr.truth(case jr.truth(case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(jr.call_static("GraphicsFeatureFactory", "getInstance_0", []), "IMAGE_GRAPHICS")])) { True -&gt; jr.call(l_features, "isFeature_1", [jr.get_field(jr.call_static("GraphicsFeatureFactory", "getInstance_0", []), "IMAGE_TO_ARRAY_GRAPHICS")]) False -&gt; jr.JBool(False) }) { True -&gt; jr.not(jr.call(l_features, "isDefault_1", [jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL")])) False -&gt; jr.JBool(False) }) {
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

fn c1_m32__addrectangles(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, [jr.JStr("Game Image Animations"), jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []), jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []), jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", [])])
        c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "BaseResourceAnimationInterfaceFactoryInterfaceFactory",
        [],
        False,
        [#("stringUtil", jr.JNull), #("pointFactory", jr.JNull), #("specialAnimationResources", jr.JNull), #("scale", jr.JFloat(0.0)), #("halfScale", jr.JFloat(0.0)), #("scaleTouchButtons", jr.JFloat(0.0)), #("animationScale", jr.JInt(0)), #("NaN", jr.JInt(0)), #("angleIncrement", jr.JShort(0)), #("sequenceArray", jr.JNull)],
        [],
        [
            jr.Method("init_1", ["int"], False, c1_m9__init), 
            jr.Method("init_2", ["ImageCache", "int"], False, c1_m10__init), 
            jr.Method("addInvader1SpriteAnimations_1", ["ImageCache"], False, c1_m14__addinvader1spriteanimations), 
            jr.Method("addInvader2SpriteAnimations_1", ["ImageCache"], False, c1_m15__addinvader2spriteanimations), 
            jr.Method("addInvader3SpriteAnimations_1", ["ImageCache"], False, c1_m16__addinvader3spriteanimations), 
            jr.Method("addShipSpriteAnimations_1", ["ImageCache"], False, c1_m17__addshipspriteanimations), 
            jr.Method("addBackgroundSpriteAnimations_1", ["ImageCache"], False, c1_m18__addbackgroundspriteanimations), 
            jr.Method("addBulletSpriteAnimations_1", ["ImageCache"], False, c1_m19__addbulletspriteanimations), 
            jr.Method("addLeftSpriteAnimations_1", ["ImageCache"], False, c1_m20__addleftspriteanimations), 
            jr.Method("addRightSpriteAnimations_1", ["ImageCache"], False, c1_m21__addrightspriteanimations), 
            jr.Method("addFireSpriteAnimations_1", ["ImageCache"], False, c1_m22__addfirespriteanimations), 
            jr.Method("addScoreTEXTTextObjectAnimations_1", ["ImageCache"], False, c1_m23__addscoretexttextobjectanimations), 
            jr.Method("addScoreNUMTextObjectAnimations_1", ["ImageCache"], False, c1_m24__addscorenumtextobjectanimations), 
            jr.Method("addUFOSpriteAnimations_1", ["ImageCache"], False, c1_m25__addufospriteanimations), 
            jr.Method("addBombSpriteAnimations_1", ["ImageCache"], False, c1_m26__addbombspriteanimations), 
            jr.Method("addCountTextObjectAnimations_1", ["ImageCache"], False, c1_m27__addcounttextobjectanimations), 
            jr.Method("addBombTextNUMTextObjectAnimations_1", ["ImageCache"], False, c1_m28__addbombtextnumtextobjectanimations), 
            jr.Method("addBaseSpriteAnimations_1", ["ImageCache"], False, c1_m29__addbasespriteanimations), 
            jr.Method("isLoadingLevel_1", ["int"], False, c1_m30__isloadinglevel), 
            jr.Method("isFeature_0", [], False, c1_m31__isfeature), 
            jr.Method("addRectangles_0", [], False, c1_m32__addrectangles), 
            jr.Method("jinit_0", [], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m1__setinitialscale(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_scale_properties] = jargs
                let l_scale_properties1 = jr.new("ScaleProperties", [])
                jr.set_field(l_scale_properties1, "shouldScale", jr.get_field(l_scale_properties, "shouldScale"))
                jr.set_field(l_scale_properties1, "scaleX", jr.div(jr.mul(jr.get_field(l_scale_properties, "scaleX"), jr.JInt(116)), jr.JInt(100)))
                jr.set_field(l_scale_properties1, "scaleY", jr.div(jr.mul(jr.get_field(l_scale_properties, "scaleY"), jr.JInt(116)), jr.JInt(100)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                jr.set_field(l_scale_properties1, "scaleWidth", jr.div(jr.mul(jr.get_field(l_scale_properties, "scaleWidth"), jr.JInt(116)), jr.JInt(100)))
                jr.set_field(l_scale_properties1, "scaleHeight", jr.div(jr.mul(jr.get_field(l_scale_properties, "scaleHeight"), jr.JInt(116)), jr.JInt(100)))
                jr.call_super("LazyImageRotationAnimationFactory", this, "setInitialScale_1", [l_scale_properties1])
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("LazyImageRotationAnimationFactory", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1",
        "org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1",
        "LazyImageRotationAnimationFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("setInitialScale_1", ["ScaleProperties"], False, c2_m1__setinitialscale), 
            jr.Method("jinit_3", ["Object", "Object", "Object"], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "specialAnimationResources", jr.call_static("GD1SpecialAnimationResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "halfScale", jr.as_f(jr.div(jr.get_field(this, "scale"), jr.JFloat(2.0))))
    jr.set_field(this, "scaleTouchButtons", jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)])))
    jr.set_field(this, "animationScale", jr.as_i(jr.JInt(1)))
    jr.set_field(this, "NaN", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "angleIncrement", jr.as_s(jr.JInt(1)))
    jr.set_field(this, "sequenceArray", jr.array_of("I", [jr.JInt(-1)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m9__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
        jr.call(this, "init_2", [jr.call_static("ImageCacheFactory", "getInstance_0", []), l_level])
    jr.JNull
}

fn c1_m10__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache, l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "isInitialized_0", [])) {
            True -&gt; {
            jr.ret(jr.JNull)
            Nil
        }
            False -&gt; Nil
        }
            jr.try_catch(fn() {
            let l_game_tick_display_info_singleton = jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", [])
            jr.call(this, "addBackgroundSpriteAnimations_1", [l_image_cache])
            jr.call(this, "addTitleTextObjectAnimations_1", [l_image_cache])
            jr.call(this, "addInstruction1TextObjectAnimations_1", [l_image_cache])
            jr.call(this, "addInstruction2TextObjectAnimations_1", [l_image_cache])
            jr.call(this, "addInstruction1bTextObjectAnimations_1", [l_image_cache])
            jr.call(jr.new("GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", [jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "getHashtable_0", []), jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "getRectangleHashtable_0", []), jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "getRectangleArrayOfArraysHashtable_0", [])]), "init_1", [jr.JInt(-1)])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
            jr.call_super("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, "init_1", [l_level])
        jr.JNull
    })
}

fn c1_m14__addbackgroundspriteanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__background_image_array = jr.call(jr.call(l_image_cache, "getHashtableP_0", []), "get_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_IMAGE_ARRAY_NAME")])
        case jr.truth(jr.eq(l__background_image_array, jr.JNull)) {
            True -&gt; {
            jr.throw(jr.new("Exception", [jr.JStr("BackgroundImageArray was null (This happens 1 time during the initial loading)")]))
            Nil
        }
            False -&gt; {
            jr.call(jr.get_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "putF_3", [jr.JStr("BackgroundImageArray found"), this, jr.get_field(jr.get_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "INIT")])
            Nil
        }
        }
        let l__background_animation_interface_factory_interface_array = jr.array_of("L", [jr.new_with("GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1", this, [], [jr.JInt(2), jr.JInt(0), jr.new("AllBinaryJ2SEImageRotationAnimationFactory", [jr.aget(l__background_image_array, jr.JInt(0)), jr.call(jr.aget(l__background_image_array, jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(l__background_image_array, jr.JInt(0)), "getHeight_0", []), jr.get_field(this, "angleIncrement"), jr.new("IndexedAnimationBehaviorFactory", [jr.JInt(1), jr.JInt(1000)]), jr.JBool(True)])])])
        let l__background_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__background_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__background_procedural_animation_interface_factory_interface_array])])
        let l__background_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.JInt(1077), jr.JInt(557)])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_RECTANGLE_NAME"), l__background_layer_info])
        let l_rectangle_array_of_arrays = jr.new_array("L", 2, [jr.JInt(1), jr.JInt(360)])
        let l_hack_scale = jr.as_f(jr.get_field(this, "scale"))
        let l__background1_collision_mask = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale)), jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale))]), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(2250), jr.JInt(0))), l_hack_scale)), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(1500), jr.JInt(0))), l_hack_scale))])
        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index2), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.JInt(360)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.aget(l_rectangle_array_of_arrays, jr.get(l_index2)), jr.get(l_index), l__background1_collision_mask)
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangleArrayOfArrays_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_ANIMATION_NAME"), l_rectangle_array_of_arrays])
    jr.JNull
}

fn c1_m15__addtitletextobjectanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__title_text_animation_size = jr.as_i(jr.div(jr.mul(jr.JInt(34), jr.JInt(3)), jr.JInt(2)))
        let l__title_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("CustomTextAnimationFactory", [jr.JStr("Mini Space Invaders"), l__title_text_animation_size, jr.call_static("AnimationBehaviorFactory", "getInstance_0", [])])])
        let l__title_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "TITLE_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__title_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "TITLE_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__title_procedural_animation_interface_factory_interface_array])])
        let l__title_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.mul(l__title_text_animation_size, jr.sub(jr.JInt(12), jr.JInt(1))), l__title_text_animation_size])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "TITLE_RECTANGLE_NAME"), l__title_layer_info])
    jr.JNull
}

fn c1_m16__addinstruction1textobjectanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__instruction1_text_animation_size = jr.as_i(jr.div(jr.mul(jr.JInt(20), jr.JInt(3)), jr.JInt(2)))
        let l__instruction1_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("CustomTextAnimationFactory", [jr.JStr("Desktop - Left, Right to move base, Ctrl or Space to Fire. "), l__instruction1_text_animation_size, jr.call_static("AnimationBehaviorFactory", "getInstance_0", [])])])
        let l__instruction1_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__instruction1_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__instruction1_procedural_animation_interface_factory_interface_array])])
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>        let l__instruction1_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.mul(l__instruction1_text_animation_size, jr.sub(jr.JInt(12), jr.JInt(1))), l__instruction1_text_animation_size])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1_RECTANGLE_NAME"), l__instruction1_layer_info])
    jr.JNull
}

fn c1_m17__addinstruction2textobjectanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__instruction2_text_animation_size = jr.as_i(jr.div(jr.mul(jr.JInt(28), jr.JInt(3)), jr.JInt(2)))
        let l__instruction2_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("CustomTextAnimationFactory", [jr.JStr("Touch or press any key to start."), l__instruction2_text_animation_size, jr.call_static("AnimationBehaviorFactory", "getInstance_0", [])])])
        let l__instruction2_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION2_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__instruction2_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION2_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__instruction2_procedural_animation_interface_factory_interface_array])])
        let l__instruction2_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.mul(l__instruction2_text_animation_size, jr.sub(jr.JInt(12), jr.JInt(1))), l__instruction2_text_animation_size])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION2_RECTANGLE_NAME"), l__instruction2_layer_info])
    jr.JNull
}

fn c1_m18__addinstruction1btextobjectanimations(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache] = jargs
        let l__instruction1b_text_animation_size = jr.as_i(jr.div(jr.mul(jr.JInt(20), jr.JInt(3)), jr.JInt(2)))
        let l__instruction1b_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("CustomTextAnimationFactory", [jr.JStr("Mobile - Use touch controls"), l__instruction1b_text_animation_size, jr.call_static("AnimationBehaviorFactory", "getInstance_0", [])])])
        let l__instruction1b_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1B_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__instruction1b_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__instruction1b_procedural_animation_interface_factory_interface_array])])
        let l__instruction1b_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.mul(l__instruction1b_text_animation_size, jr.sub(jr.JInt(12), jr.JInt(1))), l__instruction1b_text_animation_size])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1B_RECTANGLE_NAME"), l__instruction1b_layer_info])
    jr.JNull
}

fn c1_m19__isloadinglevel(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(jr.eq(l_level, jr.call(jr.get_field(jr.call_static("ResourceLoadingLevelFactory", "getInstance_0", []), "LOAD_GAME"), "getLevel_0", []))) {
            True -&gt; {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -&gt; {
            jr.ret(jr.call_super("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, "isLoadingLevel_1", [l_level]))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m20__isfeature(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
            let l_features = jr.call_static("Features", "getInstance_0", [])
            case jr.truth(case jr.truth(case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(jr.call_static("GraphicsFeatureFactory", "getInstance_0", []), "IMAGE_GRAPHICS")])) { True -&gt; jr.call(l_features, "isFeature_1", [jr.get_field(jr.call_static("GraphicsFeatureFactory", "getInstance_0", []), "IMAGE_TO_ARRAY_GRAPHICS")]) False -&gt; jr.JBool(False) }) { True -&gt; jr.not(jr.call(l_features, "isDefault_1", [jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL")])) False -&gt; jr.JBool(False) }) {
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

fn c1_m21__addrectangles(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, [jr.JStr("Game Image Animations"), jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []), jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []), jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", [])])
        c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "BaseResourceAnimationInterfaceFactoryInterfaceFactory",
        [],
        False,
        [#("stringUtil", jr.JNull), #("pointFactory", jr.JNull), #("specialAnimationResources", jr.JNull), #("scale", jr.JFloat(0.0)), #("halfScale", jr.JFloat(0.0)), #("scaleTouchButtons", jr.JFloat(0.0)), #("animationScale", jr.JInt(0)), #("NaN", jr.JInt(0)), #("angleIncrement", jr.JShort(0)), #("sequenceArray", jr.JNull)],
        [],
        [
            jr.Method("init_1", ["int"], False, c1_m9__init), 
            jr.Method("init_2", ["ImageCache", "int"], False, c1_m10__init), 
            jr.Method("addBackgroundSpriteAnimations_1", ["ImageCache"], False, c1_m14__addbackgroundspriteanimations), 
            jr.Method("addTitleTextObjectAnimations_1", ["ImageCache"], False, c1_m15__addtitletextobjectanimations), 
            jr.Method("addInstruction1TextObjectAnimations_1", ["ImageCache"], False, c1_m16__addinstruction1textobjectanimations), 
            jr.Method("addInstruction2TextObjectAnimations_1", ["ImageCache"], False, c1_m17__addinstruction2textobjectanimations), 
            jr.Method("addInstruction1bTextObjectAnimations_1", ["ImageCache"], False, c1_m18__addinstruction1btextobjectanimations), 
            jr.Method("isLoadingLevel_1", ["int"], False, c1_m19__isloadinglevel), 
            jr.Method("isFeature_0", [], False, c1_m20__isfeature), 
            jr.Method("addRectangles_0", [], False, c1_m21__addrectangles), 
            jr.Method("jinit_0", [], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m1__setinitialscale(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_scale_properties] = jargs
                let l_scale_properties1 = jr.new("ScaleProperties", [])
                jr.set_field(l_scale_properties1, "shouldScale", jr.get_field(l_scale_properties, "shouldScale"))
                jr.set_field(l_scale_properties1, "scaleX", jr.div(jr.mul(jr.get_field(l_scale_properties, "scaleX"), jr.JInt(116)), jr.JInt(100)))
                jr.set_field(l_scale_properties1, "scaleY", jr.div(jr.mul(jr.get_field(l_scale_properties, "scaleY"), jr.JInt(116)), jr.JInt(100)))
                jr.set_field(l_scale_properties1, "scaleWidth", jr.div(jr.mul(jr.get_field(l_scale_properties, "scaleWidth"), jr.JInt(116)), jr.JInt(100)))
                jr.set_field(l_scale_properties1, "scaleHeight", jr.div(jr.mul(jr.get_field(l_scale_properties, "scaleHeight"), jr.JInt(116)), jr.JInt(100)))
                jr.call_super("LazyImageRotationAnimationFactory", this, "setInitialScale_1", [l_scale_properties1])
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("LazyImageRotationAnimationFactory", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1",
        "org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1",
        "LazyImageRotationAnimationFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("setInitialScale_1", ["ScaleProperties"], False, c2_m1__setinitialscale), 
            jr.Method("jinit_3", ["Object", "Object", "Object"], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
