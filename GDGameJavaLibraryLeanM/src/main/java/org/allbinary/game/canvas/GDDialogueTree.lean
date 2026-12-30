-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDDialogueTree

def jfields (this : JV) : JM JV := do
    JR.setField this "branches" (<- JR.new "HashMap" #[])
    JR.setField this "visited" (<- JR.new "HashSet" #[])
    JR.setField this "flags" (<- JR.new "HashMap" #[])
    JR.setField this "lines" (<- JR.new "ArrayList" #[])
    JR.setField this "choices" (<- JR.new "ArrayList" #[])
    JR.setField this "destinations" (<- JR.new "ArrayList" #[])
    JR.setField this "enabled" (<- JR.new "ArrayList" #[])
    JR.setField this "offsets" (<- JR.new "ArrayList" #[])
    JR.setField this "directives" (<- JR.new "ArrayList" #[])
    JR.setField this "commands" (<- JR.new "HashMap" #[])
    JR.setField this "kind" (JV.str "")
    JR.setField this "line" (JV.str "")
    JR.setField this "command" (JV.str "")
    JR.setField this "parameters" (JV.str "")
    JR.setField this "changed" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "called" (JR.asJ (JR.toJ (JV.int (-1))))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDDialogueTree" "RESOURCES" (<- JR.new "HashMap" #[])
    pure JV.null


def m_register_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_chunks : JV := (JR.arg jargs 1)
    let mut l_count : JV := (JR.asI (JV.int 0))
    for jeach0 in (<- JR.elements l_chunks) do
        let mut l_chunk : JV := jeach0
        if JR.truth (<- JR.ne ((<- JR.band (<- JR.call l_chunk "length_0" #[]) (JV.int 1))) (JV.int 0)) then
            throw (<- JR.new "IOException" #[(JV.str "Incomplete dialogue data")])
        l_count := (JR.castLike l_count (<- JR.add l_count (<- JR.div (<- JR.call l_chunk "length_0" #[]) (JV.int 2))))
        pure ()
    let mut l_bytes : JV := (<- JR.newArray "B" 1 #[l_count])
    let mut l_index : JV := (JR.asI (JV.int 0))
    for jeach1 in (<- JR.elements l_chunks) do
        let mut l_chunk : JV := jeach1
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.call l_chunk "length_0" #[]))) then break
                let mut l_high : JV := (JR.asI (<- JR.call (<- JR.getStatic "GDDialogueTree" "HEX") "indexOf_1" #[(<- JR.call l_chunk "charAt_1" #[l_i])]))
                let mut l_low : JV := (JR.asI (<- JR.call (<- JR.getStatic "GDDialogueTree" "HEX") "indexOf_1" #[(<- JR.call l_chunk "charAt_1" #[(<- JR.add l_i (JV.int 1))])]))
                if JR.truth (<- JR.cor (<- JR.lt l_high (JV.int 0)) (do pure (<- JR.lt l_low (JV.int 0)))) then
                    throw (<- JR.new "IOException" #[(JV.str "Invalid dialogue data")])
                let jtemp1 : JV := l_index
                l_index := (JR.inc jtemp1)
                JR.aset l_bytes jtemp1 (JR.asB (JR.toB ((<- JR.bor ((<- JR.shl l_high (JV.int 4))) l_low))))
                l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 2)))
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getStatic "GDDialogueTree" "RESOURCES") "put_2" #[l_name, (<- JR.new "String" #[l_bytes, (JV.str "UTF-8")])])
    pure JV.null


def m_load_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call l_file "isEmpty_0" #[]) (do pure (<- JR.call l_file "contains_1" #[(JV.str "..")]))) (do pure (<- JR.call l_file "contains_1" #[(JV.str ":")]))) (do pure (<- JR.call l_file "contains_1" #[(JV.str "/")]))) (do pure (<- JR.call l_file "contains_1" #[(JV.str "\\")]))) then
        throw (<- JR.new "IOException" #[(JV.str "Expected a local dialogue resource")])
    if JR.truth (JR.not (<- JR.call (<- JR.getStatic "GDDialogueTree" "RESOURCES") "containsKey_1" #[l_file])) then
        throw (<- JR.new "IOException" #[(<- JR.concat (JV.str "Missing dialogue file ") l_file)])
    let _ := (<- JR.call this "read_1" #[(<- JR.call (<- JR.getStatic "GDDialogueTree" "RESOURCES") "get_1" #[l_file])])
    pure JV.null


def m_read_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_tree : JV := (<- JR.new "JSONArray" #[l_data])
    let _ := (<- JR.call (<- JR.getField this "branches") "clear_0" #[])
    JR.setField this "kind" (JV.str "")
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_tree "length_0" #[]))) then break
            let mut l_node : JV := (<- JR.call l_tree "getJSONObject_1" #[l_i])
            let _ := (<- JR.call (<- JR.getField this "branches") "put_2" #[(<- JR.call (<- JR.call l_node "getString_1" #[(JV.str "title")]) "trim_0" #[]), (<- JR.call l_node "getString_1" #[(JV.str "body")])])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_condition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_text : JV := (JR.arg jargs 0)
    let mut l_and : JV := (JR.asI (<- JR.call l_text "indexOf_1" #[(JV.str " and ")]))
    if JR.truth (<- JR.ge l_and (JV.int 0)) then
        return (<- JR.cand (<- JR.call this "condition_1" #[(<- JR.call l_text "substring_2" #[(JV.int 0), l_and])]) (do pure (<- JR.call this "condition_1" #[(<- JR.call l_text "substring_1" #[(<- JR.add l_and (JV.int 5))])])))
    let mut l_eq : JV := (JR.asI (<- JR.call l_text "indexOf_1" #[(JV.str "==")]))
    let mut l_key : JV := (<- JR.call (<- JR.call ((<- JR.cond (<- JR.lt l_eq (JV.int 0)) (do pure l_text) (do pure (<- JR.call l_text "substring_2" #[(JV.int 0), l_eq])))) "replace_2" #[(JV.str "$"), (JV.str "")]) "trim_0" #[])
    let mut l_expected : JV := (<- JR.cor (<- JR.lt l_eq (JV.int 0)) (do pure (<- JR.call (JV.str "true") "equalsIgnoreCase_1" #[(<- JR.call (<- JR.call l_text "substring_1" #[(<- JR.add l_eq (JV.int 2))]) "trim_0" #[])])))
    return (<- JR.eq (<- (do let jmap := (<- JR.getField this "flags"); let ja : Array JV := #[l_key, (JV.bool false)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)) l_expected)


def m_active_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cor (<- JR.call (<- JR.getField this "enabled") "isEmpty_0" #[]) (do pure (<- JR.call (<- JR.getField this "enabled") "get_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "enabled") "size_0" #[]) (JV.int 1))])))


def m_start_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_title : JV := (JR.arg jargs 0)
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 1))
    JR.setField this "kind" (JV.str "")
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "branches") "containsKey_1" #[l_title])) then
        return JV.null
    let _ := (<- JR.call (<- JR.getField this "visited") "add_1" #[l_title])
    let _ := (<- JR.call (<- JR.getField this "lines") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "enabled") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "choices") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "destinations") "clear_0" #[])
    JR.setField this "cursor" (JR.asI (JV.int 0))
    JR.setField this "waitUntil" (JR.asJ (JV.long 0))
    JR.setField this "line" (JV.str "")
    JR.setField this "visible" (JR.asI (JV.int 0))
    let mut l_body : JV := (<- JR.call (<- JR.getField this "branches") "get_1" #[l_title])
    if true then
        let mut l_at : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_at (<- JR.call l_body "length_0" #[]))) then break
            let mut l_end : JV := (JR.asI (<- JR.call l_body "indexOf_2" #[(JV.char 10), l_at]))
            let mut l_line : JV := (<- JR.call (<- JR.call l_body "substring_2" #[l_at, (<- JR.cond (<- JR.lt l_end (JV.int 0)) (do pure (<- JR.call l_body "length_0" #[])) (do pure l_end))]) "trim_0" #[])
            if JR.truth (JR.not (<- JR.call l_line "isEmpty_0" #[])) then
                let _ := (<- JR.call (<- JR.getField this "lines") "add_1" #[l_line])
                pure ()
            l_at := (JR.asI (<- JR.cond (<- JR.lt l_end (JV.int 0)) (do pure (<- JR.call l_body "length_0" #[])) (do pure (<- JR.add l_end (JV.int 1)))))
            pure ()
        pure ()
    let _ := (<- JR.call this "next_1" #[l_frame])
    pure JV.null


def m_command_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_token : JV := (JR.arg jargs 0)
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 1))
    let mut l_space : JV := (JR.asI (<- JR.call l_token "indexOf_1" #[(JV.char 32)]))
    let mut l_name : JV := (<- JR.cond (<- JR.lt l_space (JV.int 0)) (do pure l_token) (do pure (<- JR.call l_token "substring_2" #[(JV.int 0), l_space])))
    let mut l_arguments : JV := (<- JR.cond (<- JR.lt l_space (JV.int 0)) (do pure (JV.str "")) (do pure (<- JR.call (<- JR.call l_token "substring_1" #[(<- JR.add l_space (JV.int 1))]) "trim_0" #[])))
    if JR.truth (<- JR.call (JV.str "if") "equals_1" #[l_name]) then
        let _ := (<- JR.call (<- JR.getField this "enabled") "add_1" #[(<- JR.cand (<- JR.call this "active_0" #[]) (do pure (<- JR.call this "condition_1" #[l_arguments])))])
        pure ()
    else
        if JR.truth (<- JR.cand (<- JR.call (JV.str "else") "equals_1" #[l_name]) (do pure (JR.not (<- JR.call (<- JR.getField this "enabled") "isEmpty_0" #[])))) then
            let mut l_prior : JV := (<- JR.call (<- JR.getField this "enabled") "remove_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "enabled") "size_0" #[]) (JV.int 1))])
            let _ := (<- JR.call (<- JR.getField this "enabled") "add_1" #[(<- JR.cand (<- JR.call this "active_0" #[]) (do pure (JR.not l_prior)))])
            pure ()
        else
            if JR.truth (<- JR.cand (<- JR.call (JV.str "endif") "equals_1" #[l_name]) (do pure (JR.not (<- JR.call (<- JR.getField this "enabled") "isEmpty_0" #[])))) then
                let _ := (<- JR.call (<- JR.getField this "enabled") "remove_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "enabled") "size_0" #[]) (JV.int 1))])
                pure ()
            else
                if JR.truth (<- JR.call this "active_0" #[]) then
                    let mut l_separator : JV := (JR.asI (<- JR.call l_arguments "indexOf_1" #[(JV.str " to ")]))
                    if JR.truth (<- JR.cand (<- JR.call (JV.str "set") "equals_1" #[l_name]) (do pure (<- JR.gt l_separator (JV.int 0)))) then
                        let _ := (<- JR.call (<- JR.getField this "flags") "put_2" #[(<- JR.call (<- JR.call (<- JR.call l_arguments "substring_2" #[(JV.int 0), l_separator]) "replace_2" #[(JV.str "$"), (JV.str "")]) "trim_0" #[]), (<- JR.callStatic "Boolean" "valueOf_1" #[(<- JR.call (<- JR.call l_arguments "substring_1" #[(<- JR.add l_separator (JV.int 4))]) "trim_0" #[])])])
                        pure ()
                    else
                        if JR.truth (<- JR.call (JV.str "wait") "equals_1" #[l_name]) then
                            JR.setField this "waitUntil" (JR.asJ (<- JR.add (<- JR.callStatic "System" "currentTimeMillis_0" #[]) (<- JR.callStatic "Integer" "parseInt_1" #[l_arguments])))
                            pure ()
                        else
                            if JR.truth (<- JR.ne (<- JR.getField this "called") l_frame) then
                                let _ := (<- JR.call (<- JR.getField this "commands") "clear_0" #[])
                                pure ()
                            let _ := (<- JR.call (<- JR.getField this "commands") "put_2" #[l_name, l_arguments])
                            JR.setField this "command" l_name
                            JR.setField this "parameters" l_arguments
                            JR.setField this "called" (JR.asJ l_frame)
                            pure ()
                    pure ()
    pure JV.null


def m_next_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    JR.setField this "kind" (JV.str "")
    let _ := (<- JR.call (<- JR.getField this "choices") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "destinations") "clear_0" #[])
    repeat
        if !(JR.truth (<- JR.lt (<- JR.getField this "cursor") (<- JR.call (<- JR.getField this "lines") "size_0" #[]))) then break
        let jtemp10 : JV := (<- JR.getField this "cursor")
        JR.setField this "cursor" (JR.inc jtemp10)
        let mut l_value : JV := (<- JR.call (<- JR.getField this "lines") "get_1" #[jtemp10])
        repeat
            if !(JR.truth (<- JR.cand (<- JR.call l_value "startsWith_1" #[(JV.str "<<")]) (do pure (<- JR.call l_value "contains_1" #[(JV.str ">>")])))) then break
            let mut l_end : JV := (JR.asI (<- JR.call l_value "indexOf_1" #[(JV.str ">>")]))
            let _ := (<- JR.call this "command_2" #[(<- JR.call (<- JR.call l_value "substring_2" #[(JV.int 2), l_end]) "trim_0" #[]), l_frame])
            l_value := (<- JR.call (<- JR.call l_value "substring_1" #[(<- JR.add l_end (JV.int 2))]) "trim_0" #[])
            pure ()
        if JR.truth (<- JR.cor (JR.not (<- JR.call this "active_0" #[])) (do pure (<- JR.call l_value "isEmpty_0" #[]))) then
            continue
        let mut l_option : JV := (JR.asI (<- JR.call l_value "indexOf_1" #[(JV.str "[[")]))
        if JR.truth (<- JR.gt l_option (JV.int 0)) then
            let _ := (<- JR.call (<- JR.getField this "lines") "add_2" #[(<- JR.getField this "cursor"), (<- JR.call l_value "substring_1" #[l_option])])
            l_value := (<- JR.call (<- JR.call l_value "substring_2" #[(JV.int 0), l_option]) "trim_0" #[])
            pure ()
        if JR.truth (<- JR.cand (<- JR.call l_value "startsWith_1" #[(JV.str "[[")]) (do pure (<- JR.call l_value "contains_1" #[(JV.str "]]")]))) then
            repeat
                if !(JR.truth (<- JR.cand (<- JR.call l_value "startsWith_1" #[(JV.str "[[")]) (do pure (<- JR.call l_value "contains_1" #[(JV.str "]]")])))) then break
                let mut l_close : JV := (JR.asI (<- JR.call l_value "indexOf_1" #[(JV.str "]]")]))
                let mut l_item : JV := (<- JR.call (<- JR.call l_value "substring_2" #[(JV.int 2), l_close]) "trim_0" #[])
                let mut l_bar : JV := (JR.asI (<- JR.call l_item "indexOf_1" #[(JV.char 124)]))
                let _ := (<- JR.call (<- JR.getField this "choices") "add_1" #[(<- JR.cond (<- JR.lt l_bar (JV.int 0)) (do pure l_item) (do pure (<- JR.call (<- JR.call l_item "substring_2" #[(JV.int 0), l_bar]) "trim_0" #[])))])
                let _ := (<- JR.call (<- JR.getField this "destinations") "add_1" #[(<- JR.call (<- JR.call l_item "substring_1" #[(<- JR.add l_bar (JV.int 1))]) "trim_0" #[])])
                l_value := (<- JR.call (<- JR.call l_value "substring_1" #[(<- JR.add l_close (JV.int 2))]) "trim_0" #[])
                pure ()
            if JR.truth (<- JR.cand (<- JR.lt (<- JR.getField this "cursor") (<- JR.call (<- JR.getField this "lines") "size_0" #[])) (do pure (<- JR.call (<- JR.call (<- JR.getField this "lines") "get_1" #[(<- JR.getField this "cursor")]) "startsWith_1" #[(JV.str "[[")]))) then
                continue
            JR.setField this "kind" (JV.str "options")
            JR.setField this "selected" (JR.asI (JV.int 0))
            JR.setField this "changed" (JR.asJ l_frame)
            return JV.null
        JR.setField this "kind" (JV.str "text")
        let _ := (<- JR.call (<- JR.getField this "offsets") "clear_0" #[])
        let _ := (<- JR.call (<- JR.getField this "directives") "clear_0" #[])
        JR.setField this "nextDirective" (JR.asI (JV.int 0))
        let mut l_content : JV := (<- JR.new "StringBuilder" #[])
        let mut l_start : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_start (<- JR.call l_value "length_0" #[]))) then break
            let mut l_open : JV := (JR.asI (<- JR.call l_value "indexOf_2" #[(JV.str "<<"), l_start]))
            let mut l_close : JV := (JR.asI (<- JR.cond (<- JR.lt l_open (JV.int 0)) (do pure (JV.int (-1))) (do pure (<- JR.call l_value "indexOf_2" #[(JV.str ">>"), (<- JR.add l_open (JV.int 2))]))))
            if JR.truth (<- JR.lt l_close (JV.int 0)) then
                let _ := (<- JR.call l_content "append_1" #[(<- JR.call l_value "substring_1" #[l_start])])
                break
            let _ := (<- JR.call l_content "append_1" #[(<- JR.call l_value "substring_2" #[l_start, l_open])])
            let _ := (<- JR.call (<- JR.getField this "offsets") "add_1" #[(<- JR.call l_content "length_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "directives") "add_1" #[(<- JR.call (<- JR.call l_value "substring_2" #[(<- JR.add l_open (JV.int 2)), l_close]) "trim_0" #[])])
            l_start := (JR.asI (<- JR.add l_close (JV.int 2)))
            pure ()
        JR.setField this "line" (<- JR.call l_content "toString_0" #[])
        JR.setField this "visible" (JR.asI (JV.int 0))
        return JV.null
    pure JV.null


def m_optionCount_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "choices") "size_0" #[]))


def m_option_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.cond (<- JR.cand (<- JR.ge l_index (JV.int 0)) (do pure (<- JR.lt l_index (<- JR.call (<- JR.getField this "choices") "size_0" #[])))) (do pure (<- JR.call (<- JR.getField this "choices") "get_1" #[l_index])) (do pure (JV.str "")))


def m_expression_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_function : JV := (JR.arg jargs 0)
    let mut l_argument : JV := (JR.arg jargs 1)
    if true then
        let jsw0 : JV := l_function
        let mut jfall0 := false
        let mut l_parts : JV := JV.null
        let mut l_index : JV := JV.null
        let mut l_text : JV := JV.null
        repeat
            if jfall0 || JR.caseOf jsw0 #[(JV.str "LineText")] then
                jfall0 := true
                return (<- JR.getField this "line")
            if jfall0 || JR.caseOf jsw0 #[(JV.str "ClippedLineText")] then
                jfall0 := true
                return (<- JR.call (<- JR.getField this "line") "substring_2" #[(JV.int 0), (<- JR.getField this "visible")])
            if jfall0 || JR.caseOf jsw0 #[(JV.str "CommandParameter")] then
                jfall0 := true
                if JR.truth (<- JR.call (JV.str "-1") "equals_1" #[l_argument]) then
                    return (<- JR.getField this "command")
                l_parts := (<- JR.call (<- JR.getField this "parameters") "split_1" #[(JV.str " ")])
                l_index := (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[l_argument]))
                return (<- JR.cond (<- JR.cand (<- JR.ge l_index (JV.int 0)) (do pure (<- JR.lt l_index (<- JR.alen l_parts)))) (do pure (<- JR.aget l_parts l_index)) (do pure (JV.str "")))
            if jfall0 || JR.caseOf jsw0 #[(JV.str "VerticalOptionsList")] then
                jfall0 := true
                l_text := (<- JR.new "StringBuilder" #[])
                if true then
                    let mut l_i : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField this "choices") "size_0" #[]))) then break
                        if JR.truth (<- JR.gt l_i (JV.int 0)) then
                            let _ := (<- JR.call l_text "append_1" #[(JV.char 10)])
                            pure ()
                        let _ := (<- JR.call (<- JR.call l_text "append_1" #[(<- JR.cond (<- JR.eq l_i (<- JR.getField this "selected")) (do pure l_argument) (do pure (JV.str " ")))]) "append_1" #[(<- JR.call (<- JR.getField this "choices") "get_1" #[l_i])])
                        l_i := (JR.inc l_i)
                        pure ()
                    pure ()
                return (<- JR.call l_text "toString_0" #[])
            if jfall0 || !(JR.caseOf jsw0 #[(JV.str "LineText"), (JV.str "ClippedLineText"), (JV.str "CommandParameter"), (JV.str "VerticalOptionsList")]) then
                jfall0 := true
                return (JV.str "")
            break
        pure ()
    pure JV.null


def m_select_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 1))
    let mut l_count : JV := (JR.asI (<- JR.call (<- JR.getField this "choices") "size_0" #[]))
    if JR.truth (<- JR.eq l_count (JV.int 0)) then
        return JV.null
    let mut l_next : JV := (JR.asI (<- JR.rem ((<- JR.add ((<- JR.rem l_index l_count)) l_count)) l_count))
    if JR.truth (<- JR.ne (<- JR.getField this "selected") l_next) then
        JR.setField this "selected" (JR.asI l_next)
        JR.setField this "changed" (JR.asJ l_frame)
        pure ()
    pure JV.null


def m_runDirectives_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    repeat
        if !(JR.truth (<- JR.cand (<- JR.lt (<- JR.getField this "nextDirective") (<- JR.call (<- JR.getField this "offsets") "size_0" #[])) (do pure (<- JR.le (<- JR.call (<- JR.getField this "offsets") "get_1" #[(<- JR.getField this "nextDirective")]) (JR.toD (<- JR.getField this "visible")))))) then break
        let jtemp21 : JV := (<- JR.getField this "nextDirective")
        JR.setField this "nextDirective" (JR.inc jtemp21)
        let _ := (<- JR.call this "command_2" #[(<- JR.call (<- JR.getField this "directives") "get_1" #[jtemp21]), l_frame])
        pure ()
    pure JV.null


def m_saveState_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (<- JR.new "JSONObject" #[])
    let mut l_variables : JV := (<- JR.new "JSONObject" #[])
    let mut l_seen : JV := (<- JR.new "JSONObject" #[])
    for jeach2 in (<- JR.elements (<- JR.call (<- JR.getField this "flags") "keySet_0" #[])) do
        let mut l_name : JV := jeach2
        let _ := (<- JR.call l_variables "put_2" #[l_name, (<- JR.call (<- JR.getField this "flags") "get_1" #[l_name])])
        pure ()
    for jeach3 in (<- JR.elements (<- JR.getField this "visited")) do
        let mut l_name : JV := jeach3
        let _ := (<- JR.call l_seen "put_2" #[l_name, (JV.bool true)])
        pure ()
    let _ := (<- JR.call l_data "put_2" #[(JV.str "variables"), l_variables])
    let _ := (<- JR.call l_data "put_2" #[(JV.str "visited"), l_seen])
    return (<- JR.call l_data "toString_0" #[])


def m_loadState_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call l_value "isEmpty_0" #[]) then
        return JV.null
    let mut l_data : JV := (<- JR.new "JSONObject" #[l_value])
    let mut l_variables : JV := (<- JR.call l_data "getJSONObject_1" #[(JV.str "variables")])
    let mut l_seen : JV := (<- JR.call l_data "getJSONObject_1" #[(JV.str "visited")])
    let _ := (<- JR.call (<- JR.getField this "flags") "clear_0" #[])
    let _ := (<- JR.call (<- JR.getField this "visited") "clear_0" #[])
    for jeach4 in (<- JR.elements (<- JR.call l_variables "keysAsArray_0" #[])) do
        let mut l_key : JV := jeach4
        let _ := (<- JR.call (<- JR.getField this "flags") "put_2" #[(<- JR.call l_key "toString_0" #[]), (<- JR.callStatic "Boolean" "valueOf_1" #[(<- JR.call (<- JR.call l_variables "get_1" #[(<- JR.call l_key "toString_0" #[])]) "toString_0" #[])])])
        pure ()
    for jeach5 in (<- JR.elements (<- JR.call l_seen "keysAsArray_0" #[])) do
        let mut l_key : JV := jeach5
        if JR.truth (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call (<- JR.call l_seen "get_1" #[(<- JR.call l_key "toString_0" #[])]) "toString_0" #[])]) then
            let _ := (<- JR.call (<- JR.getField this "visited") "add_1" #[(<- JR.call l_key "toString_0" #[])])
            pure ()
        pure ()
    pure JV.null


def m_execute_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_instruction : JV := (JR.arg jargs 0)
    let mut l_type : JV := (JR.arg jargs 1)
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 2))
    if true then
        let jsw1 : JV := l_type
        let mut jfall1 := false
        let mut l_requested : JV := JV.null
        let mut l_path : JV := JV.null
        let mut l_owner : JV := JV.null
        repeat
            if jfall1 || JR.caseOf jsw1 #[(JV.str "KeyPressed")] then
                jfall1 := true
                return (<- JR.call (<- JR.getField l_instruction "state") "held_1" #[(<- JR.call l_instruction "p_1" #[(JV.int 1)])])
            if jfall1 || JR.caseOf jsw1 #[(JV.str "KeyReleased")] then
                jfall1 := true
                return (<- JR.call (<- JR.getField l_instruction "state") "justReleased_1" #[(<- JR.call l_instruction "p_1" #[(JV.int 1)])])
            if jfall1 || JR.caseOf jsw1 #[(JV.str "LoadDialogueFromJsonFile")] then
                jfall1 := true
                let _ := (<- JR.call this "load_1" #[(<- JR.call l_instruction "p_1" #[(JV.int 1)])])
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "StartDialogueFromBranch")] then
                jfall1 := true
                let _ := (<- JR.call this "start_2" #[(<- JR.call l_instruction "text_1" #[(<- JR.call l_instruction "p_1" #[(JV.int 0)])]), l_frame])
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "IsDialogueRunning")] then
                jfall1 := true
                return (JR.not (<- JR.call (<- JR.getField this "kind") "isEmpty_0" #[]))
            if jfall1 || JR.caseOf jsw1 #[(JV.str "IsDialogueLineType")] then
                jfall1 := true
                return (<- JR.call (<- JR.getField this "kind") "equals_1" #[(<- JR.call l_instruction "text_1" #[(<- JR.call l_instruction "p_1" #[(JV.int 0)])])])
            if jfall1 || JR.caseOf jsw1 #[(JV.str "IsCommandCalled")] then
                jfall1 := true
                l_requested := (<- JR.call l_instruction "text_1" #[(<- JR.call l_instruction "p_1" #[(JV.int 0)])])
                if JR.truth (<- JR.cor (<- JR.ne (<- JR.getField this "called") l_frame) (do pure (JR.not (<- JR.call (<- JR.getField this "commands") "containsKey_1" #[l_requested])))) then
                    return (JV.bool false)
                JR.setField this "command" l_requested
                JR.setField this "parameters" (<- JR.call (<- JR.getField this "commands") "get_1" #[l_requested])
                return (JV.bool true)
            if jfall1 || JR.caseOf jsw1 #[(JV.str "GoToNextLine")] then
                jfall1 := true
                let _ := (<- JR.call this "next_1" #[l_frame])
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "HasClippedTextScrollingCompleted")] then
                jfall1 := true
                return (<- JR.ge (<- JR.getField this "visible") (<- JR.call (<- JR.getField this "line") "length_0" #[]))
            if jfall1 || JR.caseOf jsw1 #[(JV.str "CompleteClippedTextScrolling")] then
                jfall1 := true
                JR.setField this "visible" (JR.asI (<- JR.call (<- JR.getField this "line") "length_0" #[]))
                let _ := (<- JR.call this "runDirectives_1" #[l_frame])
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "ScrollClippedText")] then
                jfall1 := true
                if JR.truth (<- JR.cand (<- JR.lt (<- JR.getField this "visible") (<- JR.call (<- JR.getField this "line") "length_0" #[])) (do pure (<- JR.ge (<- JR.callStatic "System" "currentTimeMillis_0" #[]) (<- JR.getField this "waitUntil")))) then
                    let jtemp24 : JV := (<- JR.getField this "visible")
                    JR.setField this "visible" (JR.inc jtemp24)
                    let mut l_first : JV := (JR.asC (<- JR.call (<- JR.getField this "line") "charAt_1" #[jtemp24]))
                    if JR.truth (<- JR.cand (<- JR.cand (<- JR.ge l_first (JV.int (JR.wrapI 0xd800))) (do pure (<- JR.le l_first (JV.int (JR.wrapI 0xdbff))))) (do pure (<- JR.lt (<- JR.getField this "visible") (<- JR.call (<- JR.getField this "line") "length_0" #[])))) then
                        JR.setField this "visible" (JR.inc (<- JR.getField this "visible"))
                        pure ()
                    let _ := (<- JR.call this "runDirectives_1" #[l_frame])
                    pure ()
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "SelectPreviousOption")] then
                jfall1 := true
                let _ := (<- JR.call this "select_2" #[(<- JR.sub (<- JR.getField this "selected") (JV.int 1)), l_frame])
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "SelectNextOption")] then
                jfall1 := true
                let _ := (<- JR.call this "select_2" #[(<- JR.add (<- JR.getField this "selected") (JV.int 1)), l_frame])
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "SelectOption")] then
                jfall1 := true
                let _ := (<- JR.call this "select_2" #[(JR.toI (<- JR.call l_instruction "n_1" #[(JV.int 0)])), l_frame])
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "ConfirmSelectOption")] then
                jfall1 := true
                if JR.truth (JR.not (<- JR.call (<- JR.getField this "destinations") "isEmpty_0" #[])) then
                    let _ := (<- JR.call this "start_2" #[(<- JR.call (<- JR.getField this "destinations") "get_1" #[(<- JR.getField this "selected")]), l_frame])
                    pure ()
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "HasSelectedOptionChanged")] then
                jfall1 := true
                return (<- JR.eq l_frame (<- JR.getField this "changed"))
            if jfall1 || JR.caseOf jsw1 #[(JV.str "WasBranchVisited")] then
                jfall1 := true
                return (<- JR.call (<- JR.getField this "visited") "contains_1" #[(<- JR.call l_instruction "text_1" #[(<- JR.call l_instruction "p_1" #[(JV.int 0)])])])
            if jfall1 || JR.caseOf jsw1 #[(JV.str "SetBooleanVariable")] then
                jfall1 := true
                let _ := (<- JR.call (<- JR.getField this "flags") "put_2" #[(<- JR.call l_instruction "text_1" #[(<- JR.call l_instruction "p_1" #[(JV.int 0)])]), (<- JR.callStatic "Boolean" "valueOf_1" #[(<- JR.call l_instruction "p_1" #[(JV.int 1)])])])
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "CompareDialogueStateBooleanVariable")] then
                jfall1 := true
                return (<- JR.eq (<- (do let jmap := (<- JR.getField this "flags"); let ja : Array JV := #[(<- JR.call l_instruction "text_1" #[(<- JR.call l_instruction "p_1" #[(JV.int 0)])]), (JV.bool false)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)) (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.call l_instruction "p_1" #[(JV.int 1)])]))
            if jfall1 || JR.caseOf jsw1 #[(JV.str "SaveState")] then
                jfall1 := true
                let _ := (<- JR.call (<- JR.getField l_instruction "variables") "set_3" #[(<- JR.call l_instruction "owner_1" #[(<- JR.call l_instruction "p_1" #[(JV.int 0)])]), (<- JR.call l_instruction "p_1" #[(JV.int 0)]), (<- JR.call this "saveState_0" #[])])
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "LoadState")] then
                jfall1 := true
                l_path := (<- JR.call l_instruction "p_1" #[(JV.int 0)])
                l_owner := (<- JR.call l_instruction "owner_1" #[l_path])
                if JR.truth (<- JR.call (<- JR.getField l_instruction "variables") "has_2" #[l_owner, l_path]) then
                    let _ := (<- JR.call this "loadState_1" #[(<- JR.call (<- JR.call (<- JR.getField l_instruction "variables") "get_2" #[l_owner, l_path]) "toString_0" #[])])
                    pure ()
                break
            if jfall1 || JR.caseOf jsw1 #[(JV.str "ClearState")] then
                jfall1 := true
                let _ := (<- JR.call (<- JR.getField this "flags") "clear_0" #[])
                let _ := (<- JR.call (<- JR.getField this "visited") "clear_0" #[])
                break
            if jfall1 || !(JR.caseOf jsw1 #[(JV.str "KeyPressed"), (JV.str "KeyReleased"), (JV.str "LoadDialogueFromJsonFile"), (JV.str "StartDialogueFromBranch"), (JV.str "IsDialogueRunning"), (JV.str "IsDialogueLineType"), (JV.str "IsCommandCalled"), (JV.str "GoToNextLine"), (JV.str "HasClippedTextScrollingCompleted"), (JV.str "CompleteClippedTextScrolling"), (JV.str "ScrollClippedText"), (JV.str "SelectPreviousOption"), (JV.str "SelectNextOption"), (JV.str "SelectOption"), (JV.str "ConfirmSelectOption"), (JV.str "HasSelectedOptionChanged"), (JV.str "WasBranchVisited"), (JV.str "SetBooleanVariable"), (JV.str "CompareDialogueStateBooleanVariable"), (JV.str "SaveState"), (JV.str "LoadState"), (JV.str "ClearState")]) then
                jfall1 := true
                return (JV.bool false)
            break
        pure ()
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDDialogueTree",
    javaName := "org.allbinary.game.canvas.GDDialogueTree",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("branches", JV.null), ("visited", JV.null), ("flags", JV.null), ("lines", JV.null), ("choices", JV.null), ("destinations", JV.null), ("enabled", JV.null), ("offsets", JV.null), ("directives", JV.null), ("commands", JV.null), ("nextDirective", (JV.int 0)), ("kind", JV.null), ("line", JV.null), ("command", JV.null), ("parameters", JV.null), ("cursor", (JV.int 0)), ("visible", (JV.int 0)), ("selected", (JV.int 0)), ("changed", (JV.long 0)), ("called", (JV.long 0)), ("waitUntil", (JV.long 0))],
    statics := #[("RESOURCES", JV.null), ("HEX", (JV.str "0123456789abcdef"))],
    methods := #[
        ("register_2", #["String", "StringArr"], true, m_register_2), 
        ("load_1", #["String"], false, m_load_1), 
        ("read_1", #["String"], false, m_read_1), 
        ("condition_1", #["String"], false, m_condition_1), 
        ("active_0", #[], false, m_active_0), 
        ("start_2", #["String", "long"], false, m_start_2), 
        ("command_2", #["String", "long"], false, m_command_2), 
        ("next_1", #["long"], false, m_next_1), 
        ("optionCount_0", #[], false, m_optionCount_0), 
        ("option_1", #["int"], false, m_option_1), 
        ("expression_2", #["String", "String"], false, m_expression_2), 
        ("select_2", #["int", "long"], false, m_select_2), 
        ("runDirectives_1", #["long"], false, m_runDirectives_1), 
        ("saveState_0", #[], false, m_saveState_0), 
        ("loadState_1", #["String"], false, m_loadState_1), 
        ("execute_3", #["GDInstruction", "String", "long"], false, m_execute_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDDialogueTree


