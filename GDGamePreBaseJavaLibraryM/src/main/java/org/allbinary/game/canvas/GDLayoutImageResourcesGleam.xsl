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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD0SpecialAnimationImageResources

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "imageCopyUtil", jr.call_static("ImageCopyUtil", "getInstance_0", []))
    jr.set_field(this, "imageScaleUtil", jr.call_static("ImageScaleUtil", "getInstance_0", []))
    jr.set_field(this, "imageCache", jr.call_static("ImageCacheFactory", "getInstance_0", []))
    jr.set_field(this, "gdResources", jr.call_static("GDResources", "getInstance_0", []))
    jr.set_field(this, "platformAssetManager", jr.call_static("PlatformAssetManager", "getInstance_0", []))
    jr.set_field(this, "animationInterfaceFactoryInterfaceFactory", jr.call_static("GD0SpecialAnimationResources", "getInstance_0", []))
    jr.set_field(this, "EnemyImageArrayList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0SpecialAnimationImageResources", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0SpecialAnimationImageResources", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0SpecialAnimationImageResources", "instance", jr.new("GD0SpecialAnimationImageResources", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0SpecialAnimationImageResources", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GD0SpecialAnimationImageResources", "instance")
}

fn c1_m11__getenemywidth(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_create_index] = jargs
    let l_create_index = jr.as_i(l_create_index)
    jr.as_i(jr.call(jr.aget(jr.call(jr.get_field(this, "EnemyImageArrayList"), "get_1", [l_create_index]), jr.JInt(0)), "getWidth_0", []))
}

fn c1_m12__getenemyheight(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_create_index] = jargs
    let l_create_index = jr.as_i(l_create_index)
    jr.as_i(jr.call(jr.aget(jr.call(jr.get_field(this, "EnemyImageArrayList"), "get_1", [l_create_index]), jr.JInt(0)), "getHeight_0", []))
}

fn c1_m15__invader1width(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "Invader1ImageArray"), l_index), "getWidth_0", []))
}

fn c1_m16__invader1height(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "Invader1ImageArray"), l_index), "getHeight_0", []))
}

fn c1_m20__invader2width(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "Invader2ImageArray"), l_index), "getWidth_0", []))
}

fn c1_m21__invader2height(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "Invader2ImageArray"), l_index), "getHeight_0", []))
}

fn c1_m25__invader3width(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "Invader3ImageArray"), l_index), "getWidth_0", []))
}

fn c1_m26__invader3height(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "Invader3ImageArray"), l_index), "getHeight_0", []))
}

fn c1_m30__shipwidth(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "ShipImageArray"), l_index), "getWidth_0", []))
}

fn c1_m31__shipheight(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "ShipImageArray"), l_index), "getHeight_0", []))
}

fn c1_m35__backgroundwidth(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "BackgroundImageArray"), l_index), "getWidth_0", []))
}

fn c1_m36__backgroundheight(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "BackgroundImageArray"), l_index), "getHeight_0", []))
}

fn c1_m40__bulletwidth(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "BulletImageArray"), l_index), "getWidth_0", []))
}

fn c1_m41__bulletheight(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "BulletImageArray"), l_index), "getHeight_0", []))
}

fn c1_m45__leftwidth(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "LeftImageArray"), l_index), "getWidth_0", []))
}

fn c1_m46__leftheight(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "LeftImageArray"), l_index), "getHeight_0", []))
}

fn c1_m50__rightwidth(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "RightImageArray"), l_index), "getWidth_0", []))
}

fn c1_m51__rightheight(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "RightImageArray"), l_index), "getHeight_0", []))
}

fn c1_m55__firewidth(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "FireImageArray"), l_index), "getWidth_0", []))
}

fn c1_m56__fireheight(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "FireImageArray"), l_index), "getHeight_0", []))
}

fn c1_m62__ufowidth(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "UFOImageArray"), l_index), "getWidth_0", []))
}

fn c1_m63__ufoheight(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "UFOImageArray"), l_index), "getHeight_0", []))
}

