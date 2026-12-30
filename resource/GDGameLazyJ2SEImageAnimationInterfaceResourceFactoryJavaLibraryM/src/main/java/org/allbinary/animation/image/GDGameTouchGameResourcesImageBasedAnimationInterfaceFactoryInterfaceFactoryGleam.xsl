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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "specialAnimationResources", jr.call_static("GD0SpecialAnimationResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "halfScale", jr.as_f(jr.div(jr.get_field(this, "scale"), jr.JFloat(2.0))))
    jr.set_field(this, "scaleTouchButtons", jr.as_f(jr.JFloat(1.0)))
    jr.set_field(this, "animationScale", jr.as_i(jr.JInt(1)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m8__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
        jr.call(this, "init_2", [jr.call_static("ImageCacheFactory", "getInstance_0", []), l_level])
    jr.JNull
}

fn c1_m9__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache, l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(jr.call_inherited(this, "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "isInitialized_0", [])) {
            True -&gt; {
            jr.ret(jr.JNull)
            Nil
        }
            False -&gt; Nil
        }
            jr.try_catch(fn() {
            let l__na_n = jr.as_i(jr.JInt(0))
            let l_angle_increment = jr.as_s(jr.JInt(1))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
            jr.call_super("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, "init_1", [l_level])
        jr.JNull
    })
}

fn c1_m10__isloadinglevel(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(jr.eq(l_level, jr.JInt(1))) {
            True -&gt; {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -&gt; Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m11__isfeature(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
            let l_features = jr.call_static("Features", "getInstance_0", [])
            let l_graphics_feature_factory = jr.call_static("GraphicsFeatureFactory", "getInstance_0", [])
            let l_open_g_l_feature_factory = jr.call_static("OpenGLFeatureFactory", "getInstance_0", [])
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_graphics_feature_factory, "IMAGE_GRAPHICS")])) { True -&gt; jr.call(l_features, "isFeature_1", [jr.get_field(l_graphics_feature_factory, "IMAGE_TO_ARRAY_GRAPHICS")]) False -&gt; jr.JBool(False) }) { True -&gt; jr.call(l_features, "isDefault_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL")]) False -&gt; jr.JBool(False) }) { True -&gt; case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_2D_AND_3D")])) { True -&gt; jr.JBool(True) False -&gt; jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_3D")]) } False -&gt; jr.JBool(False) }) {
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

fn c1_m12__addrectangles(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_hashtable, l_rectangle_hashtable, l_rectangle_array_hashtable] = jargs
        jr.super_init("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, [jr.JStr("Game Image Animations"), l_hashtable, l_rectangle_hashtable, l_rectangle_array_hashtable])
        c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "org.allbinary.animation.image.GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "BaseResourceAnimationInterfaceFactoryInterfaceFactory",
        [],
        False,
        [#("pointFactory", jr.JNull), #("specialAnimationResources", jr.JNull), #("scale", jr.JFloat(0.0)), #("halfScale", jr.JFloat(0.0)), #("scaleTouchButtons", jr.JFloat(0.0)), #("animationScale", jr.JInt(0))],
        [],
        [
            jr.Method("init_1", ["int"], False, c1_m8__init), 
            jr.Method("init_2", ["ImageCache", "int"], False, c1_m9__init), 
            jr.Method("isLoadingLevel_1", ["int"], False, c1_m10__isloadinglevel), 
            jr.Method("isFeature_0", [], False, c1_m11__isfeature), 
            jr.Method("addRectangles_0", [], False, c1_m12__addrectangles), 
            jr.Method("jinit_3", ["ABHashtable", "ABHashtable", "ABHashtable"], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "specialAnimationResources", jr.call_static("GD1SpecialAnimationResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "halfScale", jr.as_f(jr.div(jr.get_field(this, "scale"), jr.JFloat(2.0))))
    jr.set_field(this, "scaleTouchButtons", jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)])))
    jr.set_field(this, "animationScale", jr.as_i(jr.JInt(1)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m8__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
        jr.call(this, "init_2", [jr.call_static("ImageCacheFactory", "getInstance_0", []), l_level])
    jr.JNull
}

fn c1_m9__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache, l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(jr.call_inherited(this, "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "isInitialized_0", [])) {
            True -&gt; {
            jr.ret(jr.JNull)
            Nil
        }
            False -&gt; Nil
        }
            jr.try_catch(fn() {
            let l__na_n = jr.as_i(jr.JInt(0))
            let l_angle_increment = jr.as_s(jr.JInt(1))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
            jr.call_super("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, "init_1", [l_level])
        jr.JNull
    })
}

fn c1_m10__isloadinglevel(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(jr.eq(l_level, jr.JInt(1))) {
            True -&gt; {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -&gt; Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m11__isfeature(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.method(fn() {
            let l_features = jr.call_static("Features", "getInstance_0", [])
            let l_graphics_feature_factory = jr.call_static("GraphicsFeatureFactory", "getInstance_0", [])
            let l_open_g_l_feature_factory = jr.call_static("OpenGLFeatureFactory", "getInstance_0", [])
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_graphics_feature_factory, "IMAGE_GRAPHICS")])) { True -&gt; jr.call(l_features, "isFeature_1", [jr.get_field(l_graphics_feature_factory, "IMAGE_TO_ARRAY_GRAPHICS")]) False -&gt; jr.JBool(False) }) { True -&gt; jr.call(l_features, "isDefault_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL")]) False -&gt; jr.JBool(False) }) { True -&gt; case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_2D_AND_3D")])) { True -&gt; jr.JBool(True) False -&gt; jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_3D")]) } False -&gt; jr.JBool(False) }) {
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

fn c1_m12__addrectangles(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_hashtable, l_rectangle_hashtable, l_rectangle_array_hashtable] = jargs
        jr.super_init("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, [jr.JStr("Game Image Animations"), l_hashtable, l_rectangle_hashtable, l_rectangle_array_hashtable])
        c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "org.allbinary.animation.image.GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "BaseResourceAnimationInterfaceFactoryInterfaceFactory",
        [],
        False,
        [#("pointFactory", jr.JNull), #("specialAnimationResources", jr.JNull), #("scale", jr.JFloat(0.0)), #("halfScale", jr.JFloat(0.0)), #("scaleTouchButtons", jr.JFloat(0.0)), #("animationScale", jr.JInt(0))],
        [],
        [
            jr.Method("init_1", ["int"], False, c1_m8__init), 
            jr.Method("init_2", ["ImageCache", "int"], False, c1_m9__init), 
            jr.Method("isLoadingLevel_1", ["int"], False, c1_m10__isloadinglevel), 
            jr.Method("isFeature_0", [], False, c1_m11__isfeature), 
            jr.Method("addRectangles_0", [], False, c1_m12__addrectangles), 
            jr.Method("jinit_3", ["ABHashtable", "ABHashtable", "ABHashtable"], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
