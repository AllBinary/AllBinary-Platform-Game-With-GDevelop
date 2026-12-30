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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class(), c6_class(), c7_class(), c8_class(), c9_class(), c10_class(), c11_class(), c12_class(), c13_class(), c14_class(), c15_class(), c16_class(), c17_class(), c18_class(), c19_class(), c20_class(), c21_class(), c22_class(), c23_class(), c24_class(), c25_class(), c26_class(), c27_class(), c28_class(), c29_class(), c30_class(), c31_class(), c32_class(), c33_class(), c34_class()]
}

// class GD0GDObjectsFactory

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "basicColorUtil", jr.call_static("BasicColorUtil", "getInstance_0", []))
    jr.set_field(this, "gdBehaviorUtil", jr.call_static("GDBehaviorUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "Invader1GDObjectFactory", jr.new_with("GD0GDObjectsFactory$Invader1GDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "Invader2GDObjectFactory", jr.new_with("GD0GDObjectsFactory$Invader2GDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "Invader3GDObjectFactory", jr.new_with("GD0GDObjectsFactory$Invader3GDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "ShipGDObjectFactory", jr.new_with("GD0GDObjectsFactory$ShipGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "BackgroundGDObjectFactory", jr.new_with("GD0GDObjectsFactory$BackgroundGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "BulletGDObjectFactory", jr.new_with("GD0GDObjectsFactory$BulletGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "LeftGDObjectFactory", jr.new_with("GD0GDObjectsFactory$LeftGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "RightGDObjectFactory", jr.new_with("GD0GDObjectsFactory$RightGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "FireGDObjectFactory", jr.new_with("GD0GDObjectsFactory$FireGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "ScoreTEXTGDObjectFactory", jr.new_with("GD0GDObjectsFactory$ScoreTEXTGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "ScoreNUMGDObjectFactory", jr.new_with("GD0GDObjectsFactory$ScoreNUMGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "UFOGDObjectFactory", jr.new_with("GD0GDObjectsFactory$UFOGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "BombGDObjectFactory", jr.new_with("GD0GDObjectsFactory$BombGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "CountGDObjectFactory", jr.new_with("GD0GDObjectsFactory$CountGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "BombTextNUMGDObjectFactory", jr.new_with("GD0GDObjectsFactory$BombTextNUMGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "BaseGDObjectFactory", jr.new_with("GD0GDObjectsFactory$BaseGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "EnemyGDObjectFactoryList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0GDObjectsFactory", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0GDObjectsFactory", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0GDObjectsFactory", "instance", jr.new("GD0GDObjectsFactory", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0GDObjectsFactory", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GD0GDObjectsFactory", "instance")
}

fn c1_m65__getenemyindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_name] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(l_name, jr.get_field(jr.get_field(this, "globals"), "INVADER1_OBJECT_NAME"))) {
            True -&gt; {
            jr.ret(jr.as_i(jr.JInt(0)))
            Nil
        }
            False -&gt; case jr.truth(jr.eq(l_name, jr.get_field(jr.get_field(this, "globals"), "INVADER2_OBJECT_NAME"))) {
            True -&gt; {
            jr.ret(jr.as_i(jr.JInt(1)))
            Nil
        }
            False -&gt; case jr.truth(jr.eq(l_name, jr.get_field(jr.get_field(this, "globals"), "INVADER3_OBJECT_NAME"))) {
            True -&gt; {
            jr.ret(jr.as_i(jr.JInt(2)))
            Nil
        }
            False -&gt; Nil
        }
        }
        }
            jr.throw(jr.new("RuntimeException", [jr.concat(jr.JStr("Missing index for Name: "), l_name)]))
        jr.JNull
    })
}

fn c1_m66__getenemyname(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_name] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(l_name, jr.get_field(jr.get_field(this, "globals"), "INVADER1_OBJECT_NAME"))) {
            True -&gt; {
            jr.ret(jr.get_field(jr.get_field(this, "globals"), "INVADER1_OBJECT_NAME"))
            Nil
        }
            False -&gt; case jr.truth(jr.eq(l_name, jr.get_field(jr.get_field(this, "globals"), "INVADER2_OBJECT_NAME"))) {
            True -&gt; {
            jr.ret(jr.get_field(jr.get_field(this, "globals"), "INVADER2_OBJECT_NAME"))
            Nil
        }
            False -&gt; case jr.truth(jr.eq(l_name, jr.get_field(jr.get_field(this, "globals"), "INVADER3_OBJECT_NAME"))) {
            True -&gt; {
            jr.ret(jr.get_field(jr.get_field(this, "globals"), "INVADER3_OBJECT_NAME"))
            Nil
        }
            False -&gt; case jr.truth(jr.call(l_name, "equals_1", [jr.get_field(jr.get_field(this, "globals"), "INVADER1_OBJECT_NAME")])) {
            True -&gt; {
            jr.ret(jr.get_field(jr.get_field(this, "globals"), "INVADER1_OBJECT_NAME"))
            Nil
        }
            False -&gt; case jr.truth(jr.call(l_name, "equals_1", [jr.get_field(jr.get_field(this, "globals"), "INVADER2_OBJECT_NAME")])) {
            True -&gt; {
            jr.ret(jr.get_field(jr.get_field(this, "globals"), "INVADER2_OBJECT_NAME"))
            Nil
        }
            False -&gt; case jr.truth(jr.call(l_name, "equals_1", [jr.get_field(jr.get_field(this, "globals"), "INVADER3_OBJECT_NAME")])) {
            True -&gt; {
            jr.ret(jr.get_field(jr.get_field(this, "globals"), "INVADER3_OBJECT_NAME"))
            Nil
        }
            False -&gt; Nil
        }
        }
        }
        }
        }
        }
            jr.throw(jr.new("RuntimeException", [jr.concat(jr.JStr("Missing Name: "), l_name)]))
        jr.JNull
    })
}

fn c1_jinit64(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "START"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
        jr.call(jr.get_field(this, "EnemyGDObjectFactoryList"), "add_1", [jr.get_field(this, "Invader1GDObjectFactory")])
        jr.call(jr.get_field(this, "EnemyGDObjectFactoryList"), "add_1", [jr.get_field(this, "Invader2GDObjectFactory")])
        jr.call(jr.get_field(this, "EnemyGDObjectFactoryList"), "add_1", [jr.get_field(this, "Invader3GDObjectFactory")])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "END"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("pointFactory", jr.JNull), #("basicColorUtil", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("Invader1GDObjectFactory", jr.JNull), #("Invader2GDObjectFactory", jr.JNull), #("Invader3GDObjectFactory", jr.JNull), #("ShipGDObjectFactory", jr.JNull), #("BackgroundGDObjectFactory", jr.JNull), #("BulletGDObjectFactory", jr.JNull), #("LeftGDObjectFactory", jr.JNull), #("RightGDObjectFactory", jr.JNull), #("FireGDObjectFactory", jr.JNull), #("ScoreTEXTGDObjectFactory", jr.JNull), #("ScoreNUMGDObjectFactory", jr.JNull), #("UFOGDObjectFactory", jr.JNull), #("BombGDObjectFactory", jr.JNull), #("CountGDObjectFactory", jr.JNull), #("BombTextNUMGDObjectFactory", jr.JNull), #("BaseGDObjectFactory", jr.JNull), #("EnemyGDObjectFactoryList", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstanceOrCreate_0", [], True, c1_m2__getinstanceorcreate), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("getEnemyIndex_1", ["String"], False, c1_m65__getenemyindex), 
            jr.Method("getEnemyName_1", ["String"], False, c1_m66__getenemyname), 
            jr.Method("jinit_0", [], False, c1_jinit64)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD0GDObjectsFactory$Enemy

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD0GDObjectsFactory$Enemy", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c2_jinit3(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name, l_type] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, l_type])
            c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Enemy",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Enemy",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        [],
        [
            jr.Method("reset_0", [], False, c2_m4__reset), 
            jr.Method("jinit_4", ["int", "int", "String", "String"], False, c2_jinit3)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD0GDObjectsFactory$Invader1

fn c3_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil_GD0GDObjectsFactory$Invader1", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil_GD0GDObjectsFactory$Invader1", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "ANIMATION_NAMES", jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "INVADER")]))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c3_m6__getanimationfromindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.aget(jr.get_field(this, "ANIMATION_NAMES"), l_index)
}

fn c3_m7__getanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil_GD0GDObjectsFactory$Invader1"), "compareTo_2", [jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name]), jr.JInt(0))) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.throw(jr.new("RuntimeException", [l_animation_name]))
        jr.JNull
    })
}

fn c3_m8__setanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD0GDObjectsFactory$Invader1", "animation"), jr.get(l_index))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD0GDObjectsFactory$Invader1", "animation", jr.get(l_index))
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; case jr.truth(jr.eq(jr.alen(jr.get_field(this, "ANIMATION_NAMES")), jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
                    }
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c3_jinit5(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GD0GDObjectsFactory$Enemy", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []), "SPRITE")])
            c3_jfields(this)
    this
}

fn c3_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Invader1",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Invader1",
        "GD0GDObjectsFactory$Enemy",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil_GD0GDObjectsFactory$Invader1", jr.JNull), #("tsUtil_GD0GDObjectsFactory$Invader1", jr.JNull), #("ANIMATION_NAMES", jr.JNull)],
        [],
        [
            jr.Method("getAnimationFromIndex_1", ["int"], False, c3_m6__getanimationfromindex), 
            jr.Method("getAnimation_1", ["String"], False, c3_m7__getanimation), 
            jr.Method("setAnimation_1", ["String"], False, c3_m8__setanimation), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c3_jinit5)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GD0GDObjectsFactory$Invader1GDObjectClassGDObjectFactory

fn c4_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c4_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c4_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$Invader1", this, [], [l_width, l_height, l_name])
}

fn c4_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c4_jfields(this)
    this
}

fn c4_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Invader1GDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Invader1GDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c4_m1__get), 
            jr.Method("jinit_0", [], False, c4_jinit)],
        c4_jfields,
        c4_jclinit,
    )
}

// class GD0GDObjectsFactory$Invader2

fn c5_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil_GD0GDObjectsFactory$Invader2", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil_GD0GDObjectsFactory$Invader2", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "ANIMATION_NAMES", jr.array_of("L", []))
    jr.JNull
}

fn c5_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c5_m6__getanimationfromindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.get_field(jr.get_field(this, "stringUtil_GD0GDObjectsFactory$Invader2"), "EMPTY_STRING")
}