fn c1_m67__bombwidth(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "BombImageArray"), l_index), "getWidth_0", []))
}

fn c1_m68__bombheight(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "BombImageArray"), l_index), "getHeight_0", []))
}

fn c1_m74__basewidth(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "BaseImageArray"), l_index), "getWidth_0", []))
}

fn c1_m75__baseheight(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "BaseImageArray"), l_index), "getHeight_0", []))
}

fn c1_m78__validatesprites(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_name, l_resource_array, l_image_array] = jargs
        let l_common_seps = jr.call_static("CommonSeps", "getInstance_0", [])
        let l_size = jr.as_i(jr.alen(l_image_array))
        let l_image = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_image, jr.aget(l_image_array, jr.get(l_index)))
            case jr.truth(case jr.truth(jr.gt(jr.call(jr.get(l_image), "getWidth_0", []), jr.call(jr.get(l_image), "getHeight_0", []))) { True -&gt; jr.ne(jr.rem(jr.call(jr.get(l_image), "getWidth_0", []), jr.call(jr.get(l_image), "getHeight_0", [])), jr.JInt(0)) False -&gt; jr.JBool(False) }) {
                True -&gt; {
                jr.call(jr.get_inherited(this, "GD0SpecialAnimationImageResources", "logUtil"), "put_4", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "appendint_1", [jr.get(l_index)]), "append_1", [l_name]), "appendint_1", [jr.call(jr.get(l_image), "getWidth_0", [])]), "append_1", [jr.get_field(l_common_seps, "COLON")]), "appendint_1", [jr.call(jr.get(l_image), "getHeight_0", [])]), "toString_0", []), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationImageResources", "commonStrings"), "PROCESS"), jr.new("Exception", [])])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit77(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.call(jr.get_inherited(this, "GD0SpecialAnimationImageResources", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationImageResources", "commonStrings"), "CONSTRUCTOR"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationImageResources", "commonStrings"), "CONSTRUCTOR")])
        let l_point_factory = jr.call_static("PointFactory", "getInstance_0", [])
        let l_hash_table = jr.call(jr.get_field(this, "imageCache"), "getHashtableP_0", [])
        let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
        let l_scale_layout = jr.as_i(jr.JInt(1))
        let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
        let l_size = jr.as_i(jr.JInt(0))
        jr.set_field(this, "Invader1ResourceArray", jr.array_of("L", [jr.get_field(jr.get_field(this, "gdResources"), "A18_25_SPACE_SHIPS_05")]))
        let l__invader1_image0 = jr.call(jr.get_field(this, "imageCache"), "getWithKey_1", [jr.aget(jr.get_field(this, "Invader1ResourceArray"), jr.JInt(0))])
        jr.set_field(this, "Invader1ImageArray", jr.array_of("L", [l__invader1_image0]))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        jr.call(l_hash_table, "put_2", [jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "INVADER1_IMAGE_ARRAY_NAME"), jr.get_field(this, "Invader1ImageArray")])
        jr.set_field(this, "Invader1Rectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.call(jr.aget(jr.get_field(this, "Invader1ImageArray"), jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(jr.get_field(this, "Invader1ImageArray"), jr.JInt(0)), "getHeight_0", [])]))
        jr.set_field(this, "Invader2ResourceArray", jr.array_of("L", [jr.get_field(jr.get_field(this, "gdResources"), "A18_25_SPACE_SHIPS_29")]))
        let l__invader2_image0 = jr.call(jr.get_field(this, "imageCache"), "getWithKey_1", [jr.aget(jr.get_field(this, "Invader2ResourceArray"), jr.JInt(0))])
        jr.set_field(this, "Invader2ImageArray", jr.array_of("L", [l__invader2_image0]))
        jr.call(l_hash_table, "put_2", [jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "INVADER2_IMAGE_ARRAY_NAME"), jr.get_field(this, "Invader2ImageArray")])
        jr.set_field(this, "Invader2Rectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.call(jr.aget(jr.get_field(this, "Invader2ImageArray"), jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(jr.get_field(this, "Invader2ImageArray"), jr.JInt(0)), "getHeight_0", [])]))
        jr.set_field(this, "Invader3ResourceArray", jr.array_of("L", [jr.get_field(jr.get_field(this, "gdResources"), "A18_25_SPACE_SHIPS_44")]))
        let l__invader3_image0 = jr.call(jr.get_field(this, "imageCache"), "getWithKey_1", [jr.aget(jr.get_field(this, "Invader3ResourceArray"), jr.JInt(0))])
        jr.set_field(this, "Invader3ImageArray", jr.array_of("L", [l__invader3_image0]))
        jr.call(l_hash_table, "put_2", [jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "INVADER3_IMAGE_ARRAY_NAME"), jr.get_field(this, "Invader3ImageArray")])
        jr.set_field(this, "Invader3Rectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.call(jr.aget(jr.get_field(this, "Invader3ImageArray"), jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(jr.get_field(this, "Invader3ImageArray"), jr.JInt(0)), "getHeight_0", [])]))
        jr.set_field(this, "ShipResourceArray", jr.array_of("L", [jr.get_field(jr.get_field(this, "gdResources"), "PLAYER_18_25_SPACE_SHIPS_46")]))
        let l__ship_image0 = jr.call(jr.get_field(this, "imageCache"), "getWithKey_1", [jr.aget(jr.get_field(this, "ShipResourceArray"), jr.JInt(0))])
        jr.set_field(this, "ShipImageArray", jr.array_of("L", [l__ship_image0]))
        jr.call(l_hash_table, "put_2", [jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "SHIP_IMAGE_ARRAY_NAME"), jr.get_field(this, "ShipImageArray")])
        jr.set_field(this, "ShipRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.call(jr.aget(jr.get_field(this, "ShipImageArray"), jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(jr.get_field(this, "ShipImageArray"), jr.JInt(0)), "getHeight_0", [])]))
        jr.set_field(this, "BackgroundResourceArray", jr.array_of("L", [jr.get_field(jr.get_field(this, "gdResources"), "BG_2")]))
        let l__background_image0 = jr.call(jr.get_field(this, "imageCache"), "getWithKey_1", [jr.aget(jr.get_field(this, "BackgroundResourceArray"), jr.JInt(0))])
        jr.set_field(this, "BackgroundImageArray", jr.array_of("L", [l__background_image0]))
        jr.call(l_hash_table, "put_2", [jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "BACKGROUND_IMAGE_ARRAY_NAME"), jr.get_field(this, "BackgroundImageArray")])
        jr.set_field(this, "BackgroundRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.call(jr.aget(jr.get_field(this, "BackgroundImageArray"), jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(jr.get_field(this, "BackgroundImageArray"), jr.JInt(0)), "getHeight_0", [])]))
        jr.set_field(this, "BulletResourceArray", jr.array_of("L", [jr.get_field(jr.get_field(this, "gdResources"), "LASER")]))
        let l__bullet_image0 = jr.call(jr.get_field(this, "imageCache"), "getWithKey_1", [jr.aget(jr.get_field(this, "BulletResourceArray"), jr.JInt(0))])
        jr.set_field(this, "BulletImageArray", jr.array_of("L", [l__bullet_image0]))
        jr.call(l_hash_table, "put_2", [jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "BULLET_IMAGE_ARRAY_NAME"), jr.get_field(this, "BulletImageArray")])
        jr.set_field(this, "BulletRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.call(jr.aget(jr.get_field(this, "BulletImageArray"), jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(jr.get_field(this, "BulletImageArray"), jr.JInt(0)), "getHeight_0", [])]))
        jr.set_field(this, "LeftResourceArray", jr.array_of("L", [jr.get_field(jr.get_field(this, "gdResources"), "LEFT")]))
        let l__left_image0 = jr.call(jr.get_field(this, "imageCache"), "getWithKey_1", [jr.aget(jr.get_field(this, "LeftResourceArray"), jr.JInt(0))])
        jr.set_field(this, "LeftImageArray", jr.array_of("L", [l__left_image0]))
        jr.call(l_hash_table, "put_2", [jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "LEFT_IMAGE_ARRAY_NAME"), jr.get_field(this, "LeftImageArray")])
        jr.set_field(this, "LeftRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.call(jr.aget(jr.get_field(this, "LeftImageArray"), jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(jr.get_field(this, "LeftImageArray"), jr.JInt(0)), "getHeight_0", [])]))
        jr.set_field(this, "RightResourceArray", jr.array_of("L", [jr.get_field(jr.get_field(this, "gdResources"), "RIGHT")]))
        let l__right_image0 = jr.call(jr.get_field(this, "imageCache"), "getWithKey_1", [jr.aget(jr.get_field(this, "RightResourceArray"), jr.JInt(0))])
        jr.set_field(this, "RightImageArray", jr.array_of("L", [l__right_image0]))
        jr.call(l_hash_table, "put_2", [jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "RIGHT_IMAGE_ARRAY_NAME"), jr.get_field(this, "RightImageArray")])
        jr.set_field(this, "RightRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.call(jr.aget(jr.get_field(this, "RightImageArray"), jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(jr.get_field(this, "RightImageArray"), jr.JInt(0)), "getHeight_0", [])]))
        jr.set_field(this, "FireResourceArray", jr.array_of("L", [jr.get_field(jr.get_field(this, "gdResources"), "FIRE")]))
        let l__fire_image0 = jr.call(jr.get_field(this, "imageCache"), "getWithKey_1", [jr.aget(jr.get_field(this, "FireResourceArray"), jr.JInt(0))])
        jr.set_field(this, "FireImageArray", jr.array_of("L", [l__fire_image0]))
        jr.call(l_hash_table, "put_2", [jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "FIRE_IMAGE_ARRAY_NAME"), jr.get_field(this, "FireImageArray")])
        jr.set_field(this, "FireRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.call(jr.aget(jr.get_field(this, "FireImageArray"), jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(jr.get_field(this, "FireImageArray"), jr.JInt(0)), "getHeight_0", [])]))
        jr.set_field(this, "ScoreTEXTRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.JInt(0), jr.JInt(0)]))
        jr.set_field(this, "ScoreNUMRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.JInt(0), jr.JInt(0)]))
        jr.set_field(this, "UFOResourceArray", jr.array_of("L", [jr.get_field(jr.get_field(this, "gdResources"), "SPACESTATION_002")]))
        let l__u_f_o_image0 = jr.call(jr.get_field(this, "imageCache"), "getWithKey_1", [jr.aget(jr.get_field(this, "UFOResourceArray"), jr.JInt(0))])
        jr.set_field(this, "UFOImageArray", jr.array_of("L", [l__u_f_o_image0]))
        jr.call(l_hash_table, "put_2", [jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "UFO_IMAGE_ARRAY_NAME"), jr.get_field(this, "UFOImageArray")])
        jr.set_field(this, "UFORectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.call(jr.aget(jr.get_field(this, "UFOImageArray"), jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(jr.get_field(this, "UFOImageArray"), jr.JInt(0)), "getHeight_0", [])]))
        jr.set_field(this, "BombResourceArray", jr.array_of("L", [jr.get_field(jr.get_field(this, "gdResources"), "BOMB")]))
        let l__bomb_image0 = jr.call(jr.get_field(this, "imageCache"), "getWithKey_1", [jr.aget(jr.get_field(this, "BombResourceArray"), jr.JInt(0))])
        jr.set_field(this, "BombImageArray", jr.array_of("L", [l__bomb_image0]))
        jr.call(l_hash_table, "put_2", [jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "BOMB_IMAGE_ARRAY_NAME"), jr.get_field(this, "BombImageArray")])
        jr.set_field(this, "BombRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.call(jr.aget(jr.get_field(this, "BombImageArray"), jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(jr.get_field(this, "BombImageArray"), jr.JInt(0)), "getHeight_0", [])]))
        jr.set_field(this, "CountRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.JInt(0), jr.JInt(0)]))
        jr.set_field(this, "BombTextNUMRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.JInt(0), jr.JInt(0)]))
        jr.set_field(this, "BaseResourceArray", jr.array_of("L", [jr.get_field(jr.get_field(this, "gdResources"), "BASE")]))
        let l__base_image0 = jr.call(jr.get_field(this, "imageCache"), "getWithKey_1", [jr.aget(jr.get_field(this, "BaseResourceArray"), jr.JInt(0))])
        jr.set_field(this, "BaseImageArray", jr.array_of("L", [l__base_image0]))
        jr.call(l_hash_table, "put_2", [jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "BASE_IMAGE_ARRAY_NAME"), jr.get_field(this, "BaseImageArray")])
        jr.set_field(this, "BaseRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.call(jr.aget(jr.get_field(this, "BaseImageArray"), jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(jr.get_field(this, "BaseImageArray"), jr.JInt(0)), "getHeight_0", [])]))
        jr.call(jr.get_field(this, "EnemyImageArrayList"), "add_1", [jr.get_field(this, "Invader1ImageArray")])
        jr.call(jr.get_field(this, "EnemyImageArrayList"), "add_1", [jr.get_field(this, "Invader2ImageArray")])
        jr.call(jr.get_field(this, "EnemyImageArrayList"), "add_1", [jr.get_field(this, "Invader3ImageArray")])
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationImageResources",
        "org.allbinary.game.canvas.GD0SpecialAnimationImageResources",
        "SpecialAnimation",
        [],
        False,
        [#("imageCopyUtil", jr.JNull), #("imageScaleUtil", jr.JNull), #("imageCache", jr.JNull), #("gdResources", jr.JNull), #("platformAssetManager", jr.JNull), #("animationInterfaceFactoryInterfaceFactory", jr.JNull), #("EnemyImageArrayList", jr.JNull), #("Invader1Rectangle", jr.JNull), #("Invader1ImageArray", jr.JNull), #("Invader1ResourceArray", jr.JNull), #("Invader2Rectangle", jr.JNull), #("Invader2ImageArray", jr.JNull), #("Invader2ResourceArray", jr.JNull), #("Invader3Rectangle", jr.JNull), #("Invader3ImageArray", jr.JNull), #("Invader3ResourceArray", jr.JNull), #("ShipRectangle", jr.JNull), #("ShipImageArray", jr.JNull), #("ShipResourceArray", jr.JNull), #("BackgroundRectangle", jr.JNull), #("BackgroundImageArray", jr.JNull), #("BackgroundResourceArray", jr.JNull), #("BulletRectangle", jr.JNull), #("BulletImageArray", jr.JNull), #("BulletResourceArray", jr.JNull), #("LeftRectangle", jr.JNull), #("LeftImageArray", jr.JNull), #("LeftResourceArray", jr.JNull), #("RightRectangle", jr.JNull), #("RightImageArray", jr.JNull), #("RightResourceArray", jr.JNull), #("FireRectangle", jr.JNull), #("FireImageArray", jr.JNull), #("FireResourceArray", jr.JNull), #("ScoreTEXTRectangle", jr.JNull), #("ScoreNUMRectangle", jr.JNull), #("UFORectangle", jr.JNull), #("UFOImageArray", jr.JNull), #("UFOResourceArray", jr.JNull), #("BombRectangle", jr.JNull), #("BombImageArray", jr.JNull), #("BombResourceArray", jr.JNull), #("CountRectangle", jr.JNull), #("BombTextNUMRectangle", jr.JNull), #("BaseRectangle", jr.JNull), #("BaseImageArray", jr.JNull), #("BaseResourceArray", jr.JNull)],
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        [#("instance", jr.JNull)],
        [
            jr.Method("getInstanceOrCreate_0", [], True, c1_m2__getinstanceorcreate), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("getEnemyWidth_1", ["int"], False, c1_m11__getenemywidth), 
            jr.Method("getEnemyHeight_1", ["int"], False, c1_m12__getenemyheight), 
            jr.Method("Invader1Width_1", ["int"], False, c1_m15__invader1width), 
            jr.Method("Invader1Height_1", ["int"], False, c1_m16__invader1height), 
            jr.Method("Invader2Width_1", ["int"], False, c1_m20__invader2width), 
            jr.Method("Invader2Height_1", ["int"], False, c1_m21__invader2height), 
            jr.Method("Invader3Width_1", ["int"], False, c1_m25__invader3width), 
            jr.Method("Invader3Height_1", ["int"], False, c1_m26__invader3height), 
            jr.Method("ShipWidth_1", ["int"], False, c1_m30__shipwidth), 
            jr.Method("ShipHeight_1", ["int"], False, c1_m31__shipheight), 
            jr.Method("BackgroundWidth_1", ["int"], False, c1_m35__backgroundwidth), 
            jr.Method("BackgroundHeight_1", ["int"], False, c1_m36__backgroundheight), 
            jr.Method("BulletWidth_1", ["int"], False, c1_m40__bulletwidth), 
            jr.Method("BulletHeight_1", ["int"], False, c1_m41__bulletheight), 
            jr.Method("LeftWidth_1", ["int"], False, c1_m45__leftwidth), 
            jr.Method("LeftHeight_1", ["int"], False, c1_m46__leftheight), 
            jr.Method("RightWidth_1", ["int"], False, c1_m50__rightwidth), 
            jr.Method("RightHeight_1", ["int"], False, c1_m51__rightheight), 
            jr.Method("FireWidth_1", ["int"], False, c1_m55__firewidth), 
            jr.Method("FireHeight_1", ["int"], False, c1_m56__fireheight), 
            jr.Method("UFOWidth_1", ["int"], False, c1_m62__ufowidth), 
            jr.Method("UFOHeight_1", ["int"], False, c1_m63__ufoheight), 
            jr.Method("BombWidth_1", ["int"], False, c1_m67__bombwidth), 
            jr.Method("BombHeight_1", ["int"], False, c1_m68__bombheight), 
            jr.Method("BaseWidth_1", ["int"], False, c1_m74__basewidth), 
            jr.Method("BaseHeight_1", ["int"], False, c1_m75__baseheight), 
            jr.Method("validateSprites_3", ["String", "StringArr", "MidpImageArr"], False, c1_m78__validatesprites), 
            jr.Method("jinit_0", [], False, c1_jinit77)],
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

// class GD1SpecialAnimationImageResources

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "imageCopyUtil", jr.call_static("ImageCopyUtil", "getInstance_0", []))
    jr.set_field(this, "imageScaleUtil", jr.call_static("ImageScaleUtil", "getInstance_0", []))
    jr.set_field(this, "imageCache", jr.call_static("ImageCacheFactory", "getInstance_0", []))
    jr.set_field(this, "gdResources", jr.call_static("GDResources", "getInstance_0", []))
    jr.set_field(this, "platformAssetManager", jr.call_static("PlatformAssetManager", "getInstance_0", []))
    jr.set_field(this, "animationInterfaceFactoryInterfaceFactory", jr.call_static("GD1SpecialAnimationResources", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1SpecialAnimationImageResources", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1SpecialAnimationImageResources", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD1SpecialAnimationImageResources", "instance", jr.new("GD1SpecialAnimationImageResources", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD1SpecialAnimationImageResources", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GD1SpecialAnimationImageResources", "instance")
}

fn c1_m12__backgroundwidth(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "BackgroundImageArray"), l_index), "getWidth_0", []))
}

fn c1_m13__backgroundheight(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "BackgroundImageArray"), l_index), "getHeight_0", []))
}

fn c1_m20__validatesprites(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_name, l_resource_array, l_image_array] = jargs
        let l_common_seps = jr.call_static("CommonSeps", "getInstance_0", [])
        let l_size = jr.as_i(jr.alen(l_image_array))
        let l_image = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_image, jr.aget(l_image_array, jr.get(l_index)))
            case jr.truth(case jr.truth(jr.gt(jr.call(jr.get(l_image), "getWidth_0", []), jr.call(jr.get(l_image), "getHeight_0", []))) { True -&gt; jr.ne(jr.rem(jr.call(jr.get(l_image), "getWidth_0", []), jr.call(jr.get(l_image), "getHeight_0", [])), jr.JInt(0)) False -&gt; jr.JBool(False) }) {
                True -&gt; {
                jr.call(jr.get_inherited(this, "GD1SpecialAnimationImageResources", "logUtil"), "put_4", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "appendint_1", [jr.get(l_index)]), "append_1", [l_name]), "appendint_1", [jr.call(jr.get(l_image), "getWidth_0", [])]), "append_1", [jr.get_field(l_common_seps, "COLON")]), "appendint_1", [jr.call(jr.get(l_image), "getHeight_0", [])]), "toString_0", []), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationImageResources", "commonStrings"), "PROCESS"), jr.new("Exception", [])])
                Nil
            }
                False -&gt; Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit19(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.call(jr.get_inherited(this, "GD1SpecialAnimationImageResources", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationImageResources", "commonStrings"), "CONSTRUCTOR"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationImageResources", "commonStrings"), "CONSTRUCTOR")])
        let l_point_factory = jr.call_static("PointFactory", "getInstance_0", [])
        let l_hash_table = jr.call(jr.get_field(this, "imageCache"), "getHashtableP_0", [])
        let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
        let l_scale_layout = jr.as_i(jr.JInt(1))
        let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
        let l_size = jr.as_i(jr.JInt(0))
        jr.set_field(this, "BackgroundResourceArray", jr.array_of("L", [jr.get_field(jr.get_field(this, "gdResources"), "BG_2")]))
        let l__background_image0 = jr.call(jr.get_field(this, "imageCache"), "getWithKey_1", [jr.aget(jr.get_field(this, "BackgroundResourceArray"), jr.JInt(0))])
        jr.set_field(this, "BackgroundImageArray", jr.array_of("L", [l__background_image0]))
        jr.call(l_hash_table, "put_2", [jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "BACKGROUND_IMAGE_ARRAY_NAME"), jr.get_field(this, "BackgroundImageArray")])
        jr.set_field(this, "BackgroundRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.call(jr.aget(jr.get_field(this, "BackgroundImageArray"), jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(jr.get_field(this, "BackgroundImageArray"), jr.JInt(0)), "getHeight_0", [])]))
        jr.set_field(this, "TitleRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.JInt(0), jr.JInt(0)]))
        jr.set_field(this, "Instruction1Rectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.JInt(0), jr.JInt(0)]))
        jr.set_field(this, "Instruction2Rectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.JInt(0), jr.JInt(0)]))
        jr.set_field(this, "Instruction1bRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.JInt(0), jr.JInt(0)]))
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1SpecialAnimationImageResources",
        "org.allbinary.game.canvas.GD1SpecialAnimationImageResources",
        "SpecialAnimation",
        [],
        False,
        [#("imageCopyUtil", jr.JNull), #("imageScaleUtil", jr.JNull), #("imageCache", jr.JNull), #("gdResources", jr.JNull), #("platformAssetManager", jr.JNull), #("animationInterfaceFactoryInterfaceFactory", jr.JNull), #("BackgroundRectangle", jr.JNull), #("BackgroundImageArray", jr.JNull), #("BackgroundResourceArray", jr.JNull), #("TitleRectangle", jr.JNull), #("Instruction1Rectangle", jr.JNull), #("Instruction2Rectangle", jr.JNull), #("Instruction1bRectangle", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstanceOrCreate_0", [], True, c1_m2__getinstanceorcreate), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("BackgroundWidth_1", ["int"], False, c1_m12__backgroundwidth), 
            jr.Method("BackgroundHeight_1", ["int"], False, c1_m13__backgroundheight), 
            jr.Method("validateSprites_3", ["String", "StringArr", "MidpImageArr"], False, c1_m20__validatesprites), 
            jr.Method("jinit_0", [], False, c1_jinit19)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
