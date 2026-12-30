// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDParameterFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "OBJECT", jr.JStr("anyType"))
    jr.set_field(this, "OBJECT_PTR", jr.JStr("objectPtr"))
    jr.set_field(this, "OBJECT_LIST", jr.JStr("objectList"))
    jr.set_field(this, "OBJECT_LIST_WITHOUT_PICKING", jr.JStr("objectListWithoutPicking"))
    jr.set_field(this, "BEHAVIOR", jr.JStr("behavior"))
    jr.set_field(this, "NUMBER", jr.JStr("number"))
    jr.set_field(this, "EXPRESSION", jr.JStr("expression"))
    jr.set_field(this, "CAMERA", jr.JStr("camera"))
    jr.set_field(this, "FORCE_MULTIPLIER", jr.JStr("forceMultiplier"))
    jr.set_field(this, "STRING", jr.JStr("string"))
    jr.set_field(this, "LAYER", jr.JStr("layer"))
    jr.set_field(this, "COLOR", jr.JStr("color"))
    jr.set_field(this, "FILE", jr.JStr("file"))
    jr.set_field(this, "JOY_AXIS", jr.JStr("joyaxis"))
    jr.set_field(this, "STRING_WITH_SELECTOR", jr.JStr("stringWithSelector"))
    jr.set_field(this, "SCENE_NAME", jr.JStr("sceneName"))
    jr.set_field(this, "OBJECT_POINT_NAME", jr.JStr("objectPointName"))
    jr.set_field(this, "OBJECT_ANIMATION_NAME", jr.JStr("objectAnimationName"))
    jr.set_field(this, "VARIABLE", jr.JStr("variable"))
    jr.set_field(this, "OBJECT_VAR", jr.JStr("objectvar"))
    jr.set_field(this, "GLOBAL_VAR", jr.JStr("globalvar"))
    jr.set_field(this, "SCENE_VAR", jr.JStr("scenevar"))
    jr.set_field(this, "RELATIONAL_OPERATOR", jr.JStr("relationalOperator"))
    jr.set_field(this, "OPERATOR", jr.JStr("operator"))
    jr.set_field(this, "TRUE_OR_FALSE", jr.JStr("trueorfale"))
    jr.set_field(this, "YES_OR_NO", jr.JStr("yesorno"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDParameterFactory", "instance", jr.new("GDParameterFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDParameterFactory", "instance")
}

fn c1_m29__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_parameter_type] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "OBJECT")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "OBJECT"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "OBJECT_PTR")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "OBJECT_PTR"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "OBJECT_LIST")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "OBJECT_LIST"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "OBJECT_LIST_WITHOUT_PICKING")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "OBJECT_LIST_WITHOUT_PICKING"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "BEHAVIOR")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "BEHAVIOR"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "NUMBER")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "NUMBER"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "EXPRESSION")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "EXPRESSION"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "CAMERA")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "CAMERA"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "FORCE_MULTIPLIER")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "FORCE_MULTIPLIER"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "STRING")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "STRING"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "LAYER")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "LAYER"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "COLOR")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "COLOR"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "FILE")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "FILE"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "JOY_AXIS")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "JOY_AXIS"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "STRING_WITH_SELECTOR")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "STRING_WITH_SELECTOR"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "SCENE_NAME")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "SCENE_NAME"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "OBJECT_POINT_NAME")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "OBJECT_POINT_NAME"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "OBJECT_ANIMATION_NAME")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "OBJECT_ANIMATION_NAME"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "VARIABLE")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "VARIABLE"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "OBJECT_VAR")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "OBJECT_VAR"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "GLOBAL_VAR")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "GLOBAL_VAR"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "SCENE_VAR")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "SCENE_VAR"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_parameter_type, "compareTo_1", [jr.get_field(this, "RELATIONAL_OPERATOR")]), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "RELATIONAL_OPERATOR"))
            Nil
        }
            False -> {
            jr.throw(jr.new("RuntimeException", []))
            Nil
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        }
        jr.JNull
    })
}

fn c1_m30__isobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_parameter_type] = jargs
    case jr.truth(case jr.truth(case jr.truth(jr.eq(l_parameter_type, jr.get_field(this, "OBJECT"))) { True -> jr.JBool(True) False -> jr.eq(l_parameter_type, jr.get_field(this, "OBJECT_PTR")) }) { True -> jr.JBool(True) False -> jr.eq(l_parameter_type, jr.get_field(this, "OBJECT_LIST")) }) { True -> jr.JBool(True) False -> jr.eq(l_parameter_type, jr.get_field(this, "OBJECT_LIST_WITHOUT_PICKING")) }
}

