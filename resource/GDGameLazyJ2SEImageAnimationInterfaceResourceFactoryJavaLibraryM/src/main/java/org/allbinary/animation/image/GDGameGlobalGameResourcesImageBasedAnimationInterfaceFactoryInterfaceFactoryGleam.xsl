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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "specialAnimationResources", jr.call_static("GDGlobalSpecialAnimationResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)])))
    jr.set_field(this, "NaN", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "angleIncrement", jr.as_s(jr.JInt(1)))
    jr.set_field(this, "sequenceArray", jr.array_of("I", [jr.JInt(-1)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c1_m5__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
        jr.call(this, "init_2", [jr.call_static("ImageCacheFactory", "getInstance_0", []), l_level])
    jr.JNull
}

fn c1_m6__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_image_cache, l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(jr.call_inherited(this, "GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "isInitialized_0", [])) {
            True -&gt; {
            jr.ret(jr.JNull)
            Nil
        }
            False -&gt; Nil
        }
            jr.try_catch(fn() {
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "CONSTRUCTOR"), l_e])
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

fn c1_m11__isfeature(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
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

fn c1_m12__addrectangles(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, [jr.JStr("Game Image Animations"), jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []), jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []), jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", [])])
        c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "BaseResourceAnimationInterfaceFactoryInterfaceFactory",
        [],
        False,
        [#("pointFactory", jr.JNull), #("specialAnimationResources", jr.JNull), #("scale", jr.JFloat(0.0)), #("NaN", jr.JInt(0)), #("angleIncrement", jr.JShort(0)), #("sequenceArray", jr.JNull)],
        [],
        [
            jr.Method("init_1", ["int"], False, c1_m5__init), 
            jr.Method("init_2", ["ImageCache", "int"], False, c1_m6__init), 
            jr.Method("isLoadingLevel_1", ["int"], False, c1_m10__isloadinglevel), 
            jr.Method("isFeature_0", [], False, c1_m11__isfeature), 
            jr.Method("addRectangles_0", [], False, c1_m12__addrectangles), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