fn c5_m7__getanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil_GD0GDObjectsFactory$Invader2"), "compareTo_2", [jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name]), jr.JInt(0))) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.throw(jr.new("RuntimeException", [l_animation_name]))
        jr.JNull
    })
}

fn c5_m8__setanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD0GDObjectsFactory$Invader2", "animation"), jr.get(l_index))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD0GDObjectsFactory$Invader2", "animation", jr.get(l_index))
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; case jr.truth(jr.eq(jr.alen(jr.get_field(this, "ANIMATION_NAMES")), jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
                    }
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c5_jinit5(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    let l_height = jr.as_i(l_height)
            jr.super_init("GD0GDObjectsFactory$Enemy", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []), "SPRITE")])
            c5_jfields(this)
    this
}

fn c5_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Invader2",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Invader2",
        "GD0GDObjectsFactory$Enemy",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil_GD0GDObjectsFactory$Invader2", jr.JNull), #("tsUtil_GD0GDObjectsFactory$Invader2", jr.JNull), #("ANIMATION_NAMES", jr.JNull)],
        [],
        [
            jr.Method("getAnimationFromIndex_1", ["int"], False, c5_m6__getanimationfromindex), 
            jr.Method("getAnimation_1", ["String"], False, c5_m7__getanimation), 
            jr.Method("setAnimation_1", ["String"], False, c5_m8__setanimation), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c5_jinit5)],
        c5_jfields,
        c5_jclinit,
    )
}

// class GD0GDObjectsFactory$Invader2GDObjectClassGDObjectFactory

fn c6_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c6_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c6_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$Invader2", this, [], [l_width, l_height, l_name])
}

fn c6_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c6_jfields(this)
    this
}

fn c6_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Invader2GDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Invader2GDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c6_m1__get), 
            jr.Method("jinit_0", [], False, c6_jinit)],
        c6_jfields,
        c6_jclinit,
    )
}

// class GD0GDObjectsFactory$Invader3

fn c7_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil_GD0GDObjectsFactory$Invader3", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil_GD0GDObjectsFactory$Invader3", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "ANIMATION_NAMES", jr.array_of("L", []))
    jr.JNull
}

fn c7_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c7_m6__getanimationfromindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.get_field(jr.get_field(this, "stringUtil_GD0GDObjectsFactory$Invader3"), "EMPTY_STRING")
}

fn c7_m7__getanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil_GD0GDObjectsFactory$Invader3"), "compareTo_2", [jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name]), jr.JInt(0))) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.throw(jr.new("RuntimeException", [l_animation_name]))
        jr.JNull
    })
}

fn c7_m8__setanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD0GDObjectsFactory$Invader3", "animation"), jr.get(l_index))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD0GDObjectsFactory$Invader3", "animation", jr.get(l_index))
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; case jr.truth(jr.eq(jr.alen(jr.get_field(this, "ANIMATION_NAMES")), jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
                    }
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c7_jinit5(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GD0GDObjectsFactory$Enemy", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []), "SPRITE")])
            c7_jfields(this)
    this
}

fn c7_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Invader3",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Invader3",
        "GD0GDObjectsFactory$Enemy",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil_GD0GDObjectsFactory$Invader3", jr.JNull), #("tsUtil_GD0GDObjectsFactory$Invader3", jr.JNull), #("ANIMATION_NAMES", jr.JNull)],
        [],
        [
            jr.Method("getAnimationFromIndex_1", ["int"], False, c7_m6__getanimationfromindex), 
            jr.Method("getAnimation_1", ["String"], False, c7_m7__getanimation), 
            jr.Method("setAnimation_1", ["String"], False, c7_m8__setanimation), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c7_jinit5)],
        c7_jfields,
        c7_jclinit,
    )
}

// class GD0GDObjectsFactory$Invader3GDObjectClassGDObjectFactory

fn c8_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c8_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c8_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$Invader3", this, [], [l_width, l_height, l_name])
}

fn c8_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c8_jfields(this)
    this
}

fn c8_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Invader3GDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Invader3GDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c8_m1__get), 
            jr.Method("jinit_0", [], False, c8_jinit)],
        c8_jfields,
        c8_jclinit,
    )
}

// class GD0GDObjectsFactory$Ship

fn c9_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "ANIMATION_NAMES", jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "SHIP")]))
    jr.JNull
}

fn c9_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c9_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD0GDObjectsFactory$Ship", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c9_m7__getanimationfromindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.aget(jr.get_field(this, "ANIMATION_NAMES"), l_index)
}

fn c9_m8__getanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name]), jr.JInt(0))) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.throw(jr.new("RuntimeException", [l_animation_name]))
        jr.JNull
    })
}

fn c9_m9__setanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD0GDObjectsFactory$Ship", "animation"), jr.get(l_index))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD0GDObjectsFactory$Ship", "animation", jr.get(l_index))
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; case jr.truth(jr.eq(jr.alen(jr.get_field(this, "ANIMATION_NAMES")), jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
                    }
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c9_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []), "SPRITE")])
            c9_jfields(this)
    this
}

fn c9_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Ship",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Ship",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("ANIMATION_NAMES", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c9_m4__reset), 
            jr.Method("getAnimationFromIndex_1", ["int"], False, c9_m7__getanimationfromindex), 
            jr.Method("getAnimation_1", ["String"], False, c9_m8__getanimation), 
            jr.Method("setAnimation_1", ["String"], False, c9_m9__setanimation), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c9_jinit6)],
        c9_jfields,
        c9_jclinit,
    )
}

// class GD0GDObjectsFactory$ShipGDObjectClassGDObjectFactory

fn c10_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c10_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c10_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$Ship", this, [], [l_width, l_height, l_name])
}

fn c10_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c10_jfields(this)
    this
}

fn c10_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$ShipGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$ShipGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c10_m1__get), 
            jr.Method("jinit_0", [], False, c10_jinit)],
        c10_jfields,
        c10_jclinit,
    )
}

// class GD0GDObjectsFactory$Background

fn c11_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "ANIMATION_NAMES", jr.array_of("L", []))
    jr.JNull
}

fn c11_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c11_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD0GDObjectsFactory$Background", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c11_m7__getanimationfromindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING")
}

fn c11_m8__getanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name]), jr.JInt(0))) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.throw(jr.new("RuntimeException", [l_animation_name]))
        jr.JNull
    })
}

fn c11_m9__setanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD0GDObjectsFactory$Background", "animation"), jr.get(l_index))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD0GDObjectsFactory$Background", "animation", jr.get(l_index))
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; case jr.truth(jr.eq(jr.alen(jr.get_field(this, "ANIMATION_NAMES")), jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
                    }
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c11_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []), "SPRITE")])
            c11_jfields(this)
    this
}

fn c11_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Background",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Background",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("ANIMATION_NAMES", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c11_m4__reset), 
            jr.Method("getAnimationFromIndex_1", ["int"], False, c11_m7__getanimationfromindex), 
            jr.Method("getAnimation_1", ["String"], False, c11_m8__getanimation), 
            jr.Method("setAnimation_1", ["String"], False, c11_m9__setanimation), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c11_jinit6)],
        c11_jfields,
        c11_jclinit,
    )
}

// class GD0GDObjectsFactory$BackgroundGDObjectClassGDObjectFactory

fn c12_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c12_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c12_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$Background", this, [], [l_width, l_height, l_name])
}

fn c12_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c12_jfields(this)
    this
}

fn c12_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$BackgroundGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$BackgroundGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c12_m1__get), 
            jr.Method("jinit_0", [], False, c12_jinit)],
        c12_jfields,
        c12_jclinit,
    )
}

// class GD0GDObjectsFactory$Bullet

fn c13_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    jr.set_field(this, "ANIMATION_NAMES", jr.array_of("L", []))
    jr.JNull
}

fn c13_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c13_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD0GDObjectsFactory$Bullet", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c13_m7__getanimationfromindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING")
}

fn c13_m8__getanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name]), jr.JInt(0))) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.throw(jr.new("RuntimeException", [l_animation_name]))
        jr.JNull
    })
}

fn c13_m9__setanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD0GDObjectsFactory$Bullet", "animation"), jr.get(l_index))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD0GDObjectsFactory$Bullet", "animation", jr.get(l_index))
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; case jr.truth(jr.eq(jr.alen(jr.get_field(this, "ANIMATION_NAMES")), jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
                    }
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c13_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []), "SPRITE")])
            c13_jfields(this)
    this
}

fn c13_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Bullet",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Bullet",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("ANIMATION_NAMES", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c13_m4__reset), 
            jr.Method("getAnimationFromIndex_1", ["int"], False, c13_m7__getanimationfromindex), 
            jr.Method("getAnimation_1", ["String"], False, c13_m8__getanimation), 
            jr.Method("setAnimation_1", ["String"], False, c13_m9__setanimation), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c13_jinit6)],
        c13_jfields,
        c13_jclinit,
    )
}

// class GD0GDObjectsFactory$BulletGDObjectClassGDObjectFactory

fn c14_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c14_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c14_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$Bullet", this, [], [l_width, l_height, l_name])
}

fn c14_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c14_jfields(this)
    this
}

fn c14_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$BulletGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$BulletGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c14_m1__get), 
            jr.Method("jinit_0", [], False, c14_jinit)],
        c14_jfields,
        c14_jclinit,
    )
}

// class GD0GDObjectsFactory$Left

fn c15_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "ANIMATION_NAMES", jr.array_of("L", []))
    jr.JNull
}

fn c15_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c15_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD0GDObjectsFactory$Left", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c15_m7__getanimationfromindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING")
}

fn c15_m8__getanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name]), jr.JInt(0))) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.throw(jr.new("RuntimeException", [l_animation_name]))
        jr.JNull
    })
}

fn c15_m9__setanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD0GDObjectsFactory$Left", "animation"), jr.get(l_index))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD0GDObjectsFactory$Left", "animation", jr.get(l_index))
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; case jr.truth(jr.eq(jr.alen(jr.get_field(this, "ANIMATION_NAMES")), jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
                    }
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c15_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []), "SPRITE")])
            c15_jfields(this)
    this
}

fn c15_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Left",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Left",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("ANIMATION_NAMES", jr.JNull)],
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        [],
        [
            jr.Method("reset_0", [], False, c15_m4__reset), 
            jr.Method("getAnimationFromIndex_1", ["int"], False, c15_m7__getanimationfromindex), 
            jr.Method("getAnimation_1", ["String"], False, c15_m8__getanimation), 
            jr.Method("setAnimation_1", ["String"], False, c15_m9__setanimation), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c15_jinit6)],
        c15_jfields,
        c15_jclinit,
    )
}

// class GD0GDObjectsFactory$LeftGDObjectClassGDObjectFactory

fn c16_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c16_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c16_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$Left", this, [], [l_width, l_height, l_name])
}

fn c16_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c16_jfields(this)
    this
}

fn c16_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$LeftGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$LeftGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c16_m1__get), 
            jr.Method("jinit_0", [], False, c16_jinit)],
        c16_jfields,
        c16_jclinit,
    )
}

// class GD0GDObjectsFactory$Right

fn c17_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "ANIMATION_NAMES", jr.array_of("L", []))
    jr.JNull
}

fn c17_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c17_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD0GDObjectsFactory$Right", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c17_m7__getanimationfromindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING")
}

fn c17_m8__getanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name]), jr.JInt(0))) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.throw(jr.new("RuntimeException", [l_animation_name]))
        jr.JNull
    })
}

fn c17_m9__setanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD0GDObjectsFactory$Right", "animation"), jr.get(l_index))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD0GDObjectsFactory$Right", "animation", jr.get(l_index))
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; case jr.truth(jr.eq(jr.alen(jr.get_field(this, "ANIMATION_NAMES")), jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
                    }
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c17_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []), "SPRITE")])
            c17_jfields(this)
    this
}

fn c17_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Right",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Right",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("ANIMATION_NAMES", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c17_m4__reset), 
            jr.Method("getAnimationFromIndex_1", ["int"], False, c17_m7__getanimationfromindex), 
            jr.Method("getAnimation_1", ["String"], False, c17_m8__getanimation), 
            jr.Method("setAnimation_1", ["String"], False, c17_m9__setanimation), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c17_jinit6)],
        c17_jfields,
        c17_jclinit,
    )
}

// class GD0GDObjectsFactory$RightGDObjectClassGDObjectFactory

fn c18_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c18_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c18_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$Right", this, [], [l_width, l_height, l_name])
}

fn c18_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c18_jfields(this)
    this
}

fn c18_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$RightGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$RightGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c18_m1__get), 
            jr.Method("jinit_0", [], False, c18_jinit)],
        c18_jfields,
        c18_jclinit,
    )
}

// class GD0GDObjectsFactory$Fire

fn c19_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "ANIMATION_NAMES", jr.array_of("L", []))
    jr.JNull
}

fn c19_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c19_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD0GDObjectsFactory$Fire", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c19_m7__getanimationfromindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING")
}

fn c19_m8__getanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name]), jr.JInt(0))) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.throw(jr.new("RuntimeException", [l_animation_name]))
        jr.JNull
    })
}

fn c19_m9__setanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD0GDObjectsFactory$Fire", "animation"), jr.get(l_index))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD0GDObjectsFactory$Fire", "animation", jr.get(l_index))
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; case jr.truth(jr.eq(jr.alen(jr.get_field(this, "ANIMATION_NAMES")), jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
                    }
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c19_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []), "SPRITE")])
            c19_jfields(this)
    this
}

fn c19_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Fire",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Fire",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("ANIMATION_NAMES", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c19_m4__reset), 
            jr.Method("getAnimationFromIndex_1", ["int"], False, c19_m7__getanimationfromindex), 
            jr.Method("getAnimation_1", ["String"], False, c19_m8__getanimation), 
            jr.Method("setAnimation_1", ["String"], False, c19_m9__setanimation), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c19_jinit6)],
        c19_jfields,
        c19_jclinit,
    )
}

// class GD0GDObjectsFactory$FireGDObjectClassGDObjectFactory

fn c20_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c20_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c20_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$Fire", this, [], [l_width, l_height, l_name])
}

fn c20_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c20_jfields(this)
    this
}

fn c20_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$FireGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$FireGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c20_m1__get), 
            jr.Method("jinit_0", [], False, c20_jinit)],
        c20_jfields,
        c20_jclinit,
    )
}

// class GD0GDObjectsFactory$ScoreTEXT

fn c21_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c21_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c21_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD0GDObjectsFactory$ScoreTEXT", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c21_jinit5(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])
            c21_jfields(this)
    this
}

fn c21_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$ScoreTEXT",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$ScoreTEXT",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c21_m4__reset), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c21_jinit5)],
        c21_jfields,
        c21_jclinit,
    )
}

// class GD0GDObjectsFactory$ScoreTEXTGDObjectClassGDObjectFactory

fn c22_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c22_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c22_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$ScoreTEXT", this, [], [l_width, l_height, l_name])
}

fn c22_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c22_jfields(this)
    this
}

fn c22_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$ScoreTEXTGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$ScoreTEXTGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c22_m1__get), 
            jr.Method("jinit_0", [], False, c22_jinit)],
        c22_jfields,
        c22_jclinit,
    )
}

// class GD0GDObjectsFactory$ScoreNUM

fn c23_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c23_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c23_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD0GDObjectsFactory$ScoreNUM", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c23_jinit5(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])
            c23_jfields(this)
    this
}

fn c23_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$ScoreNUM",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$ScoreNUM",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c23_m4__reset), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c23_jinit5)],
        c23_jfields,
        c23_jclinit,
    )
}

// class GD0GDObjectsFactory$ScoreNUMGDObjectClassGDObjectFactory

fn c24_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c24_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c24_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$ScoreNUM", this, [], [l_width, l_height, l_name])
}

fn c24_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c24_jfields(this)
    this
}

fn c24_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$ScoreNUMGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$ScoreNUMGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c24_m1__get), 
            jr.Method("jinit_0", [], False, c24_jinit)],
        c24_jfields,
        c24_jclinit,
    )
}

// class GD0GDObjectsFactory$UFO

fn c25_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "ANIMATION_NAMES", jr.array_of("L", []))
    jr.JNull
}

fn c25_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c25_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD0GDObjectsFactory$UFO", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c25_m7__getanimationfromindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING")
}

fn c25_m8__getanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name]), jr.JInt(0))) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.throw(jr.new("RuntimeException", [l_animation_name]))
        jr.JNull
    })
}

fn c25_m9__setanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD0GDObjectsFactory$UFO", "animation"), jr.get(l_index))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD0GDObjectsFactory$UFO", "animation", jr.get(l_index))
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; case jr.truth(jr.eq(jr.alen(jr.get_field(this, "ANIMATION_NAMES")), jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
                    }
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c25_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []), "SPRITE")])
            c25_jfields(this)
    this
}

fn c25_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$UFO",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$UFO",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("ANIMATION_NAMES", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c25_m4__reset), 
            jr.Method("getAnimationFromIndex_1", ["int"], False, c25_m7__getanimationfromindex), 
            jr.Method("getAnimation_1", ["String"], False, c25_m8__getanimation), 
            jr.Method("setAnimation_1", ["String"], False, c25_m9__setanimation), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c25_jinit6)],
        c25_jfields,
        c25_jclinit,
    )
}

// class GD0GDObjectsFactory$UFOGDObjectClassGDObjectFactory

fn c26_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c26_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c26_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$UFO", this, [], [l_width, l_height, l_name])
}

fn c26_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c26_jfields(this)
    this
}

fn c26_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$UFOGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$UFOGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c26_m1__get), 
            jr.Method("jinit_0", [], False, c26_jinit)],
        c26_jfields,
        c26_jclinit,
    )
}

// class GD0GDObjectsFactory$Bomb

fn c27_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "ANIMATION_NAMES", jr.array_of("L", []))
    jr.JNull
}

fn c27_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c27_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD0GDObjectsFactory$Bomb", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c27_m7__getanimationfromindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING")
}

fn c27_m8__getanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name]), jr.JInt(0))) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.throw(jr.new("RuntimeException", [l_animation_name]))
        jr.JNull
    })
}

fn c27_m9__setanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD0GDObjectsFactory$Bomb", "animation"), jr.get(l_index))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD0GDObjectsFactory$Bomb", "animation", jr.get(l_index))
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; case jr.truth(jr.eq(jr.alen(jr.get_field(this, "ANIMATION_NAMES")), jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
                    }
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c27_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []), "SPRITE")])
            c27_jfields(this)
    this
}

fn c27_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Bomb",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Bomb",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("ANIMATION_NAMES", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c27_m4__reset), 
            jr.Method("getAnimationFromIndex_1", ["int"], False, c27_m7__getanimationfromindex), 
            jr.Method("getAnimation_1", ["String"], False, c27_m8__getanimation), 
            jr.Method("setAnimation_1", ["String"], False, c27_m9__setanimation), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c27_jinit6)],
        c27_jfields,
        c27_jclinit,
    )
}

// class GD0GDObjectsFactory$BombGDObjectClassGDObjectFactory

fn c28_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c28_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c28_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$Bomb", this, [], [l_width, l_height, l_name])
}

fn c28_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c28_jfields(this)
    this
}

fn c28_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$BombGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$BombGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c28_m1__get), 
            jr.Method("jinit_0", [], False, c28_jinit)],
        c28_jfields,
        c28_jclinit,
    )
}

// class GD0GDObjectsFactory$Count

fn c29_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c29_jclinit(this: jr.V) -&gt; jr.V {
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    jr.JNull
}

fn c29_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD0GDObjectsFactory$Count", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c29_jinit5(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])
            c29_jfields(this)
    this
}

fn c29_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Count",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Count",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c29_m4__reset), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c29_jinit5)],
        c29_jfields,
        c29_jclinit,
    )
}

// class GD0GDObjectsFactory$CountGDObjectClassGDObjectFactory

fn c30_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c30_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c30_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$Count", this, [], [l_width, l_height, l_name])
}

fn c30_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c30_jfields(this)
    this
}

fn c30_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$CountGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$CountGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c30_m1__get), 
            jr.Method("jinit_0", [], False, c30_jinit)],
        c30_jfields,
        c30_jclinit,
    )
}

// class GD0GDObjectsFactory$BombTextNUM

fn c31_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c31_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c31_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD0GDObjectsFactory$BombTextNUM", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c31_jinit5(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])
            c31_jfields(this)
    this
}

fn c31_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$BombTextNUM",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$BombTextNUM",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c31_m4__reset), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c31_jinit5)],
        c31_jfields,
        c31_jclinit,
    )
}

// class GD0GDObjectsFactory$BombTextNUMGDObjectClassGDObjectFactory

fn c32_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c32_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c32_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$BombTextNUM", this, [], [l_width, l_height, l_name])
}

fn c32_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c32_jfields(this)
    this
}

fn c32_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$BombTextNUMGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$BombTextNUMGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c32_m1__get), 
            jr.Method("jinit_0", [], False, c32_jinit)],
        c32_jfields,
        c32_jclinit,
    )
}

// class GD0GDObjectsFactory$Base

fn c33_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "ANIMATION_NAMES", jr.array_of("L", []))
    jr.JNull
}

fn c33_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c33_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD0GDObjectsFactory$Base", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c33_m7__getanimationfromindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING")
}

fn c33_m8__getanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name]), jr.JInt(0))) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.throw(jr.new("RuntimeException", [l_animation_name]))
        jr.JNull
    })
}

fn c33_m9__setanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD0GDObjectsFactory$Base", "animation"), jr.get(l_index))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD0GDObjectsFactory$Base", "animation", jr.get(l_index))
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; case jr.truth(jr.eq(jr.alen(jr.get_field(this, "ANIMATION_NAMES")), jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
                    }
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c33_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []), "SPRITE")])
            c33_jfields(this)
    this
}

fn c33_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$Base",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$Base",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("ANIMATION_NAMES", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c33_m4__reset), 
            jr.Method("getAnimationFromIndex_1", ["int"], False, c33_m7__getanimationfromindex), 
            jr.Method("getAnimation_1", ["String"], False, c33_m8__getanimation), 
            jr.Method("setAnimation_1", ["String"], False, c33_m9__setanimation), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c33_jinit6)],
        c33_jfields,
        c33_jclinit,
    )
}

// class GD0GDObjectsFactory$BaseGDObjectClassGDObjectFactory

fn c34_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c34_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c34_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD0GDObjectsFactory$Base", this, [], [l_width, l_height, l_name])
}

fn c34_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c34_jfields(this)
    this
}

fn c34_class() -&gt; jr.Class {
    jr.Class(
        "GD0GDObjectsFactory$BaseGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD0GDObjectsFactory$BaseGDObjectClassGDObjectFactory",
        "GDObjectFactory",
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c34_m1__get), 
            jr.Method("jinit_0", [], False, c34_jinit)],
        c34_jfields,
        c34_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class(), c6_class(), c7_class(), c8_class(), c9_class(), c10_class(), c11_class(), c12_class()]
}

// class GD1GDObjectsFactory

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "basicColorUtil", jr.call_static("BasicColorUtil", "getInstance_0", []))
    jr.set_field(this, "gdBehaviorUtil", jr.call_static("GDBehaviorUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "BackgroundGDObjectFactory", jr.new_with("GD1GDObjectsFactory$BackgroundGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "TitleGDObjectFactory", jr.new_with("GD1GDObjectsFactory$TitleGDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "Instruction1GDObjectFactory", jr.new_with("GD1GDObjectsFactory$Instruction1GDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "Instruction2GDObjectFactory", jr.new_with("GD1GDObjectsFactory$Instruction2GDObjectClassGDObjectFactory", this, [], []))
    jr.set_field(this, "Instruction1bGDObjectFactory", jr.new_with("GD1GDObjectsFactory$Instruction1bGDObjectClassGDObjectFactory", this, [], []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1GDObjectsFactory", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1GDObjectsFactory", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD1GDObjectsFactory", "instance", jr.new("GD1GDObjectsFactory", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD1GDObjectsFactory", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GD1GDObjectsFactory", "instance")
}

fn c1_jinit30(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "START"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "END"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1GDObjectsFactory",
        "org.allbinary.game.canvas.GD1GDObjectsFactory",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("pointFactory", jr.JNull), #("basicColorUtil", jr.JNull), #("gdBehaviorUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull), #("BackgroundGDObjectFactory", jr.JNull), #("TitleGDObjectFactory", jr.JNull), #("Instruction1GDObjectFactory", jr.JNull), #("Instruction2GDObjectFactory", jr.JNull), #("Instruction1bGDObjectFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstanceOrCreate_0", [], True, c1_m2__getinstanceorcreate), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit30)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD1GDObjectsFactory$Enemy

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD1GDObjectsFactory$Enemy", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c2_jinit3(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name, l_type] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, l_type])
            c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Enemy",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Enemy",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c2_m4__reset), 
            jr.Method("jinit_4", ["int", "int", "String", "String"], False, c2_jinit3)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD1GDObjectsFactory$Background

fn c3_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "ANIMATION_NAMES", jr.array_of("L", []))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c3_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD1GDObjectsFactory$Background", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c3_m7__getanimationfromindex(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING")
}

fn c3_m8__getanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name]), jr.JInt(0))) {
                    True -&gt; {
                    jr.ret(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)))
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.throw(jr.new("RuntimeException", [l_animation_name]))
        jr.JNull
    })
}

fn c3_m9__setanimation(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_animation_name] = jargs
    jr.method(fn() {
                let l_size = jr.as_i(jr.alen(jr.get_field(this, "ANIMATION_NAMES")))
                {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.get_field(this, "ANIMATION_NAMES"), jr.get(l_index)), l_animation_name)) {
                    True -&gt; {
                    case jr.truth(jr.ne(jr.get_inherited(this, "GD1GDObjectsFactory$Background", "animation"), jr.get(l_index))) {
                        True -&gt; {
                        jr.set_inherited(this, "GD1GDObjectsFactory$Background", "animation", jr.get(l_index))
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; case jr.truth(jr.eq(jr.alen(jr.get_field(this, "ANIMATION_NAMES")), jr.JInt(1))) {
                        True -&gt; {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -&gt; {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                    }
                    }
                    Nil
                }
                    False -&gt; Nil
                }
                Nil
            })
                Nil
            }
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c3_jinit6(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []), "SPRITE")])
            c3_jfields(this)
    this
}

fn c3_class() -&gt; jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Background",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Background",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull), #("ANIMATION_NAMES", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c3_m4__reset), 
            jr.Method("getAnimationFromIndex_1", ["int"], False, c3_m7__getanimationfromindex), 
            jr.Method("getAnimation_1", ["String"], False, c3_m8__getanimation), 
            jr.Method("setAnimation_1", ["String"], False, c3_m9__setanimation), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c3_jinit6)],
        c3_jfields,
        c3_jclinit,
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    )
}

// class GD1GDObjectsFactory$BackgroundGDObjectClassGDObjectFactory

fn c4_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c4_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c4_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD1GDObjectsFactory$Background", this, [], [l_width, l_height, l_name])
}

fn c4_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c4_jfields(this)
    this
}

fn c4_class() -&gt; jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$BackgroundGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$BackgroundGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c4_m1__get), 
            jr.Method("jinit_0", [], False, c4_jinit)],
        c4_jfields,
        c4_jclinit,
    )
}

// class GD1GDObjectsFactory$Title

fn c5_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c5_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c5_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD1GDObjectsFactory$Title", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c5_jinit5(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])
            c5_jfields(this)
    this
}

fn c5_class() -&gt; jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Title",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Title",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c5_m4__reset), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c5_jinit5)],
        c5_jfields,
        c5_jclinit,
    )
}

// class GD1GDObjectsFactory$TitleGDObjectClassGDObjectFactory

fn c6_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c6_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c6_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD1GDObjectsFactory$Title", this, [], [l_width, l_height, l_name])
}

fn c6_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c6_jfields(this)
    this
}

fn c6_class() -&gt; jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$TitleGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$TitleGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c6_m1__get), 
            jr.Method("jinit_0", [], False, c6_jinit)],
        c6_jfields,
        c6_jclinit,
    )
}

// class GD1GDObjectsFactory$Instruction1

fn c7_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c7_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c7_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD1GDObjectsFactory$Instruction1", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c7_jinit5(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])
            c7_jfields(this)
    this
}

fn c7_class() -&gt; jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Instruction1",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction1",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c7_m4__reset), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c7_jinit5)],
        c7_jfields,
        c7_jclinit,
    )
}

// class GD1GDObjectsFactory$Instruction1GDObjectClassGDObjectFactory

fn c8_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c8_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c8_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD1GDObjectsFactory$Instruction1", this, [], [l_width, l_height, l_name])
}

fn c8_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c8_jfields(this)
    this
}

fn c8_class() -&gt; jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Instruction1GDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction1GDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c8_m1__get), 
            jr.Method("jinit_0", [], False, c8_jinit)],
        c8_jfields,
        c8_jclinit,
    )
}

// class GD1GDObjectsFactory$Instruction2

fn c9_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c9_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c9_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD1GDObjectsFactory$Instruction2", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c9_jinit5(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])
            c9_jfields(this)
    this
}

fn c9_class() -&gt; jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Instruction2",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction2",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c9_m4__reset), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c9_jinit5)],
        c9_jfields,
        c9_jclinit,
    )
}

// class GD1GDObjectsFactory$Instruction2GDObjectClassGDObjectFactory

fn c10_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c10_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c10_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD1GDObjectsFactory$Instruction2", this, [], [l_width, l_height, l_name])
}

fn c10_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c10_jfields(this)
    this
}

fn c10_class() -&gt; jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Instruction2GDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction2GDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c10_m1__get), 
            jr.Method("jinit_0", [], False, c10_jinit)],
        c10_jfields,
        c10_jclinit,
    )
}

// class GD1GDObjectsFactory$Instruction1b

fn c11_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.JNull
}

fn c11_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c11_m4__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
            jr.call(jr.get_inherited(this, "GD1GDObjectsFactory$Instruction1b", "initialVariables"), "reset_0", [])
    jr.JNull
}

fn c11_jinit5(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
            jr.super_init("GDObject", this, [l_width, l_height, l_name, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])
            c11_jfields(this)
    this
}

fn c11_class() -&gt; jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Instruction1b",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction1b",
        "GDObject",
        [],
        False,
        [#("jouter", jr.JNull), #("globals", jr.JNull), #("stringUtil", jr.JNull), #("tsUtil", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c11_m4__reset), 
            jr.Method("jinit_3", ["int", "int", "String"], False, c11_jinit5)],
        c11_jfields,
        c11_jclinit,
    )
}

// class GD1GDObjectsFactory$Instruction1bGDObjectClassGDObjectFactory

fn c12_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c12_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c12_m1__get(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_width, l_height, l_name] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new_with("GD1GDObjectsFactory$Instruction1b", this, [], [l_width, l_height, l_name])
}

fn c12_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDObjectFactory", this, [])
    c12_jfields(this)
    this
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>}

fn c12_class() -&gt; jr.Class {
    jr.Class(
        "GD1GDObjectsFactory$Instruction1bGDObjectClassGDObjectFactory",
        "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction1bGDObjectClassGDObjectFactory",
        "GDObjectFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("get_3", ["int", "int", "String"], False, c12_m1__get), 
            jr.Method("jinit_0", [], False, c12_jinit)],
        c12_jfields,
        c12_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