fn c1_m31__isbehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_parameter_type] = jargs
    jr.eq(l_parameter_type, jr.get_field(this, "BEHAVIOR"))
}

fn c1_m32__isexpression(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_parameter_type] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(l_type, jr.get_field(this, "NUMBER"))) {
            True -> {
            jr.ret(case jr.truth(case jr.truth(jr.eq(l_parameter_type, jr.get_field(this, "EXPRESSION"))) { True -> jr.JBool(True) False -> jr.eq(l_parameter_type, jr.get_field(this, "CAMERA")) }) { True -> jr.JBool(True) False -> jr.eq(l_parameter_type, jr.get_field(this, "FORCE_MULTIPLIER")) })
            Nil
        }
            False -> case jr.truth(jr.eq(l_type, jr.JStr("string"))) {
            True -> {
            jr.ret(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(l_parameter_type, jr.get_field(this, "STRING"))) { True -> jr.JBool(True) False -> jr.eq(l_parameter_type, jr.get_field(this, "LAYER")) }) { True -> jr.JBool(True) False -> jr.eq(l_parameter_type, jr.get_field(this, "COLOR")) }) { True -> jr.JBool(True) False -> jr.eq(l_parameter_type, jr.get_field(this, "FILE")) }) { True -> jr.JBool(True) False -> jr.eq(l_parameter_type, jr.get_field(this, "JOY_AXIS")) }) { True -> jr.JBool(True) False -> jr.eq(l_parameter_type, jr.get_field(this, "STRING_WITH_SELECTOR")) }) { True -> jr.JBool(True) False -> jr.eq(l_parameter_type, jr.get_field(this, "SCENE_NAME")) }) { True -> jr.JBool(True) False -> jr.eq(l_parameter_type, jr.get_field(this, "OBJECT_POINT_NAME")) }) { True -> jr.JBool(True) False -> jr.eq(l_parameter_type, jr.get_field(this, "OBJECT_ANIMATION_NAME")) })
            Nil
        }
            False -> case jr.truth(jr.eq(l_type, jr.get_field(this, "VARIABLE"))) {
            True -> {
            jr.ret(case jr.truth(case jr.truth(jr.eq(l_parameter_type, jr.get_field(this, "OBJECT_VAR"))) { True -> jr.JBool(True) False -> jr.eq(l_parameter_type, jr.get_field(this, "GLOBAL_VAR")) }) { True -> jr.JBool(True) False -> jr.eq(l_parameter_type, jr.get_field(this, "SCENE_VAR")) })
            Nil
        }
            False -> Nil
        }
        }
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDParameterFactory",
        "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory",
        "Object",
        [],
        False,
        [#("OBJECT", jr.JNull), #("OBJECT_PTR", jr.JNull), #("OBJECT_LIST", jr.JNull), #("OBJECT_LIST_WITHOUT_PICKING", jr.JNull), #("BEHAVIOR", jr.JNull), #("NUMBER", jr.JNull), #("EXPRESSION", jr.JNull), #("CAMERA", jr.JNull), #("FORCE_MULTIPLIER", jr.JNull), #("STRING", jr.JNull), #("LAYER", jr.JNull), #("COLOR", jr.JNull), #("FILE", jr.JNull), #("JOY_AXIS", jr.JNull), #("STRING_WITH_SELECTOR", jr.JNull), #("SCENE_NAME", jr.JNull), #("OBJECT_POINT_NAME", jr.JNull), #("OBJECT_ANIMATION_NAME", jr.JNull), #("VARIABLE", jr.JNull), #("OBJECT_VAR", jr.JNull), #("GLOBAL_VAR", jr.JNull), #("SCENE_VAR", jr.JNull), #("RELATIONAL_OPERATOR", jr.JNull), #("OPERATOR", jr.JNull), #("TRUE_OR_FALSE", jr.JNull), #("YES_OR_NO", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("get_1", ["String"], False, c1_m29__get), 
            jr.Method("isObject_1", ["String"], False, c1_m30__isobject), 
            jr.Method("isBehavior_1", ["String"], False, c1_m31__isbehavior), 
            jr.Method("isExpression_2", ["String", "String"], False, c1_m32__isexpression), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

