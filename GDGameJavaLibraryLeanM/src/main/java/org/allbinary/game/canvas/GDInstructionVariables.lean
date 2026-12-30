-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDInstructionVariables

def jfields (this : JV) : JM JV := do
    JR.setField this "dynamic" (<- JR.new "WeakHashMap" #[])
    JR.setField this "fields" (<- JR.new "HashMap" #[])
    JR.setField this "removed" (<- JR.new "Object" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "dynamic") "clear_0" #[])
    pure JV.null


def m_field_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let mut l_type : JV := (<- JR.call l_owner "getClass_0" #[])
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "fields") "containsKey_1" #[l_type])) then
        let mut l_names : JV := (<- JR.new "HashMap" #[])
        for jeach0 in (<- JR.elements (<- JR.call l_type "getFields_0" #[])) do
            let mut l_field : JV := jeach0
            if JR.truth (JR.not (<- JR.callStatic "Modifier" "isStatic_1" #[(<- JR.call l_field "getModifiers_0" #[])])) then
                let mut l_previous : JV := (<- JR.call l_names "get_1" #[(<- JR.call l_field "getName_0" #[])])
                if JR.truth (<- JR.cor (<- JR.eq l_previous JV.null) (do pure (<- JR.call (<- JR.call l_previous "getDeclaringClass_0" #[]) "isAssignableFrom_1" #[(<- JR.call l_field "getDeclaringClass_0" #[])]))) then
                    let _ := (<- JR.call l_names "put_2" #[(<- JR.call l_field "getName_0" #[]), l_field])
                    pure ()
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.getField this "fields") "put_2" #[l_type, l_names])
        pure ()
    if JR.truth (<- JR.cand (JR.not (<- JR.call l_key "isEmpty_0" #[])) (do pure (<- JR.callStatic "Character" "isDigit_1" #[(<- JR.call l_key "charAt_1" #[(JV.int 0)])]))) then
        return (<- JR.call (<- JR.call (<- JR.getField this "fields") "get_1" #[l_type]) "get_1" #[(<- JR.concat (JV.str "_") l_key)])
    return (<- JR.call (<- JR.call (<- JR.getField this "fields") "get_1" #[l_type]) "get_1" #[l_key])


def m_get_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cor (<- JR.eq l_owner JV.null) (do pure (<- JR.eq l_owner (<- JR.getField this "removed")))) then
        return (<- JR.getField this "removed")
    let mut l_dot : JV := (JR.asI (<- JR.call l_path "indexOf_1" #[(JV.char 46)]))
    if JR.truth (<- JR.gt l_dot (JV.int 0)) then
        return (<- JR.call this "get_2" #[(<- JR.call this "get_2" #[l_owner, (<- JR.call l_path "substring_2" #[(JV.int 0), l_dot])]), (<- JR.call l_path "substring_1" #[(<- JR.add l_dot (JV.int 1))])])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.call (<- JR.call l_owner "getClass_0" #[]) "isArray_0" #[]) (do pure (JR.not (<- JR.call l_path "isEmpty_0" #[])))) (do pure (<- JR.callStatic "Character" "isDigit_1" #[(<- JR.call l_path "charAt_1" #[(JV.int 0)])]))) then
        let mut l_index : JV := (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[l_path]))
        if JR.truth (<- JR.cand (<- JR.ge l_index (JV.int 0)) (do pure (<- JR.lt l_index (<- JR.callStatic "Array" "getLength_1" #[l_owner])))) then
            return (<- JR.callStatic "Array" "get_2" #[l_owner, l_index])
        pure ()
    if JR.truth (<- JR.cand (<- JR.cand ((<- JR.cor (<- JR.instanceOf l_owner "ArrayList") (do pure (<- JR.instanceOf l_owner "BasicArrayList")))) (do pure (JR.not (<- JR.call l_path "isEmpty_0" #[])))) (do pure (<- JR.callStatic "Character" "isDigit_1" #[(<- JR.call l_path "charAt_1" #[(JV.int 0)])]))) then
        let mut l_index : JV := (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[l_path]))
        if JR.truth (<- JR.instanceOf l_owner "ArrayList") then
            let mut l_list : JV := l_owner
            return (<- JR.cond (<- JR.lt l_index (<- JR.call l_list "size_0" #[])) (do pure (<- JR.call l_list "get_1" #[l_index])) (do pure (<- JR.getField this "removed")))
        let mut l_list : JV := l_owner
        return (<- JR.cond (<- JR.lt l_index (<- JR.call l_list "size_0" #[])) (do pure (<- JR.call l_list "get_1" #[l_index])) (do pure (<- JR.getField this "removed")))
    if JR.truth (<- JR.instanceOf l_owner "Map") then
        return (<- JR.call (l_owner) "get_1" #[l_path])
    if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "dynamic") "containsKey_1" #[l_owner]) (do pure (<- JR.call (<- JR.call (<- JR.getField this "dynamic") "get_1" #[l_owner]) "containsKey_1" #[l_path]))) then
        return (<- JR.call (<- JR.call (<- JR.getField this "dynamic") "get_1" #[l_owner]) "get_1" #[l_path])
    let mut l_field : JV := (<- JR.call this "field_2" #[l_owner, l_path])
    if JR.truth (<- JR.eq l_field JV.null) then
        if JR.truth (<- JR.instanceOf l_owner "GDVariableNames") then
            let mut l_value : JV := (<- JR.call (l_owner) "getVariableByName_1" #[l_path])
            if JR.truth (<- JR.ne l_value (<- JR.getField (<- JR.callStatic "GDVariableNameUtil" "getInstance_0" #[]) "NOT_FOUND")) then
                return l_value
            pure ()
        return (<- JR.getField this "removed")
    return (<- JR.call l_field "get_1" #[l_owner])


def m_has_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.gt (<- JR.call l_path "indexOf_1" #[(JV.char 46)]) (JV.int 0)) then
        let mut l_dot : JV := (JR.asI (<- JR.call l_path "indexOf_1" #[(JV.char 46)]))
        return (<- JR.cand (<- JR.call this "has_2" #[l_owner, (<- JR.call l_path "substring_2" #[(JV.int 0), l_dot])]) (do pure (<- JR.call this "has_2" #[(<- JR.call this "get_2" #[l_owner, (<- JR.call l_path "substring_2" #[(JV.int 0), l_dot])]), (<- JR.call l_path "substring_1" #[(<- JR.add l_dot (JV.int 1))])])))
    let mut l_value : JV := (<- JR.call this "get_2" #[l_owner, l_path])
    return (<- JR.cand (<- JR.ne l_value (<- JR.getField this "removed")) (do pure (<- JR.ne l_value JV.null)))


def m_convert_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.eq l_type (<- JR.classOf "String")) then
        return (<- JR.call l_value "toString_0" #[])
    if JR.truth (<- JR.instanceOf l_value "Number") then
        let mut l_number : JV := l_value
        if JR.truth (<- JR.eq l_type (<- JR.getStatic "Integer" "TYPE")) then
            return (<- JR.call l_number "intValue_0" #[])
        if JR.truth (<- JR.eq l_type (<- JR.getStatic "Long" "TYPE")) then
            return (<- JR.call l_number "longValue_0" #[])
        if JR.truth (<- JR.eq l_type (<- JR.getStatic "Float" "TYPE")) then
            return (<- JR.call l_number "floatValue_0" #[])
        if JR.truth (<- JR.eq l_type (<- JR.getStatic "Double" "TYPE")) then
            return (<- JR.call l_number "doubleValue_0" #[])
        if JR.truth (<- JR.eq l_type (<- JR.getStatic "Short" "TYPE")) then
            return (<- JR.call l_number "shortValue_0" #[])
        pure ()
    return l_value


def m_set_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.call l_path "isEmpty_0" #[]) then
        return JV.null
    let mut l_dot : JV := (JR.asI (<- JR.call l_path "indexOf_1" #[(JV.char 46)]))
    if JR.truth (<- JR.gt l_dot (JV.int 0)) then
        let mut l_name : JV := (<- JR.call l_path "substring_2" #[(JV.int 0), l_dot])
        if JR.truth (JR.not (<- JR.call this "has_2" #[l_owner, l_name])) then
            let _ := (<- JR.call this "set_3" #[l_owner, l_name, (<- JR.new "HashMap" #[])])
            pure ()
        let _ := (<- JR.call this "set_3" #[(<- JR.call this "get_2" #[l_owner, l_name]), (<- JR.call l_path "substring_1" #[(<- JR.add l_dot (JV.int 1))]), l_value])
        return JV.null
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.call (<- JR.call l_owner "getClass_0" #[]) "isArray_0" #[]) (do pure (<- JR.callStatic "Character" "isDigit_1" #[(<- JR.call l_path "charAt_1" #[(JV.int 0)])]))) (do pure (<- JR.ne l_value (<- JR.getField this "removed")))) then
        let mut l_index : JV := (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[l_path]))
        if JR.truth (<- JR.cand (<- JR.ge l_index (JV.int 0)) (do pure (<- JR.lt l_index (<- JR.callStatic "Array" "getLength_1" #[l_owner])))) then
            let _ := (<- JR.callStatic "Array" "set_3" #[l_owner, l_index, (<- JR.callStatic "GDInstructionVariables" "convert_2" #[(<- JR.call (<- JR.call l_owner "getClass_0" #[]) "getComponentType_0" #[]), l_value])])
            return JV.null
        pure ()
    if JR.truth (<- JR.instanceOf l_owner "Map") then
        let mut l_values : JV := l_owner
        if JR.truth (<- JR.eq l_value (<- JR.getField this "removed")) then
            let _ := (<- JR.call l_values "remove_1" #[l_path])
            pure ()
        else
            let _ := (<- JR.call l_values "put_2" #[l_path, l_value])
            pure ()
        return JV.null
    let mut l_field : JV := (<- JR.call this "field_2" #[l_owner, l_path])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.eq l_field JV.null) (do pure (<- JR.ne l_value (<- JR.getField this "removed")))) (do pure (<- JR.instanceOf l_owner "GDVariableNames"))) (do pure (<- JR.call (l_owner) "setVariableByName_2" #[l_path, l_value]))) then
        return JV.null
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ne l_field JV.null) (do pure (<- JR.ne l_value (<- JR.getField this "removed")))) (do pure (JR.not (<- JR.callStatic "Modifier" "isFinal_1" #[(<- JR.call l_field "getModifiers_0" #[])])))) (do pure ((<- JR.cor (JR.not (<- JR.call (<- JR.call l_field "getType_0" #[]) "isPrimitive_0" #[])) (do pure (JR.not ((<- JR.instanceOf l_value "String")))))))) (do pure ((<- JR.cor (JR.not (<- JR.call (<- JR.call l_value "getClass_0" #[]) "isArray_0" #[])) (do pure (<- JR.call (<- JR.call l_field "getType_0" #[]) "isAssignableFrom_1" #[(<- JR.call l_value "getClass_0" #[])])))))) then
        let _ := (<- JR.call l_field "set_2" #[l_owner, (<- JR.callStatic "GDInstructionVariables" "convert_2" #[(<- JR.call l_field "getType_0" #[]), l_value])])
        if JR.truth (<- JR.call (<- JR.getField this "dynamic") "containsKey_1" #[l_owner]) then
            let _ := (<- JR.call (<- JR.call (<- JR.getField this "dynamic") "get_1" #[l_owner]) "remove_1" #[l_path])
            pure ()
        pure ()
    else
        let _ := (<- JR.call this "putDynamic_3" #[l_owner, l_path, l_value])
        pure ()
    pure JV.null


def m_putDynamic_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.arg jargs 2)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "dynamic") "containsKey_1" #[l_owner])) then
        let _ := (<- JR.call (<- JR.getField this "dynamic") "put_2" #[l_owner, (<- JR.new "HashMap" #[])])
        pure ()
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "dynamic") "get_1" #[l_owner]) "put_2" #[l_path, l_value])
    pure JV.null


def m_appendAll_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_source : JV := (JR.arg jargs 1)
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_array : JV := (<- JR.call this "get_2" #[l_owner, l_source])
    let mut l_target : JV := (<- JR.call this "get_2" #[l_owner, l_name])
    if JR.truth (<- JR.cand (<- JR.instanceOf l_array "Object") (do pure (<- JR.instanceOf l_target "Object"))) then
        let mut l_rows : JV := l_array
        let mut l_previous : JV := l_target
        let mut l_joined : JV := (<- JR.newArray "L" 2 #[(<- JR.add (<- JR.alen l_previous) (<- JR.alen l_rows))])
        let _ := (<- JR.callStatic "System" "arraycopy_5" #[l_previous, (JV.int 0), l_joined, (JV.int 0), (<- JR.alen l_previous)])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_rows))) then break
                JR.aset l_joined (<- JR.add (<- JR.alen l_previous) l_index) (<- JR.callStatic "Arrays" "copyOf_2" #[(<- JR.aget l_rows l_index), (<- JR.alen (<- JR.aget l_rows l_index))])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call this "set_3" #[l_owner, l_name, l_joined])
        return JV.null
    let mut l_start : JV := (JR.asI (<- JR.callStatic "Array" "getLength_1" #[l_target]))
    let mut l_size : JV := (JR.asI (<- JR.callStatic "Array" "getLength_1" #[l_array]))
    let mut l_result : JV := (<- JR.callStatic "Array" "newInstance_2" #[(<- JR.call (<- JR.call l_target "getClass_0" #[]) "getComponentType_0" #[]), (<- JR.add l_start l_size)])
    let _ := (<- JR.callStatic "System" "arraycopy_5" #[l_target, (JV.int 0), l_result, (JV.int 0), l_start])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_value : JV := (<- JR.callStatic "Array" "get_2" #[l_array, l_i])
            if JR.truth (<- JR.instanceOf l_value "Object") then
                let _ := (<- JR.callStatic "Array" "set_3" #[l_result, (<- JR.add l_start l_i), (<- JR.callStatic "Arrays" "copyOf_2" #[l_value, (<- JR.alen (l_value))])])
                pure ()
            else
                let _ := (<- JR.callStatic "Array" "set_3" #[l_result, (<- JR.add l_start l_i), l_value])
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    let _ := (<- JR.call this "set_3" #[l_owner, l_name, l_result])
    pure JV.null


def m_reorder_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_shuffle : JV := (JR.arg jargs 2)
    let mut l_array : JV := (<- JR.call this "get_2" #[l_owner, l_name])
    if true then
        let mut l_i : JV := (JR.asI (<- JR.sub (<- JR.callStatic "Array" "getLength_1" #[l_array]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.gt l_i (JV.int 0))) then break
            if JR.truth l_shuffle then
                let mut l_pick : JV := (JR.asI (JR.toI ((<- JR.mul (<- JR.callStatic "Math" "random_0" #[]) (JR.toD ((<- JR.add l_i (JV.int 1))))))))
                let mut l_value : JV := (<- JR.callStatic "Array" "get_2" #[l_array, l_i])
                let _ := (<- JR.callStatic "Array" "set_3" #[l_array, l_i, (<- JR.callStatic "Array" "get_2" #[l_array, l_pick])])
                let _ := (<- JR.callStatic "Array" "set_3" #[l_array, l_pick, l_value])
                pure ()
            else
                let mut l_minimum : JV := (JR.asI l_i)
                if true then
                    let mut l_j : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_j l_i)) then break
                        if JR.truth (<- JR.lt (<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.call (<- JR.callStatic "Array" "get_2" #[l_array, l_j]) "toString_0" #[])]) (<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.call (<- JR.callStatic "Array" "get_2" #[l_array, l_minimum]) "toString_0" #[])])) then
                            l_minimum := (JR.asI l_j)
                            pure ()
                        l_j := (JR.inc l_j)
                        pure ()
                    pure ()
                let mut l_value : JV := (<- JR.callStatic "Array" "get_2" #[l_array, l_i])
                let _ := (<- JR.callStatic "Array" "set_3" #[l_array, l_i, (<- JR.callStatic "Array" "get_2" #[l_array, l_minimum])])
                let _ := (<- JR.callStatic "Array" "set_3" #[l_array, l_minimum, l_value])
                pure ()
            l_i := (JR.dec l_i)
            pure ()
        pure ()
    pure JV.null


def m_pushString_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.arg jargs 2)
    let mut l_current : JV := (<- JR.call this "get_2" #[l_owner, l_path])
    let mut l_size : JV := (JR.asI (<- JR.cond (<- JR.cand (<- JR.ne l_current JV.null) (do pure (<- JR.call (<- JR.call l_current "getClass_0" #[]) "isArray_0" #[]))) (do pure (<- JR.callStatic "Array" "getLength_1" #[l_current])) (do pure (JV.int 0))))
    let mut l_result : JV := (<- JR.newArray "L" 1 #[(<- JR.add l_size (JV.int 1))])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            JR.aset l_result l_index (<- JR.callStatic "String" "valueOf_1" #[(<- JR.callStatic "Array" "get_2" #[l_current, l_index])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.aset l_result l_size l_value
    let _ := (<- JR.call this "set_3" #[l_owner, l_path, l_result])
    pure JV.null


def m_removeChild_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    let mut l_child : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.call this "has_2" #[l_owner, l_path]) then
        let _ := (<- JR.call this "set_3" #[(<- JR.call this "get_2" #[l_owner, l_path]), l_child, (<- JR.getField this "removed")])
        pure ()
    pure JV.null


def m_childKeys_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call this "has_2" #[l_owner, l_path])) then
        return (<- JR.newArray "L" 1 #[(JV.int 0)])
    let mut l_value : JV := (<- JR.call this "get_2" #[l_owner, l_path])
    if JR.truth (<- JR.instanceOf l_value "Map") then
        let mut l_names : JV := (<- JR.new "ArrayList" #[])
        for jeach1 in (<- JR.elements (<- JR.call (l_value) "keySet_0" #[])) do
            let mut l_key : JV := jeach1
            let _ := (<- JR.call l_names "add_1" #[(<- JR.callStatic "String" "valueOf_1" #[l_key])])
            pure ()
        return (<- JR.call l_names "toArray_1" #[(<- JR.newArray "L" 1 #[(JV.int 0)])])
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.call (<- JR.call l_value "getClass_0" #[]) "isArray_0" #[]) (do pure (<- JR.instanceOf l_value "ArrayList"))) (do pure (<- JR.instanceOf l_value "BasicArrayList"))) then
        let mut l_indices : JV := (<- JR.newArray "L" 1 #[(<- JR.call this "count_2" #[l_owner, l_path])])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_indices))) then break
                JR.aset l_indices l_index (<- JR.callStatic "Integer" "toString_1" #[l_index])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_indices
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.instanceOf l_value "String") (do pure (<- JR.instanceOf l_value "Boolean"))) (do pure (<- JR.instanceOf l_value "Number"))) then
        return (<- JR.newArray "L" 1 #[(JV.int 0)])
    let mut l_names : JV := (<- JR.new "ArrayList" #[])
    for jeach2 in (<- JR.elements (<- JR.call (<- JR.call l_value "getClass_0" #[]) "getFields_0" #[])) do
        let mut l_field : JV := jeach2
        if JR.truth (JR.not (<- JR.callStatic "Modifier" "isStatic_1" #[(<- JR.call l_field "getModifiers_0" #[])])) then
            let _ := (<- JR.call l_names "add_1" #[(<- JR.call l_field "getName_0" #[])])
            pure ()
        pure ()
    return (<- JR.call this "structureKeys_2" #[l_value, (<- JR.call l_names "toArray_1" #[(<- JR.newArray "L" 1 #[(JV.int 0)])])])


def m_structureKeys_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_structure : JV := (JR.arg jargs 0)
    let mut l_declared : JV := (JR.arg jargs 1)
    let mut l_names : JV := (<- JR.new "ArrayList" #[])
    for jeach3 in (<- JR.elements l_declared) do
        let mut l_name : JV := jeach3
        if JR.truth (<- JR.call this "has_2" #[l_structure, l_name]) then
            let _ := (<- JR.call l_names "add_1" #[l_name])
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getField this "dynamic") "containsKey_1" #[l_structure]) then
        for jeach4 in (<- JR.elements (<- JR.call (<- JR.call (<- JR.getField this "dynamic") "get_1" #[l_structure]) "keySet_0" #[])) do
            let mut l_name : JV := jeach4
            if JR.truth (<- JR.cand (JR.not (<- JR.call l_names "contains_1" #[l_name])) (do pure (<- JR.call this "has_2" #[l_structure, l_name]))) then
                let _ := (<- JR.call l_names "add_1" #[l_name])
                pure ()
            pure ()
        pure ()
    return (<- JR.call l_names "toArray_1" #[(<- JR.newArray "L" 1 #[(JV.int 0)])])


def m_count_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.call this "has_2" #[l_owner, l_name])) then
        return (JR.asI (JV.int 0))
    let mut l_value : JV := (<- JR.call this "get_2" #[l_owner, l_name])
    if JR.truth (<- JR.call (<- JR.call l_value "getClass_0" #[]) "isArray_0" #[]) then
        return (JR.asI (<- JR.callStatic "Array" "getLength_1" #[l_value]))
    if JR.truth (<- JR.instanceOf l_value "Map") then
        return (JR.asI (<- JR.call (l_value) "size_0" #[]))
    if JR.truth (<- JR.instanceOf l_value "ArrayList") then
        return (JR.asI (<- JR.call (l_value) "size_0" #[]))
    if JR.truth (<- JR.instanceOf l_value "BasicArrayList") then
        return (JR.asI (<- JR.call (l_value) "size_0" #[]))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.instanceOf l_value "Number") (do pure (<- JR.instanceOf l_value "String"))) (do pure (<- JR.instanceOf l_value "Boolean"))) then
        return (JR.asI (JV.int 0))
    let mut l_count : JV := (JR.asI (JV.int 0))
    for jeach5 in (<- JR.elements (<- JR.call (<- JR.call l_value "getClass_0" #[]) "getDeclaredFields_0" #[])) do
        let mut l_field : JV := jeach5
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.callStatic "Modifier" "isPublic_1" #[(<- JR.call l_field "getModifiers_0" #[])]) (do pure (JR.not (<- JR.callStatic "Modifier" "isStatic_1" #[(<- JR.call l_field "getModifiers_0" #[])])))) (do pure (<- JR.call this "has_2" #[l_value, (<- JR.call l_field "getName_0" #[])]))) then
            l_count := (JR.inc l_count)
            pure ()
        pure ()
    return (JR.asI l_count)


def m_removeAt_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (JR.not (<- JR.call this "has_2" #[l_owner, l_path])) then
        return JV.null
    let mut l_current : JV := (<- JR.call this "get_2" #[l_owner, l_path])
    if JR.truth (<- JR.cand (<- JR.cand (JR.not (<- JR.call (<- JR.call l_current "getClass_0" #[]) "isArray_0" #[])) (do pure (JR.not ((<- JR.instanceOf l_current "BasicArrayList"))))) (do pure (JR.not ((<- JR.instanceOf l_current "ArrayList"))))) then
        return JV.null
    let mut l_size : JV := (JR.asI (<- JR.call this "count_2" #[l_owner, l_path]))
    let mut l_position : JV := (JR.asI (<- JR.cond (<- JR.lt l_index (JV.int 0)) (do pure (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.add l_size l_index)])) (do pure l_index)))
    if JR.truth (<- JR.ge l_position l_size) then
        return JV.null
    if JR.truth (<- JR.instanceOf l_current "ArrayList") then
        let _ := (<- JR.call (l_current) "remove_1" #[l_position])
        return JV.null
    let _ := (<- JR.call this "resize_5" #[l_owner, l_path, l_position, (JV.int 0), (JV.bool false)])
    pure JV.null


def m_resize_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    let mut l_number : JV := (JR.asD (JR.arg jargs 3))
    let mut l_push : JV := (JR.arg jargs 4)
    if JR.truth (JR.not (<- JR.call this "has_2" #[l_owner, l_name])) then
        if JR.truth l_push then
            let _ := (<- JR.call this "set_3" #[l_owner, l_name, (<- JR.arrayOf "D" #[l_number])])
            pure ()
        return JV.null
    let mut l_array : JV := (<- JR.call this "get_2" #[l_owner, l_name])
    let mut l_size : JV := (JR.asI (<- JR.call this "count_2" #[l_owner, l_name]))
    if JR.truth (<- JR.cand (JR.not l_push) (do pure ((<- JR.cor (<- JR.lt l_index (JV.int 0)) (do pure (<- JR.ge l_index l_size)))))) then
        return JV.null
    if JR.truth (<- JR.instanceOf l_array "BasicArrayList") then
        let mut l_list : JV := l_array
        if JR.truth l_push then
            let _ := (<- JR.call l_list "add_1" #[(<- JR.callStatic "Double" "valueOf_1" #[l_number])])
            pure ()
        else
            let _ := (<- JR.call l_list "remove_1" #[l_index])
            pure ()
        return JV.null
    let mut l_type : JV := (<- JR.call (<- JR.call l_array "getClass_0" #[]) "getComponentType_0" #[])
    if JR.truth (<- JR.eq l_type JV.null) then
        throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Expected array ") l_name)])
    let mut l_result : JV := (<- JR.callStatic "Array" "newInstance_2" #[l_type, (<- JR.cond l_push (do pure (<- JR.add l_size (JV.int 1))) (do pure (<- JR.sub l_size (JV.int 1))))])
    if JR.truth l_push then
        let _ := (<- JR.callStatic "System" "arraycopy_5" #[l_array, (JV.int 0), l_result, (JV.int 0), l_size])
        let _ := (<- JR.callStatic "Array" "set_3" #[l_result, l_size, (<- JR.callStatic "GDInstructionVariables" "convert_2" #[l_type, l_number])])
        pure ()
    else
        let _ := (<- JR.callStatic "System" "arraycopy_5" #[l_array, (JV.int 0), l_result, (JV.int 0), l_index])
        let _ := (<- JR.callStatic "System" "arraycopy_5" #[l_array, (<- JR.add l_index (JV.int 1)), l_result, l_index, (<- JR.sub (<- JR.sub l_size l_index) (JV.int 1))])
        pure ()
    let _ := (<- JR.call this "set_3" #[l_owner, l_name, l_result])
    pure JV.null


def m_collect_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    let mut l_layers : JV := (JR.arg jargs 2)
    let mut l_list : JV := (<- JR.concat l_anyType (JV.str "GDGameLayerList"))
    if JR.truth (<- JR.call this "has_2" #[l_owner, l_list]) then
        let _ := (<- JR.call this "collectList_2" #[(<- JR.call this "get_2" #[l_owner, l_list]), l_layers])
        pure ()
    else
        if JR.truth (<- JR.call this "has_2" #[l_owner, (<- JR.concat l_list (JV.str "OfList"))]) then
            let _ := (<- JR.call this "collectList_2" #[(<- JR.call this "get_2" #[l_owner, (<- JR.concat l_list (JV.str "OfList"))]), l_layers])
            pure ()
        else
            if JR.truth (<- JR.instanceOf l_owner "GDSceneGlobals") then
                let mut l_state : JV := (<- JR.getField (l_owner) "instructions")
                if JR.truth (<- JR.call (<- JR.getField l_state "layerListMap") "containsKey_1" #[l_anyType]) then
                    let _ := (<- JR.call this "collectList_2" #[(<- JR.call (<- JR.getField l_state "layerListMap") "get_1" #[l_anyType]), l_layers])
                    pure ()
                pure ()
    pure JV.null


def m_collectList_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    let mut l_layers : JV := (JR.arg jargs 1)
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_list "size_0" #[]))) then break
            let mut l_element : JV := (<- JR.call l_list "get_1" #[l_index])
            if JR.truth (<- JR.instanceOf l_element "GDGameLayer") then
                let _ := (<- JR.call l_layers "add_1" #[l_element])
                pure ()
            else
                if JR.truth (<- JR.instanceOf l_element "BasicArrayList") then
                    let _ := (<- JR.call this "collectList_2" #[l_element, l_layers])
                    pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDInstructionVariables",
    javaName := "org.allbinary.game.canvas.GDInstructionVariables",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("dynamic", JV.null), ("fields", JV.null), ("removed", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("field_2", #["Any", "String"], false, m_field_2), 
        ("get_2", #["Any", "String"], false, m_get_2), 
        ("has_2", #["Any", "String"], false, m_has_2), 
        ("convert_2", #["Class", "Any"], true, m_convert_2), 
        ("set_3", #["Any", "String", "Any"], false, m_set_3), 
        ("putDynamic_3", #["Any", "String", "Any"], false, m_putDynamic_3), 
        ("appendAll_3", #["Any", "String", "String"], false, m_appendAll_3), 
        ("reorder_3", #["Any", "String", "boolean"], false, m_reorder_3), 
        ("pushString_3", #["Any", "String", "String"], false, m_pushString_3), 
        ("removeChild_3", #["Any", "String", "String"], false, m_removeChild_3), 
        ("childKeys_2", #["Any", "String"], false, m_childKeys_2), 
        ("structureKeys_2", #["Any", "StringArr"], false, m_structureKeys_2), 
        ("count_2", #["Any", "String"], false, m_count_2), 
        ("removeAt_3", #["Any", "String", "int"], false, m_removeAt_3), 
        ("resize_5", #["Any", "String", "int", "double", "boolean"], false, m_resize_5), 
        ("collect_3", #["Any", "String", "ArrayList"], false, m_collect_3), 
        ("collectList_2", #["BasicArrayList", "ArrayList"], false, m_collectList_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionVariables


