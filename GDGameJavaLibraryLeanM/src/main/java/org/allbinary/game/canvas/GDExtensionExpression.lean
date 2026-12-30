-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDExtensionExpression

def jfields (this : JV) : JM JV := do
    JR.setField this "result" (JV.int 0)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processExtensionParams_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_objects : JV := (JR.arg jargs 0)
    let mut l_ints : JV := (JR.arg jargs 1)
    let mut l_longs : JV := (JR.arg jargs 2)
    let mut l_floats : JV := (JR.arg jargs 3)
    let mut l_frame : JV := (<- JR.new "GDExtensionExpression_Frame" #[(<- JR.callStatic "GDSceneGlobals" "current_0" #[]), (<- JR.getField this "game"), (<- JR.getField this "registry")])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne l_objects JV.null) (do pure (<- JR.gt (<- JR.alen l_objects) (JV.int 0)))) (do pure (<- JR.instanceOf (<- JR.aget l_objects (JV.int 0)) "HashMap"))) then
        for jeach0 in (<- JR.elements (<- JR.call ((<- JR.aget l_objects (JV.int 0))) "entrySet_0" #[])) do
            let mut l_entry : JV := jeach0
            if JR.truth (<- JR.instanceOf (<- JR.call l_entry "getValue_0" #[]) "GDGameLayer") then
                let _ := (<- JR.call l_frame "bind_2" #[(<- JR.callStatic "String" "valueOf_1" #[(<- JR.call l_entry "getKey_0" #[])]), (<- JR.call l_entry "getValue_0" #[])])
                pure ()
            pure ()
        pure ()
    if true then
        let mut l_i : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen (<- JR.getField this "names")))) then break
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne l_objects JV.null) (do pure (<- JR.lt l_i (<- JR.alen l_objects)))) (do pure (<- JR.ne (<- JR.aget l_objects l_i) JV.null))) then
                let _ := (<- JR.call l_frame "bind_2" #[(<- JR.aget (<- JR.getField this "names") l_i), (<- JR.aget l_objects l_i)])
                pure ()
            else
                if JR.truth (<- JR.cand (<- JR.ne l_ints JV.null) (do pure (<- JR.lt l_i (<- JR.alen l_ints)))) then
                    let _ := (<- JR.call l_frame "bind_2" #[(<- JR.aget (<- JR.getField this "names") l_i), (<- JR.aget l_ints l_i)])
                    pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    try
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne l_objects JV.null) (do pure (<- JR.gt (<- JR.alen l_objects) (JV.int 0)))) (do pure (<- JR.instanceOf (<- JR.aget l_objects (JV.int 0)) "Object"))) then
            for jeach1 in (<- JR.elements (<- JR.aget l_objects (JV.int 0))) do
                let mut l_entry : JV := jeach1
                let _ := (<- JR.call l_frame "defaultValue_3" #[(<- JR.aget l_entry (JV.int 0)), (<- JR.aget l_entry (JV.int 1)), (<- JR.aget l_entry (JV.int 2))])
                pure ()
            pure ()
        let _ := (<- JR.call this "evaluate_1" #[l_frame])
        JR.setField this "result" (<- JR.cond (<- JR.getField l_frame "hasReturn") (do pure (<- JR.getField l_frame "returned")) (do pure (<- JR.callStatic "Double" "valueOf_1" #[(<- JR.getField l_frame "result")])))
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_problem : JV := jex0
            throw (<- JR.new "IllegalStateException" #[l_problem])
        else
            throw jex0
    pure JV.null


def m_applyTo_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_caller : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_defaults : JV := (JR.arg jargs 2)
    let mut l_args : JV := (<- JR.newArray "L" 1 #[(<- JR.alen (<- JR.getField this "names"))])
    JR.aset l_args (JV.int 0) l_defaults
    JR.aset l_args (JV.int 1) l_layer
    JR.aset l_args (JV.int 2) (<- JR.call l_caller "p_1" #[(JV.int 1)])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 3))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_args))) then break
            let mut l_argument : JV := (<- JR.call l_caller "p_1" #[(<- JR.sub l_i (JV.int 1))])
            if JR.truth (<- JR.call this "numericParameter_1" #[l_i]) then
                JR.aset l_args l_i (<- JR.callStatic "Double" "valueOf_1" #[(<- JR.call l_caller "n_1" #[(<- JR.sub l_i (JV.int 1))])])
                pure ()
            else
                JR.aset l_args l_i l_argument
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    let _ := (<- JR.call this "processExtensionParams_4" #[l_args, (<- JR.newArray "I" 1 #[(<- JR.alen l_args)]), (<- JR.newArray "J" 1 #[(<- JR.alen l_args)]), (<- JR.newArray "F" 1 #[(<- JR.alen l_args)])])
    pure JV.null


def m_processBehavior_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_params : JV := (JR.arg jargs 1)
    let mut l_types : JV := (JR.arg jargs 2)
    let mut l_index : JV := (JR.asI (JR.arg jargs 3))
    let mut l_picks : JV := (JR.arg jargs 4)
    let mut l_factories : JV := (JR.arg jargs 5)
    let mut l_frame : JV := (<- JR.new "GDExtensionExpression_Frame" #[l_scene, (<- JR.getField this "game"), (<- JR.getField this "registry")])
    let mut l_layers : JV := (<- JR.new "ArrayList" #[])
    JR.setField l_frame "context" l_picks
    let _ := (<- JR.call l_frame "collect_2" #[(<- JR.aget l_params (JV.int 0)), l_layers])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor2 := true
        repeat
            if !jfor2 then
                l_i := (JR.inc l_i)
                pure ()
            jfor2 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_layers "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call l_layers "get_1" #[l_i])
            if JR.truth (<- JR.cand (<- JR.ge l_index (JV.int 0)) (do pure (<- JR.ne l_i l_index))) then
                continue
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.gt (<- JR.alen l_picks) (JV.int 0)) (do pure (JR.not (<- JR.callStatic "GDExtensionExpression" "contains_2" #[l_picks, l_layer])))) (do pure (<- JR.callStatic "GDExtensionExpression" "hasSelection_2" #[l_picks, l_layers]))) then
                continue
            let mut l_args : JV := (<- JR.newArray "L" 1 #[(<- JR.alen (<- JR.getField this "names"))])
            JR.aset l_args (JV.int 1) l_layer
            if true then
                let mut l_p : JV := (JR.asI (JV.int 1))
                repeat
                    if !(JR.truth (<- JR.cand (<- JR.lt l_p (<- JR.alen l_types)) (do pure (<- JR.lt l_p (<- JR.alen l_params))))) then break
                    if JR.truth (<- JR.cand ((<- JR.cor (<- JR.call (JV.str "objectListOrEmptyIfJustDeclared") "equals_1" #[(<- JR.aget l_types l_p)]) (do pure (<- JR.call (JV.str "objectList") "equals_1" #[(<- JR.aget l_types l_p)])))) (do pure (<- JR.gt (<- JR.alen l_factories) (JV.int 0)))) then
                        JR.aset l_args (<- JR.add l_p (JV.int 1)) (<- JR.aget l_factories (JV.int 0))
                        pure ()
                    else
                        if JR.truth (<- JR.call (JV.str "expression") "equals_1" #[(<- JR.aget l_types l_p)]) then
                            JR.aset l_args (<- JR.add l_p (JV.int 1)) (<- JR.callStatic "Double" "valueOf_1" #[(<- JR.call l_frame "number_1" #[(<- JR.aget l_params l_p)])])
                            pure ()
                        else
                            JR.aset l_args (<- JR.add l_p (JV.int 1)) (<- JR.call l_frame "text_1" #[(<- JR.aget l_params l_p)])
                            pure ()
                    l_p := (JR.inc l_p)
                    pure ()
                pure ()
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.alen l_args) (<- JR.add (<- JR.alen l_types) (JV.int 2))) (do pure (<- JR.call (JV.str "Value") "equals_1" #[(<- JR.aget (<- JR.getField this "names") (<- JR.sub (<- JR.alen (<- JR.getField this "names")) (JV.int 1)))]))) (do pure (<- JR.gt (<- JR.alen l_params) (<- JR.alen l_types)))) then
                let mut l_valueIndex : JV := (JR.asI (<- JR.cond (<- JR.call (JV.str "=") "equals_1" #[(<- JR.aget l_params (<- JR.sub (<- JR.alen l_types) (JV.int 1)))]) (do pure (<- JR.alen l_types)) (do pure (<- JR.add (<- JR.alen l_types) (JV.int 1)))))
                if JR.truth (<- JR.lt l_valueIndex (<- JR.alen l_params)) then
                    JR.aset l_args (<- JR.sub (<- JR.alen l_args) (JV.int 1)) (<- JR.call l_frame "number_1" #[(<- JR.aget l_params l_valueIndex)])
                    pure ()
                pure ()
            let _ := (<- JR.call this "processExtensionParams_4" #[l_args, (<- JR.newArray "I" 1 #[(<- JR.alen l_args)]), (<- JR.newArray "J" 1 #[(<- JR.alen l_args)]), (<- JR.newArray "F" 1 #[(<- JR.alen l_args)])])
            pure ()
        pure ()
    return (JV.bool true)


def m_contains_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_picks : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    for jeach2 in (<- JR.elements l_picks) do
        let mut l_picked : JV := jeach2
        if JR.truth (<- JR.eq l_picked l_layer) then
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_hasSelection_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_picks : JV := (JR.arg jargs 0)
    let mut l_layers : JV := (JR.arg jargs 1)
    for jeach3 in (<- JR.elements l_picks) do
        let mut l_picked : JV := jeach3
        if JR.truth (<- JR.call l_layers "contains_1" #[l_picked]) then
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_initializeBehavior_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_behavior : JV := (JR.arg jargs 1)
    let mut l_defaults : JV := (JR.arg jargs 2)
    let mut l_variables : JV := (<- JR.getField (<- JR.getField (<- JR.callStatic "GDSceneGlobals" "current_0" #[]) "instructions") "variables")
    let mut l_initialized : JV := (<- JR.concat (<- JR.concat (JV.str "__behavior.") l_behavior) (JV.str ".__initialized"))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor4 := true
        repeat
            if !jfor4 then
                l_i := (JR.inc l_i)
                pure ()
            jfor4 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_layers "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call l_layers "get_1" #[l_i])
            if JR.truth (<- JR.call l_variables "has_2" #[(<- JR.getField l_layer "gdObject"), l_initialized]) then
                continue
            let mut l_parameters : JV := (<- JR.arrayOf "L" #[l_defaults, l_layer, l_behavior])
            let _ := (<- JR.call this "processExtensionParams_4" #[l_parameters, (<- JR.newArray "I" 1 #[(JV.int 3)]), (<- JR.newArray "J" 1 #[(JV.int 3)]), (<- JR.newArray "F" 1 #[(JV.int 3)])])
            let _ := (<- JR.call l_variables "set_3" #[(<- JR.getField l_layer "gdObject"), l_initialized, (JV.bool true)])
            pure ()
        pure ()
    pure JV.null


def m_stepBehavior_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_behavior : JV := (JR.arg jargs 1)
    let mut l_defaults : JV := (JR.arg jargs 2)
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor5 := true
        repeat
            if !jfor5 then
                l_i := (JR.inc l_i)
                pure ()
            jfor5 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_layers "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call l_layers "get_1" #[l_i])
            if JR.truth (JR.not (<- JR.call (<- JR.getField (<- JR.callStatic "GDSceneGlobals" "current_0" #[]) "instructions") "enabled_2" #[l_layer, l_behavior])) then
                continue
            let mut l_parameters : JV := (<- JR.arrayOf "L" #[l_defaults, l_layer, l_behavior])
            let _ := (<- JR.call this "processExtensionParams_4" #[l_parameters, (<- JR.newArray "I" 1 #[(JV.int 3)]), (<- JR.newArray "J" 1 #[(JV.int 3)]), (<- JR.newArray "F" 1 #[(JV.int 3)])])
            pure ()
        pure ()
    pure JV.null


def m_operatorGetter_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.str "")


def m_numericParameter_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_position : JV := (JR.asI (JR.arg jargs 0))
    return (JV.bool false)


def m_evaluate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    throw (<- JR.new "UnsupportedOperationException" #[(JV.str "Missing expression body")])


def m_getReturnValue_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "result")


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    let mut l_game : JV := (JR.arg jargs 1)
    let mut l_registry : JV := (JR.arg jargs 2)
    let mut l_names : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "GDNode" this #[l_id]
    let _ <- jfields this
    JR.setField this "game" l_game
    JR.setField this "names" l_names
    JR.setField this "registry" l_registry
    pure this

initialize JR.registerClass {
    name := "GDExtensionExpression",
    javaName := "org.allbinary.game.canvas.GDExtensionExpression",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("game", JV.null), ("registry", JV.null), ("names", JV.null), ("result", JV.null)],
    statics := #[],
    methods := #[
        ("processExtensionParams_4", #["AnyArr", "intArr", "longArr", "floatArr"], false, m_processExtensionParams_4), 
        ("applyTo_3", #["GDInstruction", "GDGameLayer", "StringArrArr"], false, m_applyTo_3), 
        ("processBehavior_6", #["GDSceneGlobals", "StringArr", "StringArr", "int", "GDGameLayerArr", "GDExtensionObjectListArr"], false, m_processBehavior_6), 
        ("contains_2", #["GDGameLayerArr", "GDGameLayer"], true, m_contains_2), 
        ("hasSelection_2", #["GDGameLayerArr", "ArrayList"], true, m_hasSelection_2), 
        ("initializeBehavior_3", #["BasicArrayList", "String", "StringArrArr"], false, m_initializeBehavior_3), 
        ("stepBehavior_3", #["BasicArrayList", "String", "StringArrArr"], false, m_stepBehavior_3), 
        ("operatorGetter_0", #[], false, m_operatorGetter_0), 
        ("numericParameter_1", #["int"], false, m_numericParameter_1), 
        ("evaluate_1", #["Frame"], false, m_evaluate_1), 
        ("getReturnValue_0", #[], false, m_getReturnValue_0), 
        ("jinit_4", #["int", "GDGlobals", "Any", "StringArr"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDExtensionExpression


namespace jclass_GDExtensionExpression_Frame

def jfields (this : JV) : JM JV := do
    JR.setField this "groups" (<- JR.new "HashMap" #[])
    JR.setField this "factories" (<- JR.new "HashMap" #[])
    JR.setField this "returned" (JV.int 0)
    JR.setField this "extension" (JV.str "")
    JR.setField this "behaviorType" (JV.str "")
    JR.setField this "opacity" (JR.asI (JV.int 255))
    JR.setField this "outlineOpacity" (JR.asI (JV.int 255))
    JR.setField this "fillColor" (JV.str "255;255;255")
    JR.setField this "outlineColor" (JV.str "0;0;0")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_canContinue_0 (this : JV) (jargs : Array JV) : JM JV := do
    let jtemp3 : JV := (JR.inc (<- JR.getField this "iterationCount"))
    JR.setField this "iterationCount" jtemp3
    if JR.truth (<- JR.gt jtemp3 (JV.int 1000000)) then
        throw (<- JR.new "IllegalStateException" #[(JV.str "Extension loop did not finish")])
    return (JV.bool true)


def m_repetitions_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_expression : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.call this "number_1" #[l_expression]))]))


def m_indexedPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let mut l_start : JV := (JR.asI (<- JR.call l_path "indexOf_1" #[(JV.char 91)]))
    if JR.truth (<- JR.lt l_start (JV.int 0)) then
        return l_path
    let mut l_result : JV := (<- JR.new "StringBuilder" #[(<- JR.call l_path "substring_2" #[(JV.int 0), l_start])])
    repeat
        if !(JR.truth (<- JR.ge l_start (JV.int 0))) then break
        let mut l_end : JV := (JR.asI (<- JR.call l_path "indexOf_2" #[(JV.char 93), (<- JR.add l_start (JV.int 1))]))
        if JR.truth (<- JR.lt l_end (JV.int 0)) then
            throw (<- JR.new "IllegalArgumentException" #[l_path])
        let mut l_key : JV := (<- JR.call l_path "substring_2" #[(<- JR.add l_start (JV.int 1)), l_end])
        if JR.truth (<- JR.call l_key "contains_1" #[(JV.str "GetArgumentAsString(")]) then
            let _ := (<- JR.call (<- JR.call l_result "append_1" #[(JV.char 46)]) "append_1" #[(<- JR.call this "text_1" #[l_key])])
            pure ()
        else
            if JR.truth (<- JR.instanceOf (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[l_key]) "String") then
                let _ := (<- JR.call (<- JR.call l_result "append_1" #[(JV.char 46)]) "append_1" #[(<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[l_key])])
                pure ()
            else
                let _ := (<- JR.call (<- JR.call l_result "append_1" #[(JV.char 46)]) "append_1" #[(JR.toI (<- JR.call this "number_1" #[l_key]))])
                pure ()
        l_start := (JR.asI (<- JR.call l_path "indexOf_2" #[(JV.char 91), (<- JR.add l_end (JV.int 1))]))
        let _ := (<- JR.call l_result "append_3" #[l_path, (<- JR.add l_end (JV.int 1)), (<- JR.cond (<- JR.lt l_start (JV.int 0)) (do pure (<- JR.call l_path "length_0" #[])) (do pure l_start))])
        pure ()
    return (<- JR.call l_result "toString_0" #[])


def m_bind_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let mut l_layers : JV := (<- JR.new "ArrayList" #[])
    if JR.truth (<- JR.instanceOf l_value "GDExtensionObjectList") then
        let mut l_factory : JV := l_value
        let _ := (<- JR.call (<- JR.getField this "factories") "put_2" #[l_name, l_factory])
        let _ := (<- JR.call this "bind_2" #[l_name, (<- JR.getField l_factory "instances")])
        return JV.null
    if JR.truth (<- JR.instanceOf l_value "BasicArrayList") then
        let mut l_group : JV := l_value
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.call l_group "size_0" #[]))) then break
                let _ := (<- JR.call l_layers "add_1" #[(<- JR.call l_group "get_1" #[l_i])])
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        pure ()
    else
        if JR.truth (<- JR.instanceOf l_value "Object") then
            for jeach4 in (<- JR.elements l_value) do
                let mut l_layer : JV := jeach4
                if JR.truth (<- JR.ne l_layer JV.null) then
                    let _ := (<- JR.call l_layers "add_1" #[l_layer])
                    pure ()
                pure ()
            pure ()
        else
            if JR.truth (<- JR.instanceOf l_value "GDGameLayer") then
                let _ := (<- JR.call l_layers "add_1" #[l_value])
                pure ()
            else
                let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "put_2" #[l_name, l_value])
                return JV.null
    let _ := (<- JR.call (<- JR.getField this "groups") "put_2" #[l_name, l_layers])
    if JR.truth (JR.not (<- JR.call l_layers "isEmpty_0" #[])) then
        let _ := (<- JR.call this "select_2" #[l_name, (<- JR.call l_layers "get_1" #[(JV.int 0)])])
        pure ()
    pure JV.null


def m_layers_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "groups") "containsKey_1" #[l_name])) then
        throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "No object argument ") l_name)])
    return (<- JR.call (<- JR.getField this "groups") "get_1" #[l_name])


def m_snapshot_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    return (<- JR.new "ArrayList" #[(<- JR.call this "layers_1" #[l_name])])


def m_select_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "put_2" #[l_name, l_layer])
    pure JV.null


def m_collect_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_list : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getField this "groups") "containsKey_1" #[l_name]) then
        let _ := (<- JR.call l_list "clear_0" #[])
        if JR.truth (<- JR.instanceOf (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[l_name]) "GDGameLayer") then
            let _ := (<- JR.call l_list "add_1" #[(<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[l_name])])
            pure ()
        pure ()
    else
        let _ := (<- JR.callSuper "GDInstructionOperands" this "collect_2" #[l_name, l_list])
        pure ()
    pure JV.null


def m_countInstances_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_picked : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getField this "groups") "containsKey_1" #[l_name]) then
        return (JR.asI (<- JR.call (<- JR.call (<- JR.getField this "groups") "get_1" #[l_name]) "size_0" #[]))
    return (JR.asI (<- JR.callSuper "GDInstructionOperands" this "countInstances_2" #[l_name, l_picked]))


def m_childKeys_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.arg jargs 0)
    let mut l_keys : JV := (<- JR.new "ArrayList" #[])
    let mut l_container : JV := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "get_2" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "scene"), l_source])
    if JR.truth (<- JR.instanceOf l_container "Map") then
        for jeach5 in (<- JR.elements (<- JR.call (l_container) "keySet_0" #[])) do
            let mut l_key : JV := jeach5
            let _ := (<- JR.call l_keys "add_1" #[(<- JR.callStatic "String" "valueOf_1" #[l_key])])
            pure ()
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.call l_container "getClass_0" #[]) "isArray_0" #[]) then
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i (<- JR.callStatic "Array" "getLength_1" #[l_container]))) then break
                    let _ := (<- JR.call l_keys "add_1" #[(<- JR.callStatic "Integer" "toString_1" #[l_i])])
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            pure ()
    return l_keys


def m_bindChild_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let mut l_keyName : JV := (JR.arg jargs 2)
    let mut l_valueName : JV := (JR.arg jargs 3)
    let mut l_container : JV := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "get_2" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "scene"), l_source])
    let mut l_child : JV := (<- JR.cond (<- JR.instanceOf l_container "Map") (do pure (<- JR.call (l_container) "get_1" #[l_key])) (do pure (<- JR.callStatic "Array" "get_2" #[l_container, (<- JR.callStatic "Integer" "parseInt_1" #[l_key])])))
    if JR.truth (JR.not (<- JR.call l_keyName "isEmpty_0" #[])) then
        let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "put_2" #[l_keyName, l_key])
        pure ()
    if JR.truth (JR.not (<- JR.call l_valueName "isEmpty_0" #[])) then
        let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "put_2" #[l_valueName, l_child])
        pure ()
    pure JV.null


def m_animateClones_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (<- JR.call this "target_1" #[(JV.str "Object")])
    if JR.truth (<- JR.call l_source "isDestroyed_0" #[]) then
        return JV.null
    let mut l_shadows : JV := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "shadows") "get_1" #[l_source])
    if JR.truth (<- JR.eq l_shadows JV.null) then
        l_shadows := (<- JR.new "GDShadowClones" #[l_source])
        let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "shadows") "put_2" #[l_source, l_shadows])
        pure ()
    let _ := (<- JR.call l_shadows "animate_14" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "state"), (<- JR.call (<- JR.getField this "factories") "get_1" #[(JV.str "Clone")]), (JR.toI (<- JR.call this "number_1" #[(JV.str "ClonesCount")])), (JR.toI (<- JR.call this "number_1" #[(JV.str "FramesGap")])), (<- JR.call this "number_1" #[(JV.str "OpacityStart")]), (<- JR.call this "number_1" #[(JV.str "OpacityEnd")]), (<- JR.call this "number_1" #[(JV.str "ScaleEnd")]), (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call this "behaviorField_1" #[(JV.str "MatchScaleX")])]), (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call this "behaviorField_1" #[(JV.str "MatchScaleY")])]), (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call this "behaviorField_1" #[(JV.str "MatchAngle")])]), (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call this "behaviorField_1" #[(JV.str "MatchAnimation")])]), (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call this "behaviorField_1" #[(JV.str "MatchAnimationFrame")])]), (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call this "behaviorField_1" #[(JV.str "MatchHorizontalFlip")])]), (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call this "behaviorField_1" #[(JV.str "MatchVerticalFlip")])])])
    pure JV.null


def m_snapPointyGrid_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asD (<- JR.call this "number_1" #[(JV.str "CellWidth")]))
    let mut l_height : JV := (JR.asD (<- JR.call this "number_1" #[(JV.str "CellHeight")]))
    if JR.truth (<- JR.cor (<- JR.le l_width (JV.double 0.0)) (do pure (<- JR.le l_height (JV.double 0.0)))) then
        return JV.null
    let mut l_offsetX : JV := (JR.asD (<- JR.call this "number_1" #[(JV.str "OffsetX")]))
    let mut l_offsetY : JV := (JR.asD (<- JR.call this "number_1" #[(JV.str "OffsetY")]))
    for jeach6 in (<- JR.elements (<- JR.call this "layers_1" #[(JV.str "Object")])) do
        let mut l_layer : JV := jeach6
        let mut l_z : JV := (JR.asD (<- JR.div (<- JR.mul ((<- JR.sub (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "Y_0" #[])) l_offsetY)) (JV.double 4.0)) ((<- JR.mul (JV.double 3.0) l_height))))
        let mut l_x : JV := (JR.asD (<- JR.sub (<- JR.div ((<- JR.sub (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "X_0" #[])) l_offsetX)) l_width) (<- JR.mul (JV.double 0.5) l_z)))
        let mut l_y : JV := (JR.asD (<- JR.sub (JR.neg l_x) l_z))
        let mut l_column : JV := (JR.asD (<- JR.callStatic "Math" "floor_1" #[(<- JR.add l_x (JV.double 0.5))]))
        let mut l_row : JV := (JR.asD (<- JR.callStatic "Math" "floor_1" #[(<- JR.add l_z (JV.double 0.5))]))
        let mut l_diagonal : JV := (JR.asD (<- JR.callStatic "Math" "floor_1" #[(<- JR.add l_y (JV.double 0.5))]))
        let mut l_dx : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub l_column l_x)]))
        let mut l_dy : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub l_diagonal l_y)]))
        let mut l_dz : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub l_row l_z)]))
        if JR.truth (<- JR.cand (<- JR.gt l_dx l_dy) (do pure (<- JR.gt l_dx l_dz))) then
            l_column := (JR.asD (<- JR.sub (JR.neg l_diagonal) l_row))
            pure ()
        else
            if JR.truth (<- JR.le l_dy l_dz) then
                l_row := (JR.asD (<- JR.sub (JR.neg l_column) l_diagonal))
                pure ()
        let mut l_px : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.mul ((<- JR.add l_column (<- JR.mul l_row (JV.double 0.5)))) l_width) l_offsetX)])))
        let mut l_py : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (<- JR.mul (<- JR.mul l_row (JV.double 0.75)) l_height) l_offsetY)])))
        let _ := (<- JR.call l_layer "setPosition_3" #[l_px, l_py, (<- JR.call l_layer "getZP_0" #[])])
        let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
        pure ()
    pure JV.null


def m_setNoiseFrequency_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (<- JR.concat (<- JR.concat (<- JR.getField this "extension") (JV.str "/")) (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(JV.str "Name")]))
    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "noiseFrequencies") "put_2" #[l_name, (<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.callStatic "String" "valueOf_1" #[(<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(JV.str "Frequency")])])])])
    pure JV.null


def m_readNoiseFrequency_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (<- JR.concat (<- JR.concat (<- JR.getField this "extension") (JV.str "/")) (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(JV.str "Name")]))
    JR.setField this "result" (<- (do let jmap := (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "noiseFrequencies"); let ja : Array JV := #[l_name, (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))
    pure JV.null


def m_assign_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let mut l_op : JV := (JR.arg jargs 1)
    let mut l_source : JV := (JR.arg jargs 2)
    let _ := (<- JR.call this "assign_4" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "scene"), (<- JR.call this "indexedPath_1" #[l_path]), l_op, l_source])
    pure JV.null


def m_assign_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    let mut l_op : JV := (JR.arg jargs 2)
    let mut l_source : JV := (JR.arg jargs 3)
    let mut l_right : JV := (JR.asD (<- JR.call this "number_1" #[l_source]))
    if JR.truth (<- JR.call (JV.str "=") "equals_1" #[l_op]) then
        let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[l_owner, l_path, l_right])
        return JV.null
    let mut l_left : JV := (JR.asD (<- JR.cond (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "has_2" #[l_owner, l_path]) (do pure (<- JR.call ((<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "get_2" #[l_owner, l_path])) "doubleValue_0" #[])) (do pure (JV.int 0))))
    let jsw0 : JV := l_op
    let mut jfall0 := false
    repeat
        if jfall0 || JR.caseOf jsw0 #[(JV.str "+")] then
            jfall0 := true
            let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[l_owner, l_path, (<- JR.add l_left l_right)])
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "-")] then
            jfall0 := true
            let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[l_owner, l_path, (<- JR.sub l_left l_right)])
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "*")] then
            jfall0 := true
            let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[l_owner, l_path, (<- JR.mul l_left l_right)])
            break
        if jfall0 || JR.caseOf jsw0 #[(JV.str "/")] then
            jfall0 := true
            let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[l_owner, l_path, (<- JR.div l_left l_right)])
            break
        if jfall0 || !(JR.caseOf jsw0 #[(JV.str "+"), (JV.str "-"), (JV.str "*"), (JV.str "/")]) then
            jfall0 := true
            throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Assignment ") l_op)])
        break
    pure JV.null


def m_firstStep_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (<- JR.call this "target_1" #[(JV.str "Object")])
    let mut l_key : JV := (<- JR.call this "propertyPath_2" #[(<- JR.callStatic "String" "valueOf_1" #[(<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(JV.str "Behavior")])]), (<- JR.concat (JV.str "firstStep") l_event)])
    if JR.truth (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "has_2" #[(<- JR.getField l_layer "gdObject"), l_key]) then
        return (JV.bool false)
    let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[(<- JR.getField l_layer "gdObject"), l_key, (JV.bool true)])
    return (JV.bool true)


def m_timerSeconds_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_params : JV := (JR.arg jargs 0)
    return (JR.asD (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "objectSeconds_2" #[(<- JR.call this "target_1" #[(<- JR.aget l_params (JV.int 0))]), (<- JR.call this "text_1" #[(<- JR.aget l_params (JV.int 1))])]))


def m_dispatch_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_parameters : JV := (JR.arg jargs 1)
    let mut l_function : JV := (<- JR.call (<- JR.getField (<- JR.outer this 1) "game") "extensionNode_2" #[(<- JR.concat (<- JR.call l_type "replace_2" #[(JV.str "::"), (JV.str "__")]) (JV.str "GDNode")), (<- JR.getField this "registry")])
    let mut l_callerSlot : JV := (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.instanceOf l_function "GDExtensionExpression") (do pure (<- JR.eq (<- JR.call l_type "indexOf_1" #[(JV.str "::")]) (<- JR.call l_type "lastIndexOf_1" #[(JV.str "::")])))) (do pure (<- JR.gt (<- JR.alen l_parameters) (<- JR.alen (<- JR.getField (l_function) "names"))))) (do pure (<- JR.instanceOf (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(<- JR.aget l_parameters (JV.int 0))]) "GDGameLayer")))
    let mut l_start : JV := (JR.asI (<- JR.cond (<- JR.cand (<- JR.gt (<- JR.alen l_parameters) (JV.int 0)) (do pure ((<- JR.cor (<- JR.call (<- JR.aget l_parameters (JV.int 0)) "isEmpty_0" #[]) (do pure l_callerSlot))))) (do pure (JV.int 1)) (do pure (JV.int 0))))
    let mut l_args : JV := (<- JR.newArray "L" 1 #[(<- JR.add (<- JR.alen l_parameters) (JV.int 1))])
    if true then
        let mut l_i : JV := (JR.asI l_start)
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_parameters))) then break
            let mut l_token : JV := (<- JR.aget l_parameters l_i)
            let mut l_dot : JV := (JR.asI (<- JR.call l_token "indexOf_1" #[(JV.char 46)]))
            if JR.truth (<- JR.call (<- JR.getField this "factories") "containsKey_1" #[l_token]) then
                JR.aset l_args (<- JR.add (<- JR.sub l_i l_start) (JV.int 1)) (<- JR.call (<- JR.getField this "factories") "get_1" #[l_token])
                pure ()
            else
                if JR.truth (<- JR.cand (<- JR.gt l_dot (JV.int 0)) (do pure (<- JR.instanceOf (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(<- JR.call l_token "substring_2" #[(JV.int 0), l_dot])]) "Map"))) then
                    JR.aset l_args (<- JR.add (<- JR.sub l_i l_start) (JV.int 1)) (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "get_2" #[(<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(<- JR.call l_token "substring_2" #[(JV.int 0), l_dot])]), (<- JR.call l_token "substring_1" #[(<- JR.add l_dot (JV.int 1))])])
                    pure ()
                else
                    if JR.truth (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "containsKey_1" #[l_token]) then
                        JR.aset l_args (<- JR.add (<- JR.sub l_i l_start) (JV.int 1)) (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[l_token])
                        pure ()
                    else
                        if JR.truth (<- JR.cand (<- JR.cand (<- JR.instanceOf l_function "GDExtensionExpression") (do pure (<- JR.call (l_function) "numericParameter_1" #[(<- JR.add (<- JR.sub l_i l_start) (JV.int 1))]))) (do pure (JR.not (<- JR.call l_token "isEmpty_0" #[])))) then
                            JR.aset l_args (<- JR.add (<- JR.sub l_i l_start) (JV.int 1)) (<- JR.call this "number_1" #[l_token])
                            pure ()
                        else
                            if JR.truth (<- JR.call l_token "contains_1" #[(JV.str "::")]) then
                                JR.aset l_args (<- JR.add (<- JR.sub l_i l_start) (JV.int 1)) (<- JR.call this "property_1" #[(<- JR.call l_token "replace_2" #[(JV.str "::this.gdUtil."), (JV.str "::")])])
                                pure ()
                            else
                                JR.aset l_args (<- JR.add (<- JR.sub l_i l_start) (JV.int 1)) (<- JR.call this "text_1" #[l_token])
                                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    if JR.truth (<- JR.instanceOf l_function "GDExtensionExpression") then
        let mut l_action : JV := l_function
        let mut l_getterName : JV := (<- JR.call l_action "operatorGetter_0" #[])
        if JR.truth (<- JR.cand (<- JR.cand (JR.not (<- JR.call l_getterName "isEmpty_0" #[])) (do pure (<- JR.gt (<- JR.alen l_args) (JV.int 2)))) (do pure (<- JR.ge (<- JR.alen l_parameters) (<- JR.add l_start (JV.int 2))))) then
            let mut l_operator : JV := (<- JR.aget l_parameters l_start)
            let mut l_operand : JV := (JR.asD (<- JR.call this "number_1" #[(<- JR.aget l_parameters (<- JR.add l_start (JV.int 1)))]))
            let mut l_target : JV := (JR.asI (<- JR.sub (<- JR.alen (<- JR.getField l_action "names")) (JV.int 1)))
            let _ := (<- JR.callStatic "System" "arraycopy_5" #[l_args, (JV.int 3), l_args, (JV.int 1), (<- JR.sub l_target (JV.int 1))])
            let mut l_value : JV := (JR.asD l_operand)
            if JR.truth (JR.not (<- JR.call (JV.str "=") "equals_1" #[l_operator])) then
                let mut l_getter : JV := (<- JR.call (<- JR.getField (<- JR.outer this 1) "game") "extensionNode_2" #[l_getterName, (<- JR.getField this "registry")])
                let _ := (<- JR.call l_getter "processExtensionParams_4" #[l_args, (<- JR.newArray "I" 1 #[(<- JR.alen l_args)]), (<- JR.newArray "J" 1 #[(<- JR.alen l_args)]), (<- JR.newArray "F" 1 #[(<- JR.alen l_args)])])
                let mut l_previous : JV := (JR.asD (<- JR.call ((<- JR.call l_getter "getReturnValue_0" #[])) "doubleValue_0" #[]))
                let jsw1 : JV := l_operator
                let mut jfall1 := false
                repeat
                    if jfall1 || JR.caseOf jsw1 #[(JV.str "+")] then
                        jfall1 := true
                        l_value := (JR.asD (<- JR.add l_previous l_operand))
                        break
                    if jfall1 || JR.caseOf jsw1 #[(JV.str "-")] then
                        jfall1 := true
                        l_value := (JR.asD (<- JR.sub l_previous l_operand))
                        break
                    if jfall1 || JR.caseOf jsw1 #[(JV.str "*")] then
                        jfall1 := true
                        l_value := (JR.asD (<- JR.mul l_previous l_operand))
                        break
                    if jfall1 || JR.caseOf jsw1 #[(JV.str "/")] then
                        jfall1 := true
                        l_value := (JR.asD (<- JR.div l_previous l_operand))
                        break
                    if jfall1 || !(JR.caseOf jsw1 #[(JV.str "+"), (JV.str "-"), (JV.str "*"), (JV.str "/")]) then
                        jfall1 := true
                        throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Unsupported operator ") l_operator)])
                    break
                pure ()
            JR.aset l_args l_target l_value
            pure ()
        pure ()
    let _ := (<- JR.call l_function "processExtensionParams_4" #[l_args, (<- JR.newArray "I" 1 #[(<- JR.alen l_args)]), (<- JR.newArray "J" 1 #[(<- JR.alen l_args)]), (<- JR.newArray "F" 1 #[(<- JR.alen l_args)])])
    return (<- JR.call l_function "getReturnValue_0" #[])


def m_condition_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_inverted : JV := (JR.arg jargs 1)
    let mut l_parameters : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.getField this "receiverDeleted") then
        return (JV.bool false)
    if JR.truth (<- JR.call l_type "startsWith_1" #[(JV.str "PlayingCard::PlayingCard::Check")]) then
        return (<- JR.ne l_inverted (<- JR.callInherited this "GDExtensionExpression_Frame" "checkCard_4" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), l_type, (<- JR.callStatic "String" "valueOf_1" #[(<- (do let jmap := (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments"); let ja : Array JV := #[(<- JR.aget l_parameters (JV.int 1)), (<- JR.aget l_parameters (JV.int 1))]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))]), (<- JR.aget l_parameters (JV.int 2))]))
    if JR.truth (<- JR.call (JV.str "GlobalVolume") "equals_1" #[l_type]) then
        return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (<- JR.getField (<- JR.outer this 1) "game") "masterVolume_0" #[]), (<- JR.aget l_parameters (JV.int 1)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])]))
    if JR.truth (<- JR.cor (<- JR.call (JV.str "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked") "equals_1" #[l_type]) (do pure (<- JR.call (JV.str "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked") "equals_1" #[l_type]))) then
        return (<- JR.ne l_inverted (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "justSwitched_2" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.call l_type "endsWith_1" #[(JV.str "BeenChecked")])]))
    if JR.truth (<- JR.call (JV.str "SpriteToggleSwitch::SpriteToggleSwitch::IsHovered") "equals_1" #[l_type]) then
        let mut l_button : JV := (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))])
        return (<- JR.ne l_inverted ((<- JR.cand (<- JR.call l_button "isVisible_0" #[]) (do pure (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "hovered_3" #[l_button, (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "util") "MouseY_0" #[])])))))
    if JR.truth (<- JR.call (JV.str "ObjectTimer") "equals_1" #[l_type]) then
        return (<- JR.ne l_inverted ((<- JR.gt (<- JR.call this "timerSeconds_1" #[l_parameters]) (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))]))))
    if JR.truth (<- JR.call (JV.str "CompareObjectTimer") "equals_1" #[l_type]) then
        return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call this "timerSeconds_1" #[l_parameters]), (<- JR.aget l_parameters (JV.int 2)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 3))])]))
    if true then
        let jsw2 : JV := l_type
        let mut jfall2 := false
        let mut l_layer : JV := JV.null
        let mut l_path : JV := JV.null
        let mut l_current : JV := JV.null
        let mut l_numericText : JV := JV.null
        let mut l_number : JV := JV.null
        let mut l_argument : JV := JV.null
        let mut l_dx : JV := JV.null
        let mut l_dy : JV := JV.null
        let mut l_flag : JV := JV.null
        let mut l_position : JV := JV.null
        repeat
            if jfall2 || JR.caseOf jsw2 #[(JV.str "VarGlobal")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.callInherited this "GDExtensionExpression_Frame" "numericVariable_2" #[(<- JR.getField (<- JR.outer this 1) "game"), (<- JR.call this "indexedPath_1" #[(<- JR.aget l_parameters (JV.int 0))])]), (<- JR.aget l_parameters (JV.int 1)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "NumberVariable")] then
                jfall2 := true
                pure ()
            if jfall2 || JR.caseOf jsw2 #[(JV.str "BuiltinCommonInstructions::CompareNumbers")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.aget l_parameters (JV.int 1)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "BehaviorActivated")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "enabled_2" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.callStatic "String" "valueOf_1" #[(<- (do let jmap := (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments"); let ja : Array JV := #[(<- JR.aget l_parameters (JV.int 1)), (<- JR.aget l_parameters (JV.int 1))]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "Speed")] then
                jfall2 := true
                pure ()
            if jfall2 || JR.caseOf jsw2 #[(JV.str "Vitesse")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "eventForces") "speed_1" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))])]), (<- JR.aget l_parameters (JV.int 1)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "MouseButtonPressed")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "pointerDown_0" #[]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "IsCursorOnObject")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "hovered_3" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "util") "MouseX_0" #[]), (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "util") "MouseY_0" #[])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "CompareObjectText")] then
                jfall2 := true
                pure ()
            if jfall2 || JR.caseOf jsw2 #[(JV.str "TextObject::String")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (<- JR.call (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "Text_0" #[]) "compareTo_1" #[(<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 2))])]), (<- JR.aget l_parameters (JV.int 1)), (JV.int 0)]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "VarObjet")] then
                jfall2 := true
                l_layer := (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))])
                l_path := (<- JR.call this "indexedPath_1" #[(<- JR.aget l_parameters (JV.int 1))])
                l_current := (<- JR.cond (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "has_2" #[(<- JR.getField l_layer "gdObject"), l_path]) (do pure (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "get_2" #[(<- JR.getField l_layer "gdObject"), l_path])) (do pure (JV.int 0)))
                l_numericText := (<- JR.call (<- JR.callStatic "String" "valueOf_1" #[l_current]) "trim_0" #[])
                l_number := (JR.asD (<- JR.cond (<- JR.call l_numericText "isEmpty_0" #[]) (do pure (JV.int 0)) (do pure (<- JR.callStatic "Double" "parseDouble_1" #[l_numericText]))))
                return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[l_number, (<- JR.aget l_parameters (JV.int 2)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 3))])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "VariableChildExists2")] then
                jfall2 := true
                if JR.truth (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "containsKey_1" #[(<- JR.aget l_parameters (JV.int 0))]) then
                    return (<- JR.ne l_inverted (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "has_2" #[(<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 1))])]))
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "BooleanVariable")] then
                jfall2 := true
                if JR.truth (<- JR.call (<- JR.aget l_parameters (JV.int 0)) "contains_1" #[(JV.str "[")]) then
                    return (<- JR.ne l_inverted ((<- JR.eq (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "get_2" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "scene"), (<- JR.call this "indexedPath_1" #[(<- JR.aget l_parameters (JV.int 0))])])]) (<- JR.call this "truth_1" #[(<- JR.aget l_parameters (JV.int 1))]))))
                if JR.truth (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "containsKey_1" #[(<- JR.aget l_parameters (JV.int 0))]) then
                    return (<- JR.ne l_inverted ((<- JR.eq (<- JR.call this "truth_1" #[(<- JR.callStatic "String" "valueOf_1" #[(<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(<- JR.aget l_parameters (JV.int 0))])])]) (<- JR.call this "truth_1" #[(<- JR.aget l_parameters (JV.int 1))]))))
                if JR.truth (<- JR.call this "hasBehaviorField_1" #[(<- JR.aget l_parameters (JV.int 0))]) then
                    return (<- JR.ne l_inverted ((<- JR.eq (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call this "behaviorField_1" #[(<- JR.aget l_parameters (JV.int 0))])]) (<- JR.call this "truth_1" #[(<- JR.aget l_parameters (JV.int 1))]))))
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "StringVariable")] then
                jfall2 := true
                if JR.truth (<- JR.cor (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "containsKey_1" #[(<- JR.aget l_parameters (JV.int 0))]) (do pure (<- JR.call this "hasBehaviorField_1" #[(<- JR.aget l_parameters (JV.int 0))]))) then
                    let mut l_source : JV := (<- JR.cond (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "containsKey_1" #[(<- JR.aget l_parameters (JV.int 0))]) (do pure (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(<- JR.aget l_parameters (JV.int 0))])) (do pure (<- JR.call this "behaviorField_1" #[(<- JR.aget l_parameters (JV.int 0))])))
                    return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (<- JR.callStatic "String" "valueOf_1" #[l_source]) "compareTo_1" #[(<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 2))])]), (<- JR.aget l_parameters (JV.int 1)), (JV.int 0)]))
                break
            if jfall2 || JR.caseOf jsw2 #[(JV.str "CompareArgumentAsString")] then
                jfall2 := true
                l_argument := (<- JR.callStatic "String" "valueOf_1" #[(<- (do let jmap := (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments"); let ja : Array JV := #[(<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 0))]), (JV.str "")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))])
                return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call l_argument "compareTo_1" #[(<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 2))])]), (<- JR.aget l_parameters (JV.int 1)), (JV.int 0)]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "TiledSpriteObject::Opacity")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.getField (<- JR.getField (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "gdObject") "opacity"), (<- JR.aget l_parameters (JV.int 1)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "SceneVariableAsBoolean")] then
                jfall2 := true
                return (<- JR.ne l_inverted ((<- JR.eq (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "get_2" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "scene"), (<- JR.aget l_parameters (JV.int 0))])]) (<- JR.call this "truth_1" #[(<- JR.aget l_parameters (JV.int 1))]))))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "DepartScene")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "sceneStarted"))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "KeyFromTextPressed")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "held_1" #[(<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 1))])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "KeyFromTextReleased")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "justReleased_1" #[(<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 1))])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "CollisionNP")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.call this "collides_2" #[(<- JR.aget l_parameters (JV.int 0)), (<- JR.aget l_parameters (JV.int 1))]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "FlippableCapability::FlippableBehavior::FlippedY")] then
                jfall2 := true
                pure ()
            if jfall2 || JR.caseOf jsw2 #[(JV.str "FlippedY")] then
                jfall2 := true
                return (<- JR.ne l_inverted ((<- JR.lt (<- JR.getField (<- JR.getField (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "gdObject") "scaleY") (JV.int 0))))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "FlippableCapability::FlippableBehavior::FlippedX")] then
                jfall2 := true
                pure ()
            if jfall2 || JR.caseOf jsw2 #[(JV.str "FlippedX")] then
                jfall2 := true
                return (<- JR.ne l_inverted ((<- JR.lt (<- JR.getField (<- JR.getField (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "gdObject") "scaleX") (JV.int 0))))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "Distance")] then
                jfall2 := true
                l_dx := (JR.asD (<- JR.sub (<- JR.call this "number_1" #[(<- JR.concat (<- JR.aget l_parameters (JV.int 0)) (JV.str ".CenterX()"))]) (<- JR.call this "number_1" #[(<- JR.concat (<- JR.aget l_parameters (JV.int 1)) (JV.str ".CenterX()"))])))
                l_dy := (JR.asD (<- JR.sub (<- JR.call this "number_1" #[(<- JR.concat (<- JR.aget l_parameters (JV.int 0)) (JV.str ".CenterY()"))]) (<- JR.call this "number_1" #[(<- JR.concat (<- JR.aget l_parameters (JV.int 1)) (JV.str ".CenterY()"))])))
                return (<- JR.ne l_inverted ((<- JR.le (<- JR.callStatic "Math" "hypot_2" #[l_dx, l_dy]) (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))]))))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "ObjectVariableAsBoolean")] then
                jfall2 := true
                l_flag := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "get_2" #[(<- JR.getField (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "gdObject"), (<- JR.aget l_parameters (JV.int 1))])
                return (<- JR.ne l_inverted ((<- JR.eq (<- JR.call (JV.bool true) "equals_1" #[l_flag]) (<- JR.call this "truth_1" #[(<- JR.aget l_parameters (JV.int 2))]))))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PosX")] then
                jfall2 := true
                pure ()
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PosY")] then
                jfall2 := true
                l_position := (JR.asD (<- JR.call this "number_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.aget l_parameters (JV.int 0)) (JV.str ".")) (<- JR.call l_type "substring_1" #[(JV.int 3)])) (JV.str "()"))]))
                return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[l_position, (<- JR.aget l_parameters (JV.int 1)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "BoundingBoxCenterX")] then
                jfall2 := true
                pure ()
            if jfall2 || JR.caseOf jsw2 #[(JV.str "BoundingBoxLeft")] then
                jfall2 := true
                pure ()
            if jfall2 || JR.caseOf jsw2 #[(JV.str "BoundingBoxRight")] then
                jfall2 := true
                pure ()
            if jfall2 || JR.caseOf jsw2 #[(JV.str "BoundingBoxCenterY")] then
                jfall2 := true
                pure ()
            if jfall2 || JR.caseOf jsw2 #[(JV.str "BoundingBoxTop")] then
                jfall2 := true
                pure ()
            if jfall2 || JR.caseOf jsw2 #[(JV.str "BoundingBoxBottom")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.callStatic "GDInstructionOperands" "property_2" #[(<- JR.getField (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "gdObject"), l_type]), (<- JR.aget l_parameters (JV.int 1)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PickedInstancesCount")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (<- JR.call this "layers_1" #[(<- JR.aget l_parameters (JV.int 0))]) "size_0" #[]), (<- JR.aget l_parameters (JV.int 1)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.call (<- JR.getField (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "scene") "instructions") "platforms") "moving_1" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PlatformBehavior::CanJump")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "platforms") "canJump_1" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "PlatformBehavior::IsJumping")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "platforms") "jumping_1" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))])]))
            if jfall2 || JR.caseOf jsw2 #[(JV.str "GetArgumentAsBoolean")] then
                jfall2 := true
                return (<- JR.ne l_inverted (<- JR.call this "truth_1" #[(<- JR.callStatic "String" "valueOf_1" #[(<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(<- JR.callStatic "GDInstructionOperands" "unquote_1" #[(<- JR.aget l_parameters (JV.int 0))])])])]))
            if jfall2 || !(JR.caseOf jsw2 #[(JV.str "VarGlobal"), (JV.str "NumberVariable"), (JV.str "BuiltinCommonInstructions::CompareNumbers"), (JV.str "BehaviorActivated"), (JV.str "Speed"), (JV.str "Vitesse"), (JV.str "MouseButtonPressed"), (JV.str "IsCursorOnObject"), (JV.str "CompareObjectText"), (JV.str "TextObject::String"), (JV.str "VarObjet"), (JV.str "VariableChildExists2"), (JV.str "BooleanVariable"), (JV.str "StringVariable"), (JV.str "CompareArgumentAsString"), (JV.str "TiledSpriteObject::Opacity"), (JV.str "SceneVariableAsBoolean"), (JV.str "DepartScene"), (JV.str "KeyFromTextPressed"), (JV.str "KeyFromTextReleased"), (JV.str "CollisionNP"), (JV.str "FlippableCapability::FlippableBehavior::FlippedY"), (JV.str "FlippedY"), (JV.str "FlippableCapability::FlippableBehavior::FlippedX"), (JV.str "FlippedX"), (JV.str "Distance"), (JV.str "ObjectVariableAsBoolean"), (JV.str "PosX"), (JV.str "PosY"), (JV.str "BoundingBoxCenterX"), (JV.str "BoundingBoxLeft"), (JV.str "BoundingBoxRight"), (JV.str "BoundingBoxCenterY"), (JV.str "BoundingBoxTop"), (JV.str "BoundingBoxBottom"), (JV.str "PickedInstancesCount"), (JV.str "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle"), (JV.str "PlatformBehavior::CanJump"), (JV.str "PlatformBehavior::IsJumping"), (JV.str "GetArgumentAsBoolean")]) then
                jfall2 := true
                break
            break
        pure ()
    if JR.truth (<- JR.call l_type "equals_1" #[(JV.str "LayerVisible")]) then
        let mut l_layer : JV := (<- JR.call this "target_1" #[(JV.str "Object")])
        return (<- JR.ne l_inverted ((<- JR.cand (<- JR.call l_layer "isVisible_0" #[]) (do pure (<- JR.call (<- JR.getField (<- JR.getField l_layer "gdObject") "gdLayerName") "equals_1" #[(<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 1))])])))))
    if JR.truth (<- JR.call l_type "equals_1" #[(JV.str "Visible")]) then
        return (<- JR.ne l_inverted (<- JR.call (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "isVisible_0" #[]))
    if JR.truth (<- JR.cor (<- JR.call l_type "equals_1" #[(JV.str "SourisX")]) (do pure (<- JR.call l_type "equals_1" #[(JV.str "SourisY")]))) then
        let mut l_layer : JV := (<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 3))])
        let mut l_coordinate : JV := (JR.asD (JR.toD (<- JR.cond (<- JR.call l_type "equals_1" #[(JV.str "SourisX")]) (do pure (<- JR.add (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "util") "MouseX_0" #[]) (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "cameraLeft_1" #[l_layer]))) (do pure (<- JR.add (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "util") "MouseY_0" #[]) (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "cameraTop_1" #[l_layer]))))))
        return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[l_coordinate, (<- JR.aget l_parameters (JV.int 1)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])]))
    if JR.truth (<- JR.call l_type "equals_1" #[(JV.str "SourisBouton")]) then
        return (<- JR.ne l_inverted (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "touchStarted"))
    if JR.truth (<- JR.call l_type "equals_1" #[(JV.str "Egal")]) then
        return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.aget l_parameters (JV.int 1)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])]))
    let mut l_property : JV := (JR.asI (<- JR.call l_type "lastIndexOf_1" #[(JV.str "::Property")]))
    if JR.truth (<- JR.gt l_property (JV.int 0)) then
        let mut l_name : JV := (<- JR.call this "propertyPath_2" #[(<- JR.callStatic "String" "valueOf_1" #[(<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(<- JR.aget l_parameters (JV.int 1))])]), (<- JR.call l_type "substring_1" #[(<- JR.add l_property (JV.int 10))])])
        let mut l_value : JV := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "get_2" #[(<- JR.getField (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "gdObject"), l_name])
        if JR.truth (<- JR.eq (<- JR.alen l_parameters) (JV.int 2)) then
            return (<- JR.ne l_inverted (<- JR.call (JV.bool true) "equals_1" #[l_value]))
        if JR.truth (<- JR.instanceOf l_value "String") then
            return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (l_value) "compareTo_1" #[(<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 3))])]), (<- JR.aget l_parameters (JV.int 2)), (JV.int 0)]))
        return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (l_value) "doubleValue_0" #[]), (<- JR.aget l_parameters (JV.int 2)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 3))])]))
    if JR.truth (<- JR.call l_type "startsWith_1" #[(<- JR.concat (<- JR.getField this "extension") (JV.str "::"))]) then
        return (<- JR.ne l_inverted (<- JR.call (JV.bool true) "equals_1" #[(<- JR.call this "dispatch_2" #[l_type, l_parameters])]))
    if JR.truth (<- JR.call (JV.str "VarScene") "equals_1" #[l_type]) then
        if JR.truth (<- JR.call (<- JR.aget l_parameters (JV.int 0)) "endsWith_1" #[(JV.str "]")]) then
            return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.aget l_parameters (JV.int 1)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])]))
        let mut l_path : JV := (<- JR.call this "indexedPath_1" #[(<- JR.aget l_parameters (JV.int 0))])
        let mut l_left : JV := (<- JR.cond (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "has_2" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "scene"), l_path]) (do pure (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "get_2" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "scene"), l_path])) (do pure (JV.int 0)))
        return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (l_left) "doubleValue_0" #[]), (<- JR.aget l_parameters (JV.int 1)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])]))
    if JR.truth (<- JR.call (JV.str "Angle") "equals_1" #[l_type]) then
        let mut l_layer : JV := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(<- JR.aget l_parameters (JV.int 0))])
        return (<- JR.ne l_inverted (<- JR.callStatic "GDInstructionOperands" "compare_3" #[(<- JR.call (<- JR.getField l_layer "gdObject") "Angle_0" #[]), (<- JR.aget l_parameters (JV.int 1)), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])]))
    let mut l_instruction : JV := (<- JR.new "GDInstruction" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "scene"), (<- JR.getField (<- JR.outer this 1) "game"), (<- JR.newArray "L" 1 #[(JV.int 0)]), l_type, l_inverted, l_parameters])
    let _ := (<- JR.call (<- JR.getField l_instruction "arguments") "putAll_1" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "arguments")])
    return (<- JR.call l_instruction "execute_0" #[])


def m_truth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return (<- JR.cor (<- JR.cor (<- JR.call (JV.str "true") "equalsIgnoreCase_1" #[l_value]) (do pure (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[l_value]))) (do pure (<- JR.call (JV.str "1") "equals_1" #[l_value])))


def m_overlap_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_a : JV := (JR.arg jargs 0)
    let mut l_b : JV := (JR.arg jargs 1)
    return (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ne l_a l_b) (do pure (<- JR.lt (<- JR.call (<- JR.getField l_a "gdObject") "X_0" #[]) (<- JR.call (<- JR.getField l_b "gdObject") "X2_0" #[])))) (do pure (<- JR.gt (<- JR.call (<- JR.getField l_a "gdObject") "X2_0" #[]) (<- JR.call (<- JR.getField l_b "gdObject") "X_0" #[])))) (do pure (<- JR.lt (<- JR.call (<- JR.getField l_a "gdObject") "Y_0" #[]) (<- JR.call (<- JR.getField l_b "gdObject") "Y2_0" #[])))) (do pure (<- JR.gt (<- JR.call (<- JR.getField l_a "gdObject") "Y2_0" #[]) (<- JR.call (<- JR.getField l_b "gdObject") "Y_0" #[]))))


def m_collides_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_first : JV := (JR.arg jargs 0)
    let mut l_second : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "containsKey_1" #[l_first])) then
        return (JV.bool false)
    let mut l_a : JV := (<- JR.call this "target_1" #[l_first])
    for jeach7 in (<- JR.elements (<- JR.call this "layers_1" #[l_second])) do
        let mut l_b : JV := jeach7
        if JR.truth (<- JR.call this "overlap_2" #[l_a, l_b]) then
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_separate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_a : JV := (JR.arg jargs 0)
    let mut l_b : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call this "overlap_2" #[l_a, l_b])) then
        return JV.null
    let mut l_left : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField l_b "gdObject") "X_0" #[]) (<- JR.call (<- JR.getField l_a "gdObject") "X2_0" #[])))
    let mut l_right : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField l_b "gdObject") "X2_0" #[]) (<- JR.call (<- JR.getField l_a "gdObject") "X_0" #[])))
    let mut l_top : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField l_b "gdObject") "Y_0" #[]) (<- JR.call (<- JR.getField l_a "gdObject") "Y2_0" #[])))
    let mut l_bottom : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField l_b "gdObject") "Y2_0" #[]) (<- JR.call (<- JR.getField l_a "gdObject") "Y_0" #[])))
    let mut l_dx : JV := (JR.asI (<- JR.cond (<- JR.lt (<- JR.callStatic "Math" "abs_1" #[l_left]) (<- JR.callStatic "Math" "abs_1" #[l_right])) (do pure l_left) (do pure l_right)))
    let mut l_dy : JV := (JR.asI (<- JR.cond (<- JR.lt (<- JR.callStatic "Math" "abs_1" #[l_top]) (<- JR.callStatic "Math" "abs_1" #[l_bottom])) (do pure l_top) (do pure l_bottom)))
    let mut l_horizontal : JV := (<- JR.lt (<- JR.callStatic "Math" "abs_1" #[l_dx]) (<- JR.callStatic "Math" "abs_1" #[l_dy]))
    let _ := (<- JR.call l_a "setPosition_3" #[(<- JR.add (<- JR.call (<- JR.getField l_a "gdObject") "X_0" #[]) ((<- JR.cond l_horizontal (do pure l_dx) (do pure (JV.int 0))))), (<- JR.add (<- JR.call (<- JR.getField l_a "gdObject") "Y_0" #[]) ((<- JR.cond l_horizontal (do pure (JV.int 0)) (do pure l_dy)))), (<- JR.call l_a "getZP_0" #[])])
    let _ := (<- JR.call l_a "updateGDObject_1" #[(JV.int 0)])
    pure JV.null


def m_target_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_value : JV := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[l_name])
    if JR.truth (JR.not ((<- JR.instanceOf l_value "GDGameLayer"))) then
        throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Missing object ") l_name)])
    return l_value


def m_propertyPath_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_behavior : JV := (JR.arg jargs 0)
    let mut l_property : JV := (JR.arg jargs 1)
    return (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "__behavior.") l_behavior) (JV.str ".")) l_property)


def m_defaultValue_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_type : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.arg jargs 2)
    let mut l_path : JV := (<- JR.call this "propertyPath_2" #[(<- JR.callStatic "String" "valueOf_1" #[(<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(JV.str "Behavior")])]), l_key])
    let mut l_owner : JV := (<- JR.call this "target_1" #[(JV.str "Object")])
    if JR.truth (JR.not (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "has_2" #[(<- JR.getField l_owner "gdObject"), l_path])) then
        let mut l_initial : JV := JV.null
        if JR.truth (<- JR.call l_type "equals_1" #[(JV.str "Number")]) then
            l_initial := (<- JR.cond (<- JR.call l_value "isEmpty_0" #[]) (do pure (JV.double 0.0)) (do pure (<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.call l_value "replace_2" #[(JV.char 44), (JV.char 46)])])))
            pure ()
        else
            if JR.truth (<- JR.call l_type "equals_1" #[(JV.str "Boolean")]) then
                l_initial := (<- JR.callStatic "Boolean" "valueOf_1" #[l_value])
                pure ()
            else
                l_initial := l_value
                pure ()
        let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[(<- JR.getField l_owner "gdObject"), l_path, l_initial])
        pure ()
    pure JV.null


def m_fieldPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    return (<- JR.call this "propertyPath_2" #[(<- JR.callStatic "String" "valueOf_1" #[(<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(JV.str "Behavior")])]), l_key])


def m_hasBehaviorField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    return (<- JR.cand (<- JR.cand (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "containsKey_1" #[(JV.str "Behavior")]) (do pure (<- JR.instanceOf (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(JV.str "Object")]) "GDGameLayer"))) (do pure (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "has_2" #[(<- JR.getField (<- JR.call this "target_1" #[(JV.str "Object")]) "gdObject"), (<- JR.call this "fieldPath_1" #[l_key])])))


def m_behaviorField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "get_2" #[(<- JR.getField (<- JR.call this "target_1" #[(JV.str "Object")]) "gdObject"), (<- JR.call this "fieldPath_1" #[l_key])])


def m_text_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let mut l_expression : JV := (<- JR.call l_value "trim_0" #[])
    if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "containsKey_1" #[l_expression])) (do pure (<- JR.call this "hasBehaviorField_1" #[l_expression]))) then
        let mut l_field : JV := (<- JR.call this "behaviorField_1" #[l_expression])
        if JR.truth (<- JR.instanceOf l_field "String") then
            return l_field
        pure ()
    let mut l_dot : JV := (JR.asI (<- JR.call l_expression "indexOf_1" #[(JV.char 46)]))
    let mut l_separator : JV := (JR.asI (<- JR.call l_expression "indexOf_1" #[(JV.str "::")]))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt l_dot (JV.int 0)) (do pure (<- JR.gt l_separator l_dot))) (do pure (<- JR.call l_expression "endsWith_1" #[(JV.str "()")]))) (do pure (<- JR.eq (<- JR.call l_expression "indexOf_1" #[(JV.char 40)]) (<- JR.sub (<- JR.call l_expression "length_0" #[]) (JV.int 2))))) (do pure (<- JR.instanceOf (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(<- JR.call l_expression "substring_2" #[(JV.int 0), l_dot])]) "GDGameLayer"))) (do pure (<- JR.lt (<- JR.call l_expression "indexOf_1" #[(JV.char 32)]) (JV.int 0)))) (do pure (<- JR.lt (<- JR.call l_expression "indexOf_1" #[(JV.char 43)]) (JV.int 0)))) then
        return (<- JR.callStatic "String" "valueOf_1" #[(<- JR.call this "property_1" #[(<- JR.call l_expression "replace_2" #[(JV.str "::this.gdUtil."), (JV.str "::")])])])
    return (<- JR.callSuper "GDInstructionOperands" this "text_1" #[l_value])


def m_property_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_expression : JV := (JR.arg jargs 0)
    let mut l_dot : JV := (JR.asI (<- JR.call l_expression "indexOf_1" #[(JV.char 46)]))
    let mut l_marker : JV := (JR.asI (<- JR.call l_expression "indexOf_1" #[(JV.str "::")]))
    let mut l_name : JV := (<- JR.call l_expression "substring_2" #[(<- JR.add l_dot (JV.int 1)), l_marker])
    let mut l_behavior : JV := (<- JR.callStatic "String" "valueOf_1" #[(<- (do let jmap := (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments"); let ja : Array JV := #[l_name, l_name]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))])
    let mut l_owner : JV := (<- JR.call this "target_1" #[(<- JR.call l_expression "substring_2" #[(JV.int 0), l_dot])])
    let mut l_member : JV := (<- JR.call l_expression "substring_2" #[(<- JR.add l_marker (JV.int 2)), (<- JR.sub (<- JR.call l_expression "length_0" #[]) (JV.int 2))])
    if JR.truth (<- JR.cor (<- JR.call (JV.str "PlayingCard") "equals_1" #[l_behavior]) (do pure ((<- JR.cand (<- JR.call (JV.str "Behavior") "equals_1" #[l_name]) (do pure (<- JR.call (JV.str "PlayingCard") "equals_1" #[(<- JR.getField this "behaviorType")])))))) then
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.call (JV.str "Value") "equals_1" #[l_member]) (do pure (<- JR.call (JV.str "SuiteId") "equals_1" #[l_member]))) (do pure (<- JR.call (JV.str "Id") "equals_1" #[l_member]))) then
            return (<- JR.callStatic "GDInstructionOperands" "cardNumber_2" #[(<- JR.callInherited this "GDExtensionExpression_Frame" "cardId_2" #[l_owner, l_behavior]), l_member])
        pure ()
    if JR.truth (<- JR.call l_member "equals_1" #[(JV.str "MaxSpeed")]) then
        return (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "platforms") "maximumSpeed_1" #[l_owner])
    if JR.truth (<- JR.call l_member "startsWith_1" #[(JV.str "Property")]) then
        return (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "get_2" #[(<- JR.getField l_owner "gdObject"), (<- JR.call this "propertyPath_2" #[l_behavior, (<- JR.call l_member "substring_1" #[(JV.int 8)])])])
    let mut l_type : JV := (<- JR.cond (<- JR.cand (<- JR.call (JV.str "Behavior") "equals_1" #[l_name]) (do pure (JR.not (<- JR.call (<- JR.getField this "behaviorType") "isEmpty_0" #[])))) (do pure (<- JR.getField this "behaviorType")) (do pure l_behavior))
    let mut l_node : JV := (<- JR.call (<- JR.getField (<- JR.outer this 1) "game") "extensionNode_2" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.getField this "extension") (JV.str "__")) l_type) (JV.str "__")) l_member) (JV.str "GDNode")), (<- JR.getField this "registry")])
    let _ := (<- JR.call l_node "processExtensionParams_4" #[(<- JR.arrayOf "L" #[this, l_owner, l_behavior]), (<- JR.newArray "I" 1 #[(JV.int 3)]), (<- JR.newArray "J" 1 #[(JV.int 3)]), (<- JR.newArray "F" 1 #[(JV.int 3)])])
    return (<- JR.call l_node "getReturnValue_0" #[])


def m_number_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.arg jargs 0)
    let mut l_expression : JV := (<- JR.call (<- JR.call (<- JR.call l_source "trim_0" #[]) "replace_2" #[(JV.str "::this.gdUtil."), (JV.str "::")]) "replace_2" #[(JV.str "this.gdUtil."), (JV.str "")])
    if JR.truth (<- JR.call l_expression "startsWith_1" #[(JV.str "PlayingCard::")]) then
        return (JR.asD (<- JR.callSuper "GDInstructionOperands" this "number_1" #[l_expression]))
    if JR.truth (<- JR.cand (<- JR.call this "hasBehaviorField_1" #[l_expression]) (do pure (<- JR.instanceOf (<- JR.call this "behaviorField_1" #[l_expression]) "Number"))) then
        return (JR.asD (<- JR.call ((<- JR.call this "behaviorField_1" #[l_expression])) "doubleValue_0" #[]))
    if JR.truth (<- JR.call l_expression "startsWith_1" #[(JV.str "Inventories[")]) then
        return (JR.asD (<- JR.callSuper "GDInstructionOperands" this "number_1" #[(<- JR.callInherited this "GDExtensionExpression_Frame" "structurePath_1" #[l_expression])]))
    if JR.truth (<- JR.cand (<- JR.call l_expression "startsWith_1" #[(JV.str "round(")]) (do pure (<- JR.call l_expression "endsWith_1" #[(JV.str ")")]))) then
        return (JR.asD (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "number_1" #[(<- JR.call l_expression "substring_2" #[(JV.int 6), (<- JR.sub (<- JR.call l_expression "length_0" #[]) (JV.int 1))])])]))
    if JR.truth (<- JR.cand (<- JR.call l_expression "startsWith_1" #[(JV.str "RandomFloatInRange(")]) (do pure (<- JR.call l_expression "endsWith_1" #[(JV.str ")")]))) then
        let mut l_args : JV := (<- JR.call l_expression "substring_2" #[(JV.int 19), (<- JR.sub (<- JR.call l_expression "length_0" #[]) (JV.int 1))])
        let mut l_split : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_args, (JV.str ",")]))
        return (JR.asD (JR.toD (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "util") "RandomFloatInRange_2" #[(<- JR.call this "number_1" #[(<- JR.call l_args "substring_2" #[(JV.int 0), l_split])]), (<- JR.call this "number_1" #[(<- JR.call l_args "substring_1" #[(<- JR.add l_split (JV.int 1))])])])))
    if JR.truth (<- JR.cand (<- JR.call l_expression "startsWith_1" #[(JV.str "max(")]) (do pure (<- JR.call l_expression "endsWith_1" #[(JV.str ")")]))) then
        let mut l_args : JV := (<- JR.call l_expression "substring_2" #[(JV.int 4), (<- JR.sub (<- JR.call l_expression "length_0" #[]) (JV.int 1))])
        let mut l_split : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_args, (JV.str ",")]))
        return (JR.asD (<- JR.callStatic "Math" "max_2" #[(<- JR.call this "number_1" #[(<- JR.call l_args "substring_2" #[(JV.int 0), l_split])]), (<- JR.call this "number_1" #[(<- JR.call l_args "substring_1" #[(<- JR.add l_split (JV.int 1))])])]))
    let mut l_dot : JV := (JR.asI (<- JR.call l_expression "indexOf_1" #[(JV.char 46)]))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt l_dot (JV.int 0)) (do pure (<- JR.gt (<- JR.call l_expression "indexOf_1" #[(JV.str "::")]) l_dot))) (do pure (<- JR.instanceOf (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "get_1" #[(<- JR.call l_expression "substring_2" #[(JV.int 0), l_dot])]) "GDGameLayer"))) (do pure (<- JR.call l_expression "endsWith_1" #[(JV.str "()")]))) (do pure (<- JR.eq (<- JR.call l_expression "indexOf_1" #[(JV.char 40)]) (<- JR.sub (<- JR.call l_expression "length_0" #[]) (JV.int 2))))) (do pure (<- JR.lt (<- JR.call l_expression "indexOf_1" #[(JV.char 42)]) (JV.int 0)))) (do pure (<- JR.lt (<- JR.call l_expression "indexOf_1" #[(JV.char 47)]) (JV.int 0)))) (do pure (<- JR.lt (<- JR.call l_expression "indexOf_1" #[(JV.char 43)]) (JV.int 0)))) (do pure (<- JR.lt (<- JR.call l_expression "indexOf_1" #[(JV.char 45)]) (JV.int 0)))) then
        return (JR.asD (<- JR.call ((<- JR.call this "property_1" #[l_expression])) "doubleValue_0" #[]))
    return (JR.asD (<- JR.callSuper "GDInstructionOperands" this "number_1" #[l_expression]))


def m_paintColor_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_drawing : JV := (JR.arg jargs 0)
    let mut l_color : JV := (JR.arg jargs 1)
    let mut l_alpha : JV := (JR.asI (JR.arg jargs 2))
    let mut l_first : JV := (JR.asI (<- JR.call l_color "indexOf_1" #[(JV.char 59)]))
    let mut l_last : JV := (JR.asI (<- JR.call l_color "lastIndexOf_1" #[(JV.char 59)]))
    let mut l_rgb : JV := (JR.asI (<- JR.add (<- JR.add (<- JR.mul (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call l_color "substring_2" #[(JV.int 0), l_first])]) (JV.int 65536)) (<- JR.mul (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call l_color "substring_2" #[(<- JR.add l_first (JV.int 1)), l_last])]) (JV.int 256))) (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call l_color "substring_1" #[(<- JR.add l_last (JV.int 1))])])))
    let _ := (<- JR.call l_drawing "addFillColor_1" #[(<- JR.call (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "createInstanceA_2" #[(<- JR.shl l_alpha (JV.int 24)), l_rgb])])
    pure JV.null


def m_draw_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_kind : JV := (JR.arg jargs 0)
    let mut l_args : JV := (JR.arg jargs 1)
    let mut l_drawing : JV := (<- JR.getField (<- JR.call this "target_1" #[(<- JR.aget l_args (JV.int 0))]) "primitiveDrawing")
    if true then
        let jsw3 : JV := l_kind
        let mut jfall3 := false
        let mut l_x : JV := JV.null
        let mut l_y : JV := JV.null
        let mut l_right : JV := JV.null
        let mut l_bottom : JV := JV.null
        let mut l_border : JV := JV.null
        let mut l_cx : JV := JV.null
        let mut l_cy : JV := JV.null
        let mut l_radius : JV := JV.null
        repeat
            if jfall3 || JR.caseOf jsw3 #[(JV.str "FillOpacity")] then
                jfall3 := true
                JR.setField this "opacity" (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_args (JV.int 2))])))
                return JV.null
            if jfall3 || JR.caseOf jsw3 #[(JV.str "OutlineOpacity")] then
                jfall3 := true
                JR.setField this "outlineOpacity" (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_args (JV.int 2))])))
                return JV.null
            if jfall3 || JR.caseOf jsw3 #[(JV.str "OutlineSize")] then
                jfall3 := true
                JR.setField this "outlineWidth" (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_args (JV.int 2))])))
                return JV.null
            if jfall3 || JR.caseOf jsw3 #[(JV.str "FillColor")] then
                jfall3 := true
                JR.setField this "fillColor" (<- JR.call this "color_1" #[(<- JR.aget l_args (JV.int 1))])
                return JV.null
            if jfall3 || JR.caseOf jsw3 #[(JV.str "OutlineColor")] then
                jfall3 := true
                JR.setField this "outlineColor" (<- JR.call this "color_1" #[(<- JR.aget l_args (JV.int 1))])
                return JV.null
            if jfall3 || JR.caseOf jsw3 #[(JV.str "Rectangle")] then
                jfall3 := true
                l_x := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_args (JV.int 1))])))
                l_y := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_args (JV.int 2))])))
                l_right := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_args (JV.int 3))])))
                l_bottom := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_args (JV.int 4))])))
                l_border := (JR.asI (<- JR.getField this "outlineWidth"))
                if JR.truth (<- JR.gt l_border (JV.int 0)) then
                    let _ := (<- JR.call this "paintColor_3" #[l_drawing, (<- JR.getField this "outlineColor"), (<- JR.getField this "outlineOpacity")])
                    let _ := (<- JR.call l_drawing "addFillRectangle_4" #[l_x, l_y, l_right, l_bottom])
                    pure ()
                let _ := (<- JR.call this "paintColor_3" #[l_drawing, (<- JR.getField this "fillColor"), (<- JR.getField this "opacity")])
                let _ := (<- JR.call l_drawing "addFillRectangle_4" #[(<- JR.add l_x l_border), (<- JR.add l_y l_border), (<- JR.sub l_right l_border), (<- JR.sub l_bottom l_border)])
                return JV.null
            if jfall3 || JR.caseOf jsw3 #[(JV.str "Circle")] then
                jfall3 := true
                l_cx := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_args (JV.int 1))])))
                l_cy := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_args (JV.int 2))])))
                l_radius := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_args (JV.int 3))])))
                let _ := (<- JR.call this "paintColor_3" #[l_drawing, (<- JR.getField this "fillColor"), (<- JR.getField this "opacity")])
                if true then
                    let mut l_row : JV := (JR.asI (JR.neg l_radius))
                    repeat
                        if !(JR.truth (<- JR.le l_row l_radius)) then break
                        let mut l_chord : JV := (JR.asI (JR.toI (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.sub (<- JR.mul (JR.toD l_radius) (JR.toD l_radius)) (<- JR.mul (JR.toD l_row) (JR.toD l_row)))])))
                        let _ := (<- JR.call l_drawing "addFillRectangle_4" #[(<- JR.sub l_cx l_chord), (<- JR.add l_cy l_row), (<- JR.add (<- JR.add l_cx l_chord) (JV.int 1)), (<- JR.add (<- JR.add l_cy l_row) (JV.int 1))])
                        l_row := (JR.inc l_row)
                        pure ()
                    pure ()
                return JV.null
            if jfall3 || !(JR.caseOf jsw3 #[(JV.str "FillOpacity"), (JV.str "OutlineOpacity"), (JV.str "OutlineSize"), (JV.str "FillColor"), (JV.str "OutlineColor"), (JV.str "Rectangle"), (JV.str "Circle")]) then
                jfall3 := true
                throw (<- JR.new "UnsupportedOperationException" #[(<- JR.concat (JV.str "Primitive drawing ") l_kind)])
            break
        pure ()
    pure JV.null


def m_color_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_arg : JV := (JR.arg jargs 0)
    return (<- JR.cond (<- JR.call l_arg "contains_1" #[(JV.str "::")]) (do pure (<- JR.callStatic "String" "valueOf_1" #[(<- JR.call this "property_1" #[(<- JR.call l_arg "replace_2" #[(JV.str "::this.gdUtil."), (JV.str "::")])])])) (do pure (<- JR.call this "text_1" #[l_arg])))


def m_action_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_inverted : JV := (JR.arg jargs 1)
    let mut l_parameters : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.getField this "receiverDeleted") then
        return JV.null
    if true then
        let jsw4 : JV := l_type
        let mut jfall4 := false
        let mut l_outline : JV := JV.null
        let mut l_shadow : JV := JV.null
        let mut l_label : JV := JV.null
        let mut l_content : JV := JV.null
        let mut l_eventAction : JV := JV.null
        let mut l_actionArgs : JV := JV.null
        let mut l_action : JV := JV.null
        let mut l_turning : JV := JV.null
        let mut l_difference : JV := JV.null
        let mut l_speedLimit : JV := JV.null
        let mut l_maxTurn : JV := JV.null
        let mut l_rotated : JV := JV.null
        let mut l_aimed : JV := JV.null
        let mut l_dx : JV := JV.null
        let mut l_dy : JV := JV.null
        let mut l_direction : JV := JV.null
        let mut l_operation : JV := JV.null
        let mut l_copyOut : JV := JV.null
        let mut l_operands : JV := JV.null
        let mut l_instruction : JV := JV.null
        let mut l_effect : JV := JV.null
        let mut l_name : JV := JV.null
        let mut l_created : JV := JV.null
        let mut l_target : JV := JV.null
        let mut l_size : JV := JV.null
        let mut l_ownerLayer : JV := JV.null
        let mut l_fieldName : JV := JV.null
        let mut l_prefix : JV := JV.null
        repeat
            if jfall4 || JR.caseOf jsw4 #[(JV.str "PlayingCard::PlayingCard::SetCardId")] then
                jfall4 := true
                let _ := (<- JR.callInherited this "GDExtensionExpression_Frame" "setCardId_3" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.callStatic "String" "valueOf_1" #[(<- (do let jmap := (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments"); let ja : Array JV := #[(<- JR.aget l_parameters (JV.int 1)), (<- JR.aget l_parameters (JV.int 1))]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))]), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "Tween::TweenBehavior::AddObjectWidthTween2")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "Tween::TweenBehavior::AddObjectHeightTween2")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "tweens") "startSize_8" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 2))]), (<- JR.call l_type "endsWith_1" #[(JV.str "WidthTween2")]), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 3))]), (<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 4))]), (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "sceneTime_0" #[]), (JR.toJ ((<- JR.mul (JV.double 1000.0) (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 5))])))), (<- JR.call this "truth_1" #[(<- JR.aget l_parameters (JV.int 6))])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "TextObject::ChangeColor")] then
                jfall4 := true
                JR.setField (<- JR.call (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "textStyle_0" #[]) "color" (<- JR.callStatic "GDRichText" "rgb_1" #[(<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 1))])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "TextObject::ShowShadow")] then
                jfall4 := true
                JR.setField (<- JR.call (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "textStyle_0" #[]) "shadow" (<- JR.cor (<- JR.call (JV.str "yes") "equals_1" #[(<- JR.aget l_parameters (JV.int 1))]) (do pure (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.aget l_parameters (JV.int 1))])))
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "TextObject::SetOutline")] then
                jfall4 := true
                l_outline := (<- JR.call (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "textStyle_0" #[])
                JR.setField l_outline "outline" (JR.asI (<- JR.callStatic "GDRichText" "rgb_1" #[(<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 1))])]))
                JR.setField l_outline "outlineWidth" (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])))
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "TextObject::SetShadow")] then
                jfall4 := true
                l_shadow := (<- JR.call (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "textStyle_0" #[])
                JR.setField l_shadow "shadowColor" (JR.asI (<- JR.callStatic "GDRichText" "rgb_1" #[(<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 1))])]))
                JR.setField l_shadow "distance" (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 3))])))
                JR.setField l_shadow "direction" (JR.asD (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 4))]))
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "TextObject::Text::SetFontSize")] then
                jfall4 := true
                JR.setField (<- JR.call (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "textStyle_0" #[]) "size" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))]))]))
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "TextObject::String")] then
                jfall4 := true
                l_label := (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))])
                l_content := (<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 2))])
                let _ := (<- JR.call l_label "setText_1" #[(<- JR.cond (<- JR.call (JV.str "+") "equals_1" #[(<- JR.aget l_parameters (JV.int 1))]) (do pure (<- JR.concat (<- JR.call l_label "Text_0" #[]) l_content)) (do pure l_content))])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "TiledSpriteObject::Opacity")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetX")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetY")] then
                jfall4 := true
                l_eventAction := (<- JR.cond (<- JR.call l_type "equals_1" #[(JV.str "SetX")]) (do pure (JV.str "MettreX")) (do pure (<- JR.cond (<- JR.call l_type "equals_1" #[(JV.str "SetY")]) (do pure (JV.str "MettreY")) (do pure (<- JR.cond (<- JR.call l_type "equals_1" #[(JV.str "TiledSpriteObject::Opacity")]) (do pure (JV.str "Opacity")) (do pure l_type))))))
                l_actionArgs := (<- JR.callStatic "Arrays" "copyOf_2" #[l_parameters, (<- JR.alen l_parameters)])
                if JR.truth (<- JR.cor (<- JR.call l_type "equals_1" #[(JV.str "SetX")]) (do pure (<- JR.call l_type "equals_1" #[(JV.str "SetY")]))) then
                    JR.aset l_actionArgs (JV.int 2) (<- JR.callStatic "Double" "toString_1" #[(<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])])
                    pure ()
                l_action := (<- JR.new "GDInstruction" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "scene"), (<- JR.getField (<- JR.outer this 1) "game"), (<- JR.newArray "L" 1 #[(JV.int 0)]), l_eventAction, (JV.bool false), l_actionArgs])
                let _ := (<- JR.call (<- JR.getField l_action "arguments") "putAll_1" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "arguments")])
                let _ := (<- JR.call l_action "execute_0" #[])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "RotateTowardAngle")] then
                jfall4 := true
                l_turning := (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))])
                l_difference := (JR.asD (<- JR.callStatic "Math" "IEEEremainder_2" #[(<- JR.sub (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 1))]) (JR.toD (<- JR.call (<- JR.getField l_turning "gdObject") "Angle_0" #[]))), (JV.double 360.0)]))
                l_speedLimit := (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])]))
                l_maxTurn := (JR.asD (<- JR.cond (<- JR.eq l_speedLimit (JV.double 0.0)) (do pure (JV.int 180)) (do pure (<- JR.mul l_speedLimit (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "util") "TimeDelta_0" #[])))))
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "eventForces") "rotate_2" #[l_turning, (<- JR.callStatic "Math" "max_2" #[(JR.neg l_maxTurn), (<- JR.callStatic "Math" "min_2" #[l_maxTurn, l_difference])])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetAngle")] then
                jfall4 := true
                l_rotated := (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))])
                let _ := (<- JR.call (<- JR.getField l_rotated "gdObject") "setAngle_2" #[(JR.toS (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])])), l_rotated])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "AddForceTowardPosition")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "RotateTowardPosition")] then
                jfall4 := true
                l_aimed := (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))])
                l_dx := (JR.asD (<- JR.sub (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 1))]) (JR.toD (<- JR.call (<- JR.getField l_aimed "gdObject") "CenterX_0" #[]))))
                l_dy := (JR.asD (<- JR.sub (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))]) (JR.toD (<- JR.call (<- JR.getField l_aimed "gdObject") "CenterY_0" #[]))))
                if JR.truth (<- JR.cand (<- JR.eq l_dx (JV.double 0.0)) (do pure (<- JR.eq l_dy (JV.double 0.0)))) then
                    return JV.null
                l_direction := (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[l_dy, l_dx])]))
                if JR.truth (<- JR.call (JV.str "AddForceTowardPosition") "equals_1" #[l_type]) then
                    let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "eventForces") "add_3" #[l_aimed, l_direction, (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 3))])])
                    pure ()
                else
                    let mut l_current : JV := (JR.asD (JR.toD (<- JR.call (<- JR.getField l_aimed "gdObject") "Angle_0" #[])))
                    let mut l_speed : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 3))])]))
                    let mut l_limit : JV := (JR.asD (<- JR.cond (<- JR.eq l_speed (JV.double 0.0)) (do pure (JV.int 180)) (do pure (<- JR.mul l_speed (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "util") "TimeDelta_0" #[])))))
                    let mut l_turn : JV := (JR.asD (<- JR.callStatic "Math" "IEEEremainder_2" #[(<- JR.sub l_direction l_current), (JV.int 360)]))
                    let _ := (<- JR.call (<- JR.getField l_aimed "gdObject") "setAngle_2" #[(JR.toS (<- JR.callStatic "Math" "round_1" #[(<- JR.add l_current (<- JR.callStatic "Math" "max_2" #[(JR.neg l_limit), (<- JR.callStatic "Math" "min_2" #[l_limit, l_turn])]))])), l_aimed])
                    pure ()
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "AddForceAL")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "eventForces") "add_3" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 1))]), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "ClearForces")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "Arreter")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "eventForces") "stop_1" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetNumberVariable")] then
                jfall4 := true
                if JR.truth (<- JR.call this "hasBehaviorField_1" #[(<- JR.aget l_parameters (JV.int 0))]) then
                    let _ := (<- JR.call this "assign_4" #[(<- JR.getField (<- JR.call this "target_1" #[(JV.str "Object")]) "gdObject"), (<- JR.call this "fieldPath_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.aget l_parameters (JV.int 1)), (<- JR.aget l_parameters (JV.int 2))])
                    return JV.null
                let _ := (<- JR.call this "assign_3" #[(<- JR.aget l_parameters (JV.int 0)), (<- JR.aget l_parameters (JV.int 1)), (<- JR.aget l_parameters (JV.int 2))])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetBooleanVariable")] then
                jfall4 := true
                if JR.truth (<- JR.call this "hasBehaviorField_1" #[(<- JR.aget l_parameters (JV.int 0))]) then
                    let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[(<- JR.getField (<- JR.call this "target_1" #[(JV.str "Object")]) "gdObject"), (<- JR.call this "fieldPath_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.call this "truth_1" #[(<- JR.aget l_parameters (JV.int 1))])])
                    return JV.null
                break
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetStringVariable")] then
                jfall4 := true
                if JR.truth (<- JR.cand (JR.not (<- JR.call this "hasBehaviorField_1" #[(<- JR.aget l_parameters (JV.int 0))])) (do pure (<- JR.call (JV.str "=") "equals_1" #[(<- JR.aget l_parameters (JV.int 1))]))) then
                    let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "scene"), (<- JR.call this "indexedPath_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 2))])])
                    return JV.null
                if JR.truth (<- JR.call this "hasBehaviorField_1" #[(<- JR.aget l_parameters (JV.int 0))]) then
                    l_prefix := (<- JR.cond (<- JR.call (JV.str "+") "equals_1" #[(<- JR.aget l_parameters (JV.int 1))]) (do pure (<- JR.callStatic "String" "valueOf_1" #[(<- JR.call this "behaviorField_1" #[(<- JR.aget l_parameters (JV.int 0))])])) (do pure (JV.str "")))
                    let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[(<- JR.getField (<- JR.call this "target_1" #[(JV.str "Object")]) "gdObject"), (<- JR.call this "fieldPath_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.concat l_prefix (<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 2))]))])
                    return JV.null
                break
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SceneVariablePushNumber")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SceneVariableRemoveAt")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "GlobalVariableRemoveAt")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "GlobalVariablePushString")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "PushStringToObjectVariable")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "CopyVariableToArgument")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "CopyVariableToArgument2")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "CopyArgumentToVariable")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "CopyArgumentToVariable2")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "PlaySound")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.outer this 1) "game") "playExtensionSound_1" #[(<- JR.aget l_parameters (JV.int 1))])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetZOrder")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "VariableRemoveChild")] then
                jfall4 := true
                l_operation := (<- JR.cond (<- JR.call (JV.str "CopyArgumentToVariable") "equals_1" #[l_type]) (do pure (JV.str "CopyArgumentToVariable2")) (do pure l_type))
                l_copyOut := (<- JR.cor (<- JR.call l_type "equals_1" #[(JV.str "CopyVariableToArgument")]) (do pure (<- JR.call l_type "equals_1" #[(JV.str "CopyVariableToArgument2")])))
                l_operands := (<- JR.cond l_copyOut (do pure (<- JR.arrayOf "L" #[(<- JR.aget l_parameters (JV.int 0)), (<- JR.call this "indexedPath_1" #[(<- JR.aget l_parameters (JV.int 1))])])) (do pure l_parameters))
                l_instruction := (<- JR.new "GDInstruction" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "scene"), (<- JR.getField (<- JR.outer this 1) "game"), (<- JR.newArray "L" 1 #[(JV.int 0)]), l_operation, (JV.bool false), l_operands])
                let _ := (<- JR.call (<- JR.getField l_instruction "arguments") "putAll_1" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "arguments")])
                let _ := (<- JR.call l_instruction "execute_0" #[])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "ResetTimer")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "resetTimer_1" #[(<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 1))])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "RemoveTimer")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "removeTimer_1" #[(<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 1))])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "ModVarGlobal")] then
                jfall4 := true
                let _ := (<- JR.call this "assign_4" #[(<- JR.getField (<- JR.outer this 1) "game"), (<- JR.call this "indexedPath_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.aget l_parameters (JV.int 1)), (<- JR.aget l_parameters (JV.int 2))])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "ModVarGlobalTxt")] then
                jfall4 := true
                if true then
                    let mut l_path : JV := (<- JR.call this "indexedPath_1" #[(<- JR.aget l_parameters (JV.int 0))])
                    let mut l_before : JV := (<- JR.cond (<- JR.cand (<- JR.call (JV.str "+") "equals_1" #[(<- JR.aget l_parameters (JV.int 1))]) (do pure (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "has_2" #[(<- JR.getField (<- JR.outer this 1) "game"), l_path]))) (do pure (<- JR.call (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "get_2" #[(<- JR.getField (<- JR.outer this 1) "game"), l_path]) "toString_0" #[])) (do pure (JV.str "")))
                    let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[(<- JR.getField (<- JR.outer this 1) "game"), l_path, (<- JR.concat l_before (<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 2))]))])
                    return JV.null
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetGlobalVariableAsBoolean")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[(<- JR.getField (<- JR.outer this 1) "game"), (<- JR.call this "indexedPath_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.call this "truth_1" #[(<- JR.aget l_parameters (JV.int 1))])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "ResetObjectTimer")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "resetObjectTimer_2" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 1))])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "RemoveObjectTimer")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "removeObjectTimer_2" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 1))])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetReturnBoolean")] then
                jfall4 := true
                JR.setField this "returned" (<- JR.call this "truth_1" #[(<- JR.aget l_parameters (JV.int 0))])
                JR.setField this "hasReturn" (JV.bool true)
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetReturnString")] then
                jfall4 := true
                JR.setField this "returned" (<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 0))])
                JR.setField this "hasReturn" (JV.bool true)
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "EnableEffect")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetEffectStringParameter")] then
                jfall4 := true
                l_effect := (<- JR.new "GDInstruction" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "scene"), (<- JR.getField (<- JR.outer this 1) "game"), (<- JR.newArray "L" 1 #[(JV.int 0)]), l_type, (JV.bool false), l_parameters])
                let _ := (<- JR.call (<- JR.getField l_effect "arguments") "putAll_1" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "arguments")])
                let _ := (<- JR.call l_effect "execute_0" #[])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetSceneVariableAsBoolean")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "scene"), (<- JR.call this "indexedPath_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.call this "truth_1" #[(<- JR.aget l_parameters (JV.int 1))])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "Create")] then
                jfall4 := true
                l_name := (<- JR.aget l_parameters (JV.int 1))
                if JR.truth (JR.not (<- JR.call (<- JR.getField this "factories") "containsKey_1" #[l_name])) then
                    throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "No creation binding for ") l_name)])
                l_created := (<- JR.call (<- JR.call (<- JR.getField this "factories") "get_1" #[l_name]) "create_4" #[(<- JR.getInherited this "GDExtensionExpression_Frame" "state"), (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])), (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 3))])), (<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 4))])])
                let _ := (<- JR.call (<- JR.call this "layers_1" #[l_name]) "add_1" #[l_created])
                let _ := (<- JR.call this "select_2" #[l_name, l_created])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "ChangeWidth")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "ChangeHeight")] then
                jfall4 := true
                l_target := (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))])
                l_size := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 2))])))
                if JR.truth (JR.not (<- JR.call (JV.str "=") "equals_1" #[(<- JR.aget l_parameters (JV.int 1))])) then
                    throw (<- JR.new "UnsupportedOperationException" #[(<- JR.concat (<- JR.concat l_type (JV.str " ")) (<- JR.aget l_parameters (JV.int 1)))])
                let _ := (<- JR.call (<- JR.getField l_target "gdObject") "updateSize_2" #[(<- JR.cond (<- JR.call l_type "equals_1" #[(JV.str "ChangeWidth")]) (do pure l_size) (do pure (<- JR.getField (<- JR.getField l_target "gdObject") "width"))), (<- JR.cond (<- JR.call l_type "equals_1" #[(JV.str "ChangeHeight")]) (do pure l_size) (do pure (<- JR.getField (<- JR.getField l_target "gdObject") "height")))])
                let _ := (<- JR.call l_target "updateSize_0" #[])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "Delete")] then
                jfall4 := true
                for jeach8 in (<- JR.elements (<- JR.call this "layers_1" #[(<- JR.aget l_parameters (JV.int 0))])) do
                    let mut l_anyType : JV := jeach8
                    if JR.truth (JR.not (<- JR.call l_anyType "isDestroyed_0" #[])) then
                        let _ := (<- JR.call l_anyType "setDestroyed_1" #[(JV.bool true)])
                        pure ()
                    pure ()
                let _ := (<- JR.call (<- JR.call this "layers_1" #[(<- JR.aget l_parameters (JV.int 0))]) "clear_0" #[])
                if JR.truth (<- JR.cand (<- JR.call (JV.str "Object") "equals_1" #[(<- JR.aget l_parameters (JV.int 0))]) (do pure (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "containsKey_1" #[(JV.str "Behavior")]))) then
                    JR.setField this "receiverDeleted" (JV.bool true)
                    pure ()
                let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments") "remove_1" #[(<- JR.aget l_parameters (JV.int 0))])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "TopDownMovementBehavior::SimulateLeftKey")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "TopDownMovementBehavior::SimulateRightKey")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "TopDownMovementBehavior::SimulateUpKey")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "TopDownMovementBehavior::SimulateDownKey")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "topDown") "control_2" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.call l_type "substring_2" #[(<- JR.add (<- JR.call l_type "indexOf_1" #[(JV.str "::Simulate")]) (JV.int 10)), (<- JR.sub (<- JR.call l_type "length_0" #[]) (JV.int 3))])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "PlatformBehavior::SimulateRightKey")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "PlatformBehavior::SimulateLeftKey")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "platforms") "control_2" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.cond (<- JR.call l_type "endsWith_1" #[(JV.str "RightKey")]) (do pure (JV.str "Right")) (do pure (JV.str "Left")))])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "PlatformBehavior::MaxSpeed")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "platforms") "setMaximumSpeed_2" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 3))])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "PlatformBehavior::IgnoreDefaultControls")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "platforms") "ignoreControls_2" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.call this "truth_1" #[(<- JR.aget l_parameters (JV.int 2))])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "PlatformBehavior::ChangePlatformType")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getField (<- JR.getInherited this "GDExtensionExpression_Frame" "state") "platforms") "jumpThrough_2" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.call (JV.str "Jumpthru") "equals_1" #[(<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 2))])])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetBooleanObjectVariable")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetObjectVariableAsBoolean")] then
                jfall4 := true
                let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[(<- JR.getField (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "gdObject"), (<- JR.aget l_parameters (JV.int 1)), (<- JR.call this "truth_1" #[(<- JR.aget l_parameters (JV.int 2))])])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SeparateFromObjects")] then
                jfall4 := true
                for jeach9 in (<- JR.elements (<- JR.call this "layers_1" #[(<- JR.aget l_parameters (JV.int 1))])) do
                    let mut l_other : JV := jeach9
                    let _ := (<- JR.call this "separate_2" #[(<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), l_other])
                    pure ()
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetStringObjectVariable")] then
                jfall4 := true
                l_ownerLayer := (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))])
                l_fieldName := (<- JR.call this "indexedPath_1" #[(<- JR.aget l_parameters (JV.int 1))])
                l_prefix := (<- JR.cond (<- JR.cand (<- JR.call (JV.str "+") "equals_1" #[(<- JR.aget l_parameters (JV.int 2))]) (do pure (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "has_2" #[(<- JR.getField l_ownerLayer "gdObject"), l_fieldName]))) (do pure (<- JR.callStatic "String" "valueOf_1" #[(<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "get_2" #[(<- JR.getField l_ownerLayer "gdObject"), l_fieldName])])) (do pure (JV.str "")))
                let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[(<- JR.getField l_ownerLayer "gdObject"), l_fieldName, (<- JR.concat l_prefix (<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 3))]))])
                return JV.null
            if jfall4 || JR.caseOf jsw4 #[(JV.str "SetNumberObjectVariable")] then
                jfall4 := true
                pure ()
            if jfall4 || JR.caseOf jsw4 #[(JV.str "ModVarObjet")] then
                jfall4 := true
                let _ := (<- JR.call this "assign_4" #[(<- JR.getField (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "gdObject"), (<- JR.aget l_parameters (JV.int 1)), (<- JR.aget l_parameters (JV.int 2)), (<- JR.aget l_parameters (JV.int 3))])
                return JV.null
            if jfall4 || !(JR.caseOf jsw4 #[(JV.str "PlayingCard::PlayingCard::SetCardId"), (JV.str "Tween::TweenBehavior::AddObjectWidthTween2"), (JV.str "Tween::TweenBehavior::AddObjectHeightTween2"), (JV.str "TextObject::ChangeColor"), (JV.str "TextObject::ShowShadow"), (JV.str "TextObject::SetOutline"), (JV.str "TextObject::SetShadow"), (JV.str "TextObject::Text::SetFontSize"), (JV.str "TextObject::String"), (JV.str "TiledSpriteObject::Opacity"), (JV.str "SetX"), (JV.str "SetY"), (JV.str "RotateTowardAngle"), (JV.str "SetAngle"), (JV.str "AddForceTowardPosition"), (JV.str "RotateTowardPosition"), (JV.str "AddForceAL"), (JV.str "ClearForces"), (JV.str "Arreter"), (JV.str "SetNumberVariable"), (JV.str "SetBooleanVariable"), (JV.str "SetStringVariable"), (JV.str "SceneVariablePushNumber"), (JV.str "SceneVariableRemoveAt"), (JV.str "GlobalVariableRemoveAt"), (JV.str "GlobalVariablePushString"), (JV.str "PushStringToObjectVariable"), (JV.str "CopyVariableToArgument"), (JV.str "CopyVariableToArgument2"), (JV.str "CopyArgumentToVariable"), (JV.str "CopyArgumentToVariable2"), (JV.str "PlaySound"), (JV.str "SetZOrder"), (JV.str "VariableRemoveChild"), (JV.str "ResetTimer"), (JV.str "RemoveTimer"), (JV.str "ModVarGlobal"), (JV.str "ModVarGlobalTxt"), (JV.str "SetGlobalVariableAsBoolean"), (JV.str "ResetObjectTimer"), (JV.str "RemoveObjectTimer"), (JV.str "SetReturnBoolean"), (JV.str "SetReturnString"), (JV.str "EnableEffect"), (JV.str "SetEffectStringParameter"), (JV.str "SetSceneVariableAsBoolean"), (JV.str "Create"), (JV.str "ChangeWidth"), (JV.str "ChangeHeight"), (JV.str "Delete"), (JV.str "TopDownMovementBehavior::SimulateLeftKey"), (JV.str "TopDownMovementBehavior::SimulateRightKey"), (JV.str "TopDownMovementBehavior::SimulateUpKey"), (JV.str "TopDownMovementBehavior::SimulateDownKey"), (JV.str "PlatformBehavior::SimulateRightKey"), (JV.str "PlatformBehavior::SimulateLeftKey"), (JV.str "PlatformBehavior::MaxSpeed"), (JV.str "PlatformBehavior::IgnoreDefaultControls"), (JV.str "PlatformBehavior::ChangePlatformType"), (JV.str "SetBooleanObjectVariable"), (JV.str "SetObjectVariableAsBoolean"), (JV.str "SeparateFromObjects"), (JV.str "SetStringObjectVariable"), (JV.str "SetNumberObjectVariable"), (JV.str "ModVarObjet")]) then
                jfall4 := true
                break
            break
        pure ()
    if JR.truth (<- JR.call l_type "startsWith_1" #[(JV.str "PrimitiveDrawing::")]) then
        let _ := (<- JR.call this "draw_2" #[(<- JR.call l_type "substring_1" #[(<- JR.call (JV.str "PrimitiveDrawing::") "length_0" #[])]), l_parameters])
        return JV.null
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call l_type "equals_1" #[(JV.str "Montre")]) (do pure (<- JR.call l_type "equals_1" #[(JV.str "Cache")]))) (do pure (<- JR.call l_type "equals_1" #[(JV.str "Show")]))) (do pure (<- JR.call l_type "equals_1" #[(JV.str "Hide")]))) then
        let _ := (<- JR.call (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "setVisible_1" #[(<- JR.cor (<- JR.call l_type "equals_1" #[(JV.str "Montre")]) (do pure (<- JR.call l_type "equals_1" #[(JV.str "Show")])))])
        return JV.null
    let mut l_separator : JV := (JR.asI (<- JR.call l_type "lastIndexOf_1" #[(JV.str "::")]))
    if JR.truth (<- JR.gt l_separator (JV.int 0)) then
        let mut l_member : JV := (<- JR.call l_type "substring_1" #[(<- JR.add l_separator (JV.int 2))])
        if JR.truth (<- JR.cand (<- JR.call l_member "startsWith_1" #[(JV.str "SetProperty")]) (do pure (<- JR.eq (<- JR.alen l_parameters) (JV.int 3)))) then
            let mut l_behavior : JV := (<- JR.callStatic "String" "valueOf_1" #[(<- (do let jmap := (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments"); let ja : Array JV := #[(<- JR.aget l_parameters (JV.int 1)), (<- JR.aget l_parameters (JV.int 1))]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))])
            let mut l_path : JV := (<- JR.call this "propertyPath_2" #[l_behavior, (<- JR.call l_member "substring_1" #[(<- JR.call (JV.str "SetProperty") "length_0" #[])])])
            let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[(<- JR.getField (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "gdObject"), l_path, (<- JR.call this "truth_1" #[(<- JR.aget l_parameters (JV.int 2))])])
            return JV.null
        if JR.truth (<- JR.cand (<- JR.call l_member "startsWith_1" #[(JV.str "SetProperty")]) (do pure (<- JR.eq (<- JR.alen l_parameters) (JV.int 4)))) then
            let mut l_behavior : JV := (<- JR.callStatic "String" "valueOf_1" #[(<- (do let jmap := (<- JR.getInherited this "GDExtensionExpression_Frame" "arguments"); let ja : Array JV := #[(<- JR.aget l_parameters (JV.int 1)), (<- JR.aget l_parameters (JV.int 1))]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))])
            let mut l_path : JV := (<- JR.call this "propertyPath_2" #[l_behavior, (<- JR.call l_member "substring_1" #[(<- JR.call (JV.str "SetProperty") "length_0" #[])])])
            let mut l_owner : JV := (<- JR.getField (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]) "gdObject")
            if JR.truth (<- JR.instanceOf (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "get_2" #[l_owner, l_path]) "String") then
                let _ := (<- JR.call (<- JR.getInherited this "GDExtensionExpression_Frame" "variables") "set_3" #[l_owner, l_path, (<- JR.call this "text_1" #[(<- JR.aget l_parameters (JV.int 3))])])
                pure ()
            else
                let _ := (<- JR.call this "assign_4" #[l_owner, l_path, (<- JR.aget l_parameters (JV.int 2)), (<- JR.aget l_parameters (JV.int 3))])
                pure ()
            return JV.null
        if JR.truth (<- JR.cand (<- JR.ge (<- JR.alen l_parameters) (JV.int 4)) (do pure (<- JR.call (<- JR.aget l_parameters (JV.int 2)) "equals_1" #[(JV.str "=")]))) then
            let mut l_node : JV := (<- JR.call (<- JR.getField (<- JR.outer this 1) "game") "extensionNode_2" #[(<- JR.concat (<- JR.call l_type "replace_2" #[(JV.str "::"), (JV.str "__")]) (JV.str "GDNode")), (<- JR.getField this "registry")])
            let mut l_objects : JV := (<- JR.arrayOf "L" #[this, (<- JR.call this "target_1" #[(<- JR.aget l_parameters (JV.int 0))]), (<- JR.aget l_parameters (JV.int 1)), (<- JR.callStatic "Double" "valueOf_1" #[(<- JR.call this "number_1" #[(<- JR.aget l_parameters (JV.int 3))])])])
            let _ := (<- JR.call l_node "processExtensionParams_4" #[l_objects, (<- JR.newArray "I" 1 #[(JV.int 4)]), (<- JR.newArray "J" 1 #[(JV.int 4)]), (<- JR.newArray "F" 1 #[(JV.int 4)])])
            return JV.null
        pure ()
    if JR.truth (<- JR.call l_type "startsWith_1" #[(<- JR.concat (<- JR.getField this "extension") (JV.str "::"))]) then
        let _ := (<- JR.call this "dispatch_2" #[l_type, l_parameters])
        return JV.null
    throw (<- JR.new "UnsupportedOperationException" #[(<- JR.concat (JV.str "Extension action ") l_type)])


def m_setResult_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_expression : JV := (JR.arg jargs 0)
    JR.setField this "result" (<- JR.call this "number_1" #[l_expression])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_game : JV := (JR.arg jargs 1)
    let mut l_registry : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "GDInstructionOperands" this #[l_scene, l_game]
    let _ <- jfields this
    JR.setField this "registry" l_registry
    pure this

initialize JR.registerClass {
    name := "GDExtensionExpression_Frame",
    javaName := "org.allbinary.game.canvas.GDExtensionExpression$Frame",
    super := "GDInstructionOperands",
    interfaces := #[],
    isInterface := false,
    fields := #[("groups", JV.null), ("factories", JV.null), ("iterationCount", (JV.int 0)), ("result", (JV.double 0.0)), ("returned", JV.null), ("hasReturn", (JV.bool false)), ("receiverDeleted", (JV.bool false)), ("registry", JV.null), ("extension", JV.null), ("behaviorType", JV.null), ("opacity", (JV.int 0)), ("outlineOpacity", (JV.int 0)), ("outlineWidth", (JV.int 0)), ("fillColor", JV.null), ("outlineColor", JV.null)],
    statics := #[],
    methods := #[
        ("canContinue_0", #[], false, m_canContinue_0), 
        ("repetitions_1", #["String"], false, m_repetitions_1), 
        ("indexedPath_1", #["String"], false, m_indexedPath_1), 
        ("bind_2", #["String", "Any"], false, m_bind_2), 
        ("layers_1", #["String"], false, m_layers_1), 
        ("snapshot_1", #["String"], false, m_snapshot_1), 
        ("select_2", #["String", "GDGameLayer"], false, m_select_2), 
        ("collect_2", #["String", "ArrayList"], false, m_collect_2), 
        ("countInstances_2", #["String", "boolean"], false, m_countInstances_2), 
        ("childKeys_1", #["String"], false, m_childKeys_1), 
        ("bindChild_4", #["String", "String", "String", "String"], false, m_bindChild_4), 
        ("animateClones_0", #[], false, m_animateClones_0), 
        ("snapPointyGrid_0", #[], false, m_snapPointyGrid_0), 
        ("setNoiseFrequency_0", #[], false, m_setNoiseFrequency_0), 
        ("readNoiseFrequency_0", #[], false, m_readNoiseFrequency_0), 
        ("assign_3", #["String", "String", "String"], false, m_assign_3), 
        ("assign_4", #["Any", "String", "String", "String"], false, m_assign_4), 
        ("firstStep_1", #["String"], false, m_firstStep_1), 
        ("timerSeconds_1", #["StringArr"], false, m_timerSeconds_1), 
        ("dispatch_2", #["String", "StringArr"], false, m_dispatch_2), 
        ("condition_3", #["String", "boolean", "StringArr"], false, m_condition_3), 
        ("truth_1", #["String"], false, m_truth_1), 
        ("overlap_2", #["GDGameLayer", "GDGameLayer"], false, m_overlap_2), 
        ("collides_2", #["String", "String"], false, m_collides_2), 
        ("separate_2", #["GDGameLayer", "GDGameLayer"], false, m_separate_2), 
        ("target_1", #["String"], false, m_target_1), 
        ("propertyPath_2", #["String", "String"], false, m_propertyPath_2), 
        ("defaultValue_3", #["String", "String", "String"], false, m_defaultValue_3), 
        ("fieldPath_1", #["String"], false, m_fieldPath_1), 
        ("hasBehaviorField_1", #["String"], false, m_hasBehaviorField_1), 
        ("behaviorField_1", #["String"], false, m_behaviorField_1), 
        ("text_1", #["String"], false, m_text_1), 
        ("property_1", #["String"], false, m_property_1), 
        ("number_1", #["String"], false, m_number_1), 
        ("paintColor_3", #["GDPrimitiveDrawing", "String", "int"], false, m_paintColor_3), 
        ("draw_2", #["String", "StringArr"], false, m_draw_2), 
        ("color_1", #["String"], false, m_color_1), 
        ("action_3", #["String", "boolean", "StringArr"], false, m_action_3), 
        ("setResult_1", #["String"], false, m_setResult_1), 
        ("jinit_3", #["GDSceneGlobals", "GDGlobals", "Any"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDExtensionExpression_Frame


