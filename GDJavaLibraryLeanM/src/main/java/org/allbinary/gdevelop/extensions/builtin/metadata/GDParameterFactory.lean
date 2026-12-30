-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDParameterFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "OBJECT" (JV.str "anyType")
    JR.setField this "OBJECT_PTR" (JV.str "objectPtr")
    JR.setField this "OBJECT_LIST" (JV.str "objectList")
    JR.setField this "OBJECT_LIST_WITHOUT_PICKING" (JV.str "objectListWithoutPicking")
    JR.setField this "BEHAVIOR" (JV.str "behavior")
    JR.setField this "NUMBER" (JV.str "number")
    JR.setField this "EXPRESSION" (JV.str "expression")
    JR.setField this "CAMERA" (JV.str "camera")
    JR.setField this "FORCE_MULTIPLIER" (JV.str "forceMultiplier")
    JR.setField this "STRING" (JV.str "string")
    JR.setField this "LAYER" (JV.str "layer")
    JR.setField this "COLOR" (JV.str "color")
    JR.setField this "FILE" (JV.str "file")
    JR.setField this "JOY_AXIS" (JV.str "joyaxis")
    JR.setField this "STRING_WITH_SELECTOR" (JV.str "stringWithSelector")
    JR.setField this "SCENE_NAME" (JV.str "sceneName")
    JR.setField this "OBJECT_POINT_NAME" (JV.str "objectPointName")
    JR.setField this "OBJECT_ANIMATION_NAME" (JV.str "objectAnimationName")
    JR.setField this "VARIABLE" (JV.str "variable")
    JR.setField this "OBJECT_VAR" (JV.str "objectvar")
    JR.setField this "GLOBAL_VAR" (JV.str "globalvar")
    JR.setField this "SCENE_VAR" (JV.str "scenevar")
    JR.setField this "RELATIONAL_OPERATOR" (JV.str "relationalOperator")
    JR.setField this "OPERATOR" (JV.str "operator")
    JR.setField this "TRUE_OR_FALSE" (JV.str "trueorfale")
    JR.setField this "YES_OR_NO" (JV.str "yesorno")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDParameterFactory" "instance" (<- JR.new "GDParameterFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDParameterFactory" "instance")


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parameterType : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "OBJECT")]) (JV.int 0)) then
        return (<- JR.getField this "OBJECT")
    else
        if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "OBJECT_PTR")]) (JV.int 0)) then
            return (<- JR.getField this "OBJECT_PTR")
        else
            if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "OBJECT_LIST")]) (JV.int 0)) then
                return (<- JR.getField this "OBJECT_LIST")
            else
                if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "OBJECT_LIST_WITHOUT_PICKING")]) (JV.int 0)) then
                    return (<- JR.getField this "OBJECT_LIST_WITHOUT_PICKING")
                else
                    if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "BEHAVIOR")]) (JV.int 0)) then
                        return (<- JR.getField this "BEHAVIOR")
                    else
                        if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "NUMBER")]) (JV.int 0)) then
                            return (<- JR.getField this "NUMBER")
                        else
                            if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "EXPRESSION")]) (JV.int 0)) then
                                return (<- JR.getField this "EXPRESSION")
                            else
                                if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "CAMERA")]) (JV.int 0)) then
                                    return (<- JR.getField this "CAMERA")
                                else
                                    if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "FORCE_MULTIPLIER")]) (JV.int 0)) then
                                        return (<- JR.getField this "FORCE_MULTIPLIER")
                                    else
                                        if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "STRING")]) (JV.int 0)) then
                                            return (<- JR.getField this "STRING")
                                        else
                                            if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "LAYER")]) (JV.int 0)) then
                                                return (<- JR.getField this "LAYER")
                                            else
                                                if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "COLOR")]) (JV.int 0)) then
                                                    return (<- JR.getField this "COLOR")
                                                else
                                                    if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "FILE")]) (JV.int 0)) then
                                                        return (<- JR.getField this "FILE")
                                                    else
                                                        if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "JOY_AXIS")]) (JV.int 0)) then
                                                            return (<- JR.getField this "JOY_AXIS")
                                                        else
                                                            if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "STRING_WITH_SELECTOR")]) (JV.int 0)) then
                                                                return (<- JR.getField this "STRING_WITH_SELECTOR")
                                                            else
                                                                if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "SCENE_NAME")]) (JV.int 0)) then
                                                                    return (<- JR.getField this "SCENE_NAME")
                                                                else
                                                                    if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "OBJECT_POINT_NAME")]) (JV.int 0)) then
                                                                        return (<- JR.getField this "OBJECT_POINT_NAME")
                                                                    else
                                                                        if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "OBJECT_ANIMATION_NAME")]) (JV.int 0)) then
                                                                            return (<- JR.getField this "OBJECT_ANIMATION_NAME")
                                                                        else
                                                                            if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "VARIABLE")]) (JV.int 0)) then
                                                                                return (<- JR.getField this "VARIABLE")
                                                                            else
                                                                                if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "OBJECT_VAR")]) (JV.int 0)) then
                                                                                    return (<- JR.getField this "OBJECT_VAR")
                                                                                else
                                                                                    if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "GLOBAL_VAR")]) (JV.int 0)) then
                                                                                        return (<- JR.getField this "GLOBAL_VAR")
                                                                                    else
                                                                                        if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "SCENE_VAR")]) (JV.int 0)) then
                                                                                            return (<- JR.getField this "SCENE_VAR")
                                                                                        else
                                                                                            if JR.truth (<- JR.eq (<- JR.call l_parameterType "compareTo_1" #[(<- JR.getField this "RELATIONAL_OPERATOR")]) (JV.int 0)) then
                                                                                                return (<- JR.getField this "RELATIONAL_OPERATOR")
                                                                                            else
                                                                                                throw (<- JR.new "RuntimeException" #[])
    pure JV.null


def m_isObject_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parameterType : JV := (JR.arg jargs 0)
    return (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq l_parameterType (<- JR.getField this "OBJECT")) (do pure (<- JR.eq l_parameterType (<- JR.getField this "OBJECT_PTR")))) (do pure (<- JR.eq l_parameterType (<- JR.getField this "OBJECT_LIST")))) (do pure (<- JR.eq l_parameterType (<- JR.getField this "OBJECT_LIST_WITHOUT_PICKING"))))


def m_isBehavior_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parameterType : JV := (JR.arg jargs 0)
    return (<- JR.eq l_parameterType (<- JR.getField this "BEHAVIOR"))


def m_isExpression_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_parameterType : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.eq l_type (<- JR.getField this "NUMBER")) then
        return (<- JR.cor (<- JR.cor (<- JR.eq l_parameterType (<- JR.getField this "EXPRESSION")) (do pure (<- JR.eq l_parameterType (<- JR.getField this "CAMERA")))) (do pure (<- JR.eq l_parameterType (<- JR.getField this "FORCE_MULTIPLIER"))))
    else
        if JR.truth (<- JR.eq l_type (JV.str "string")) then
            return (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq l_parameterType (<- JR.getField this "STRING")) (do pure (<- JR.eq l_parameterType (<- JR.getField this "LAYER")))) (do pure (<- JR.eq l_parameterType (<- JR.getField this "COLOR")))) (do pure (<- JR.eq l_parameterType (<- JR.getField this "FILE")))) (do pure (<- JR.eq l_parameterType (<- JR.getField this "JOY_AXIS")))) (do pure (<- JR.eq l_parameterType (<- JR.getField this "STRING_WITH_SELECTOR")))) (do pure (<- JR.eq l_parameterType (<- JR.getField this "SCENE_NAME")))) (do pure (<- JR.eq l_parameterType (<- JR.getField this "OBJECT_POINT_NAME")))) (do pure (<- JR.eq l_parameterType (<- JR.getField this "OBJECT_ANIMATION_NAME"))))
        else
            if JR.truth (<- JR.eq l_type (<- JR.getField this "VARIABLE")) then
                return (<- JR.cor (<- JR.cor (<- JR.eq l_parameterType (<- JR.getField this "OBJECT_VAR")) (do pure (<- JR.eq l_parameterType (<- JR.getField this "GLOBAL_VAR")))) (do pure (<- JR.eq l_parameterType (<- JR.getField this "SCENE_VAR"))))
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDParameterFactory",
    javaName := "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("OBJECT", JV.null), ("OBJECT_PTR", JV.null), ("OBJECT_LIST", JV.null), ("OBJECT_LIST_WITHOUT_PICKING", JV.null), ("BEHAVIOR", JV.null), ("NUMBER", JV.null), ("EXPRESSION", JV.null), ("CAMERA", JV.null), ("FORCE_MULTIPLIER", JV.null), ("STRING", JV.null), ("LAYER", JV.null), ("COLOR", JV.null), ("FILE", JV.null), ("JOY_AXIS", JV.null), ("STRING_WITH_SELECTOR", JV.null), ("SCENE_NAME", JV.null), ("OBJECT_POINT_NAME", JV.null), ("OBJECT_ANIMATION_NAME", JV.null), ("VARIABLE", JV.null), ("OBJECT_VAR", JV.null), ("GLOBAL_VAR", JV.null), ("SCENE_VAR", JV.null), ("RELATIONAL_OPERATOR", JV.null), ("OPERATOR", JV.null), ("TRUE_OR_FALSE", JV.null), ("YES_OR_NO", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("get_1", #["String"], false, m_get_1), 
        ("isObject_1", #["String"], false, m_isObject_1), 
        ("isBehavior_1", #["String"], false, m_isBehavior_1), 
        ("isExpression_2", #["String", "String"], false, m_isExpression_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDParameterFactory


