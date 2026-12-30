-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDInstructionOperands

def jfields (this : JV) : JM JV := do
    JR.setField this "util" (<- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "arguments" (<- JR.new "HashMap" #[])
    JR.setField this "selection" (<- JR.new "ArrayList" #[])
    JR.setField this "other" (<- JR.new "ArrayList" #[])
    JR.setField this "context" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setField this "nearestNode" (JR.asI (JV.int (-1)))
    JR.setField this "instanceFilters" (<- JR.getStatic "GDInstructionOperands" "NO_FILTERS")
    JR.setField this "pointerSelection" (JV.str "")
    JR.setField this "countLayers" (<- JR.new "ArrayList" #[])
    JR.setField this "positionFilters" (<- JR.new "ArrayList" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDInstructionOperands" "NO_FILTERS" (<- JR.newArray "I" 1 #[(JV.int 0)])
    pure JV.null


def m_cardColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asD (JR.arg jargs 0))
    return (<- JR.cond (<- JR.le l_id (JR.toD (<- JR.sub (<- JR.mul (JV.int 2) (<- JR.getStatic "GDInstructionOperands" "RANKS_PER_SUIT")) (JV.int 1)))) (do pure (JV.str "Red")) (do pure (JV.str "Black")))


def m_cardId_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_behavior : JV := (JR.arg jargs 1)
    let mut l_path : JV := (<- JR.concat (<- JR.concat (JV.str "__behavior.") l_behavior) (JV.str ".CardId"))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "variables") "has_2" #[(<- JR.getField l_layer "gdObject"), l_path])) then
        return (JR.asD (JV.double 0.0))
    return (JR.asD (<- JR.call this "numericVariable_2" #[(<- JR.getField l_layer "gdObject"), l_path]))


def m_setCardId_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_behavior : JV := (JR.arg jargs 1)
    let mut l_id : JV := (JR.asD (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[(<- JR.getField l_layer "gdObject"), (<- JR.concat (<- JR.concat (JV.str "__behavior.") l_behavior) (JV.str ".CardId")), l_id])
    pure JV.null


def m_cardNumber_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asD (JR.arg jargs 0))
    let mut l_member : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (JV.str "Value") "equals_1" #[l_member]) then
        return (JR.asD (<- JR.rem l_id (JR.toD (<- JR.getStatic "GDInstructionOperands" "RANKS_PER_SUIT"))))
    if JR.truth (<- JR.call (JV.str "SuiteId") "equals_1" #[l_member]) then
        return (JR.asD (<- JR.callStatic "Math" "floor_1" #[(<- JR.div l_id (JR.toD (<- JR.getStatic "GDInstructionOperands" "RANKS_PER_SUIT")))]))
    if JR.truth (<- JR.call (JV.str "Id") "equals_1" #[l_member]) then
        return (JR.asD l_id)
    throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Unknown card property ") l_member)])


def m_checkCard_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_type : JV := (JR.arg jargs 1)
    let mut l_behavior : JV := (JR.arg jargs 2)
    let mut l_expression : JV := (JR.arg jargs 3)
    let mut l_id : JV := (JR.asD (<- JR.call this "cardId_2" #[l_layer, l_behavior]))
    if JR.truth (<- JR.call l_type "endsWith_1" #[(JV.str "::CheckColor")]) then
        return (<- JR.call (<- JR.callStatic "GDInstructionOperands" "cardColor_1" #[l_id]) "equals_1" #[(<- JR.call this "text_1" #[l_expression])])
    return (<- JR.eq (<- JR.callStatic "GDInstructionOperands" "cardNumber_2" #[l_id, (<- JR.call l_type "substring_1" #[(<- JR.add (<- JR.call l_type "lastIndexOf_1" #[(JV.str "::Check")]) (JV.int 7))])]) (<- JR.call this "number_1" #[l_expression]))


def m_sourceLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_candidates : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.getField this "pointerSource") then
        for jeach0 in (<- JR.elements l_candidates) do
            let mut l_candidate : JV := jeach0
            if JR.truth (<- JR.call (<- JR.getField this "state") "overPointer_3" #[l_candidate, (<- JR.call (<- JR.getField this "util") "MouseX_0" #[]), (<- JR.call (<- JR.getField this "util") "MouseY_0" #[])]) then
                return l_candidate
            pure ()
        pure ()
    if JR.truth (<- JR.cand (<- JR.ge (<- JR.getField this "nearestNode") (JV.int 0)) (do pure (<- JR.call (<- JR.getField (<- JR.getField this "state") "nearestByNode") "containsKey_1" #[(<- JR.getField this "nearestNode")]))) then
        let mut l_nearest : JV := (<- JR.call (<- JR.getField (<- JR.getField this "state") "nearestByNode") "get_1" #[(<- JR.getField this "nearestNode")])
        if JR.truth (<- JR.call l_candidates "contains_1" #[l_nearest]) then
            return l_nearest
        pure ()
    if JR.truth (<- JR.cand (<- JR.lt (<- JR.getField this "selected") (<- JR.call (<- JR.getField this "selection") "size_0" #[])) (do pure (<- JR.call l_candidates "contains_1" #[(<- JR.call (<- JR.getField this "selection") "get_1" #[(<- JR.getField this "selected")])]))) then
        return (<- JR.call (<- JR.getField this "selection") "get_1" #[(<- JR.getField this "selected")])
    for jeach1 in (<- JR.elements (<- JR.getField this "context")) do
        let mut l_candidate : JV := jeach1
        if JR.truth (<- JR.cand (<- JR.ne l_candidate JV.null) (do pure (<- JR.call l_candidates "contains_1" #[l_candidate]))) then
            return l_candidate
        pure ()
    return (<- JR.call l_candidates "get_1" #[(JV.int 0)])


def m_addPositionFilter_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.arg jargs 0)
    let mut l_horizontal : JV := (JR.arg jargs 1)
    let mut l_op : JV := (JR.arg jargs 2)
    let mut l_threshold : JV := (JR.arg jargs 3)
    let mut l_inverted : JV := (JR.arg jargs 4)
    let _ := (<- JR.call (<- JR.getField this "positionFilters") "add_1" #[(<- JR.new "GDInstructionOperands_PositionFilter" #[l_target, l_horizontal, l_op, l_threshold, l_inverted])])
    pure JV.null


def m_pickedCount_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.arg jargs 0)
    let mut l_candidates : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getField this "positionFilters") "isEmpty_0" #[]) then
        return (JR.asI (<- JR.call l_candidates "size_0" #[]))
    let mut l_count : JV := (JR.asI (JV.int 0))
    for jeach2 in (<- JR.elements l_candidates) do
        let mut l_candidate : JV := jeach2
        let mut l_picked : JV := (JV.bool true)
        for jeach3 in (<- JR.elements (<- JR.getField this "positionFilters")) do
            let mut l_filter : JV := jeach3
            if JR.truth (<- JR.call (<- JR.getField l_filter "target") "equals_1" #[l_target]) then
                let mut l_position : JV := (JR.asD (JR.toD (<- JR.cond (<- JR.getField l_filter "horizontal") (do pure (<- JR.call (<- JR.getField l_candidate "gdObject") "X_0" #[])) (do pure (<- JR.call (<- JR.getField l_candidate "gdObject") "Y_0" #[])))))
                if JR.truth (<- JR.eq (<- JR.getField l_filter "inverted") (<- JR.callStatic "GDInstructionOperands" "compare_3" #[l_position, (<- JR.getField l_filter "op"), (<- JR.call this "number_1" #[(<- JR.getField l_filter "threshold")])])) then
                    l_picked := (JV.bool false)
                    break
                pure ()
            pure ()
        if JR.truth l_picked then
            l_count := (JR.inc l_count)
            pure ()
        pure ()
    return (JR.asI l_count)


def m_countInstances_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.arg jargs 0)
    let mut l_picked : JV := (JR.arg jargs 1)
    if JR.truth l_picked then
        let _ := (<- JR.call this "collect_2" #[l_target, (<- JR.getField this "countLayers")])
        pure ()
    else
        let _ := (<- JR.call this "collectScene_2" #[l_target, (<- JR.getField this "countLayers")])
        pure ()
    return (JR.asI (<- JR.cond l_picked (do pure (<- JR.call this "pickedCount_2" #[l_target, (<- JR.getField this "countLayers")])) (do pure (<- JR.call (<- JR.getField this "countLayers") "size_0" #[]))))


def m_collect_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_list : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "collectScene_2" #[l_name, l_list])
    if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.getField this "pointerSelection") "isEmpty_0" #[])) (do pure (<- JR.call (<- JR.getField this "pointerSelection") "equals_1" #[l_name]))) then
        if true then
            let mut l_n : JV := (JR.asI (<- JR.sub (<- JR.call l_list "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_n (JV.int 0))) then break
                if JR.truth (JR.not (<- JR.call (<- JR.getField this "state") "overPointer_3" #[(<- JR.call l_list "get_1" #[l_n]), (<- JR.call (<- JR.getField this "util") "MouseX_0" #[]), (<- JR.call (<- JR.getField this "util") "MouseY_0" #[])])) then
                    let _ := (<- JR.call l_list "remove_1" #[l_n])
                    pure ()
                l_n := (JR.dec l_n)
                pure ()
            pure ()
        pure ()
    for jeach4 in (<- JR.elements (<- JR.getField this "instanceFilters")) do
        let mut l_node : JV := jeach4
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "state") "picks_1" #[l_node]) "restrict_1" #[l_list])
        pure ()
    pure JV.null


def m_copyGridFields_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_source : JV := (JR.arg jargs 0)
    let mut l_target : JV := (JR.arg jargs 1)
    let mut l_fields : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq l_source JV.null) (do pure (<- JR.eq l_target JV.null))) (do pure (<- JR.call l_source "isDestroyed_0" #[]))) (do pure (<- JR.call l_target "isDestroyed_0" #[]))) then
        return (JV.bool false)
    for jeach5 in (<- JR.elements l_fields) do
        let mut l_field : JV := jeach5
        if JR.truth (JR.not (<- JR.call (<- JR.getField (<- JR.getField l_source "gdObject") "name") "equals_1" #[(<- JR.aget l_field (JV.int 0))])) then
            continue
        let mut l_path : JV := (<- JR.aget l_field (JV.int 1))
        let mut l_value : JV := (<- JR.cond (<- JR.call (<- JR.getField this "variables") "has_2" #[(<- JR.getField l_source "gdObject"), l_path]) (do pure (<- JR.call (<- JR.getField this "variables") "get_2" #[(<- JR.getField l_source "gdObject"), l_path])) (do pure (<- JR.aget l_field (JV.int 2))))
        let _ := (<- JR.call (<- JR.getField this "variables") "set_3" #[(<- JR.getField l_target "gdObject"), l_path, l_value])
        pure ()
    return (JV.bool true)


def m_collectScene_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_list : JV := (JR.arg jargs 1)
    let _ := (<- JR.call l_list "clear_0" #[])
    if JR.truth (<- JR.call (<- JR.getField (<- JR.getField this "state") "releasedGroups") "containsKey_1" #[l_name]) then
        let mut l_picked : JV := (<- JR.call (<- JR.getField (<- JR.getField this "state") "releasedGroups") "get_1" #[l_name])
        if JR.truth (JR.not (<- JR.call l_picked "isDestroyed_0" #[])) then
            let _ := (<- JR.call l_list "add_1" #[l_picked])
            pure ()
        return JV.null
    let _ := (<- JR.call (<- JR.getField this "variables") "collect_3" #[(<- JR.getField this "scene"), l_name, l_list])
    if JR.truth (<- JR.call l_list "isEmpty_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "variables") "collect_3" #[(<- JR.getField this "game"), l_name, l_list])
        pure ()
    pure JV.null


def m_owner_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let mut l_dot : JV := (JR.asI (<- JR.call l_path "indexOf_1" #[(JV.char 46)]))
    let mut l_bracket : JV := (JR.asI (<- JR.call l_path "indexOf_1" #[(JV.char 91)]))
    let mut l_end : JV := (JR.asI (<- JR.cond (<- JR.lt l_bracket (JV.int 0)) (do pure l_dot) (do pure (<- JR.cond (<- JR.lt l_dot (JV.int 0)) (do pure l_bracket) (do pure (<- JR.callStatic "Math" "min_2" #[l_dot, l_bracket]))))))
    let mut l_root : JV := (<- JR.cond (<- JR.lt l_end (JV.int 0)) (do pure l_path) (do pure (<- JR.call l_path "substring_2" #[(JV.int 0), l_end])))
    if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.getField this "variables") "has_2" #[(<- JR.getField this "scene"), l_root])) (do pure (<- JR.call (<- JR.getField this "variables") "has_2" #[(<- JR.getField this "game"), l_root]))) then
        return (<- JR.getField this "game")
    return (<- JR.getField this "scene")


def m_unquote_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.ge (<- JR.call l_value "length_0" #[]) (JV.int 2)) (do pure (<- JR.call l_value "startsWith_1" #[(JV.str "\"")]))) (do pure (<- JR.call l_value "endsWith_1" #[(JV.str "\"")]))) then
        let mut l_literal : JV := (<- JR.call l_value "substring_2" #[(JV.int 1), (<- JR.sub (<- JR.call l_value "length_0" #[]) (JV.int 1))])
        if JR.truth (<- JR.lt (<- JR.call l_literal "indexOf_1" #[(JV.char 92)]) (JV.int 0)) then
            return l_literal
        let mut l_text : JV := (<- JR.new "StringBuilder" #[])
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.call l_literal "length_0" #[]))) then break
                let mut l_ch : JV := (JR.asC (<- JR.call l_literal "charAt_1" #[l_i]))
                if JR.truth (<- JR.cand (<- JR.eq l_ch (JV.char 92)) (do pure (<- JR.lt (<- JR.add l_i (JV.int 1)) (<- JR.call l_literal "length_0" #[])))) then
                    let jtemp3 : JV := (JR.inc l_i)
                    l_i := jtemp3
                    let mut l_escaped : JV := (JR.asC (<- JR.call l_literal "charAt_1" #[jtemp3]))
                    if JR.truth (<- JR.cand (<- JR.ne l_escaped (JV.char 92)) (do pure (<- JR.ne l_escaped (JV.char 34)))) then
                        let _ := (<- JR.call l_text "append_1" #[(JV.char 92)])
                        pure ()
                    let _ := (<- JR.call l_text "append_1" #[l_escaped])
                    pure ()
                else
                    let _ := (<- JR.call l_text "append_1" #[l_ch])
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        return (<- JR.call l_text "toString_0" #[])
    return l_value


def m_compare_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_left : JV := (JR.asD (JR.arg jargs 0))
    let mut l_op : JV := (JR.arg jargs 1)
    let mut l_right : JV := (JR.asD (JR.arg jargs 2))
    let jsw0 : JV := l_op
    let mut jfall0 := false
    repeat
        if jfall0 || JR.caseOf jsw0 #[(JV.str "=")] then
            jfall0 := true
            pure ()
        if jfall0 || JR.caseOf jsw0 #[(JV.str "==")] then
            jfall0 := true
            return (<- JR.eq l_left l_right)
        if jfall0 || JR.caseOf jsw0 #[(JV.str "!=")] then
            jfall0 := true
            pure ()
        if jfall0 || JR.caseOf jsw0 #[(JV.str "<>")] then
            jfall0 := true
            return (<- JR.ne l_left l_right)
        if jfall0 || JR.caseOf jsw0 #[(JV.str "<")] then
            jfall0 := true
            return (<- JR.lt l_left l_right)
        if jfall0 || JR.caseOf jsw0 #[(JV.str "<=")] then
            jfall0 := true
            return (<- JR.le l_left l_right)
        if jfall0 || JR.caseOf jsw0 #[(JV.str ">")] then
            jfall0 := true
            return (<- JR.gt l_left l_right)
        if jfall0 || JR.caseOf jsw0 #[(JV.str ">=")] then
            jfall0 := true
            return (<- JR.ge l_left l_right)
        if jfall0 || !(JR.caseOf jsw0 #[(JV.str "="), (JV.str "=="), (JV.str "!="), (JV.str "<>"), (JV.str "<"), (JV.str "<="), (JV.str ">"), (JV.str ">=")]) then
            jfall0 := true
            throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Comparison ") l_op)])
        break
    pure JV.null


def m_expressionProperty_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    return (JR.asD (<- JR.callStatic "GDInstructionOperands" "property_2" #[l_anyType, l_name]))


def m_halfExtent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_horizontal : JV := (JR.arg jargs 1)
    let mut l_width : JV := (JR.asD (JR.toD (<- JR.cond l_horizontal (do pure (<- JR.getField l_anyType "width")) (do pure (<- JR.getField l_anyType "height")))))
    let mut l_height : JV := (JR.asD (JR.toD (<- JR.cond l_horizontal (do pure (<- JR.getField l_anyType "height")) (do pure (<- JR.getField l_anyType "width")))))
    let mut l_angle : JV := (JR.asI (<- JR.rem (JR.toI (<- JR.call l_anyType "Angle_0" #[])) (JV.int 180)))
    if JR.truth (<- JR.eq l_angle (JV.int 0)) then
        return (JR.asD (<- JR.mul l_width (JV.double 0.5)))
    if JR.truth (<- JR.eq (<- JR.callStatic "Math" "abs_1" #[l_angle]) (JV.int 90)) then
        return (JR.asD (<- JR.mul l_height (JV.double 0.5)))
    let mut l_radians : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[l_angle]))
    return (JR.asD (<- JR.mul ((<- JR.add (<- JR.mul (<- JR.callStatic "Math" "abs_1" #[(<- JR.callStatic "Math" "cos_1" #[l_radians])]) l_width) (<- JR.mul (<- JR.callStatic "Math" "abs_1" #[(<- JR.callStatic "Math" "sin_1" #[l_radians])]) l_height))) (JV.double 0.5)))


def m_edgeCoordinate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_side : JV := (JR.arg jargs 1)
    let mut l_horizontal : JV := (<- JR.cor (<- JR.call (JV.str "BoundingBoxLeft") "equals_1" #[l_side]) (do pure (<- JR.call (JV.str "BoundingBoxRight") "equals_1" #[l_side])))
    return (JR.asD (<- JR.sub (<- JR.callStatic "GDInstructionOperands" "property_2" #[(<- JR.getField l_layer "gdObject"), l_side]) ((<- JR.cond l_horizontal (do pure (<- JR.call l_layer "spriteOriginX_0" #[])) (do pure (<- JR.call l_layer "spriteOriginY_0" #[]))))))


def m_movingCenter_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_horizontal : JV := (JR.arg jargs 1)
    let mut l_origin : JV := (JR.asI (<- JR.cond l_horizontal (do pure (<- JR.call l_layer "spriteOriginX_0" #[])) (do pure (<- JR.call l_layer "spriteOriginY_0" #[]))))
    if JR.truth (<- JR.eq l_origin (JV.int 0)) then
        return (JR.asD (<- JR.callStatic "GDInstructionOperands" "property_2" #[(<- JR.getField l_layer "gdObject"), (<- JR.cond l_horizontal (do pure (JV.str "BoundingBoxCenterX")) (do pure (JV.str "BoundingBoxCenterY")))]))
    return (JR.asD (<- JR.sub ((<- JR.cond l_horizontal (do pure (<- JR.add (<- JR.call (<- JR.getField l_layer "gdObject") "X_0" #[]) (<- JR.mul (<- JR.getField (<- JR.getField l_layer "gdObject") "width") (JV.double 0.5)))) (do pure (<- JR.add (<- JR.call (<- JR.getField l_layer "gdObject") "Y_0" #[]) (<- JR.mul (<- JR.getField (<- JR.getField l_layer "gdObject") "height") (JV.double 0.5)))))) l_origin))


def m_distanceToClosestEdge_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_center : JV := (JR.arg jargs 0)
    let mut l_moving : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asD (<- JR.callStatic "GDInstructionOperands" "movingCenter_2" #[l_moving, (JV.bool true)]))
    let mut l_y : JV := (JR.asD (<- JR.callStatic "GDInstructionOperands" "movingCenter_2" #[l_moving, (JV.bool false)]))
    let mut l_left : JV := (JR.asD (<- JR.callStatic "GDInstructionOperands" "edgeCoordinate_2" #[l_center, (JV.str "BoundingBoxLeft")]))
    let mut l_right : JV := (JR.asD (<- JR.callStatic "GDInstructionOperands" "edgeCoordinate_2" #[l_center, (JV.str "BoundingBoxRight")]))
    let mut l_top : JV := (JR.asD (<- JR.callStatic "GDInstructionOperands" "edgeCoordinate_2" #[l_center, (JV.str "BoundingBoxTop")]))
    let mut l_bottom : JV := (JR.asD (<- JR.callStatic "GDInstructionOperands" "edgeCoordinate_2" #[l_center, (JV.str "BoundingBoxBottom")]))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_x l_left) (do pure (<- JR.le l_x l_right))) (do pure (<- JR.ge l_y l_top))) (do pure (<- JR.le l_y l_bottom))) then
        return (JR.asD (<- JR.callStatic "Math" "min_2" #[(<- JR.callStatic "Math" "min_2" #[(<- JR.sub l_x l_left), (<- JR.sub l_right l_x)]), (<- JR.callStatic "Math" "min_2" #[(<- JR.sub l_y l_top), (<- JR.sub l_bottom l_y)])]))
    return (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.sub l_x (<- JR.callStatic "Math" "max_2" #[l_left, (<- JR.callStatic "Math" "min_2" #[l_right, l_x])])), (<- JR.sub l_y (<- JR.callStatic "Math" "max_2" #[l_top, (<- JR.callStatic "Math" "min_2" #[l_bottom, l_y])]))]))


def m_rectangleObjects_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.instanceOf (<- JR.call (<- JR.getField this "arguments") "get_1" #[l_name]) "GDGameLayer") then
        let _ := (<- JR.call (<- JR.getField this "other") "clear_0" #[])
        let _ := (<- JR.call (<- JR.getField this "other") "add_1" #[(<- JR.call (<- JR.getField this "arguments") "get_1" #[l_name])])
        pure ()
    else
        let _ := (<- JR.call this "collect_2" #[l_name, (<- JR.getField this "other")])
        pure ()
    pure JV.null


def m_property_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let jsw1 : JV := l_name
    let mut jfall1 := false
    repeat
        if jfall1 || JR.caseOf jsw1 #[(JV.str "Opacity")] then
            jfall1 := true
            return (JR.asD (JR.toD (<- JR.getField l_anyType "opacity")))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "CurrentTime")] then
            jfall1 := true
            return (JR.asD (<- JR.call (<- JR.getField l_anyType "video") "time_0" #[]))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "Duration")] then
            jfall1 := true
            return (JR.asD (<- JR.call (<- JR.getField l_anyType "video") "duration_0" #[]))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "Volume")] then
            jfall1 := true
            return (JR.asD (<- JR.call (<- JR.getField l_anyType "video") "volume_0" #[]))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "PlaybackSpeed")] then
            jfall1 := true
            return (JR.asD (JV.double 1.0))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "Width")] then
            jfall1 := true
            return (JR.asD (JR.toD (<- JR.getField l_anyType "width")))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "Height")] then
            jfall1 := true
            return (JR.asD (JR.toD (<- JR.getField l_anyType "height")))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "X")] then
            jfall1 := true
            return (JR.asD (JR.toD (<- JR.call l_anyType "X_0" #[])))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "Y")] then
            jfall1 := true
            return (JR.asD (JR.toD (<- JR.call l_anyType "Y_0" #[])))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "BoundingBoxLeft")] then
            jfall1 := true
            return (JR.asD (<- JR.sub (<- JR.add (JR.toD (<- JR.call l_anyType "X_0" #[])) (<- JR.mul (JR.toD (<- JR.getField l_anyType "width")) (JV.double 0.5))) (<- JR.callStatic "GDInstructionOperands" "halfExtent_2" #[l_anyType, (JV.bool true)])))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "BoundingBoxTop")] then
            jfall1 := true
            return (JR.asD (<- JR.sub (<- JR.add (JR.toD (<- JR.call l_anyType "Y_0" #[])) (<- JR.mul (JR.toD (<- JR.getField l_anyType "height")) (JV.double 0.5))) (<- JR.callStatic "GDInstructionOperands" "halfExtent_2" #[l_anyType, (JV.bool false)])))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "CenterX")] then
            jfall1 := true
            pure ()
        if jfall1 || JR.caseOf jsw1 #[(JV.str "BoundingBoxCenterX")] then
            jfall1 := true
            return (JR.asD (<- JR.add (JR.toD (<- JR.call l_anyType "X_0" #[])) (<- JR.mul (JR.toD (<- JR.getField l_anyType "width")) ((<- JR.sub (JV.double 0.5) (<- JR.getField l_anyType "maskAnchorX"))))))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "CenterY")] then
            jfall1 := true
            pure ()
        if jfall1 || JR.caseOf jsw1 #[(JV.str "BoundingBoxCenterY")] then
            jfall1 := true
            return (JR.asD (<- JR.add (JR.toD (<- JR.call l_anyType "Y_0" #[])) (<- JR.mul (JR.toD (<- JR.getField l_anyType "height")) ((<- JR.sub (JV.double 0.5) (<- JR.getField l_anyType "maskAnchorY"))))))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "BoundingBoxRight")] then
            jfall1 := true
            return (JR.asD (<- JR.add (<- JR.add (JR.toD (<- JR.call l_anyType "X_0" #[])) (<- JR.mul (JR.toD (<- JR.getField l_anyType "width")) (JV.double 0.5))) (<- JR.callStatic "GDInstructionOperands" "halfExtent_2" #[l_anyType, (JV.bool true)])))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "BoundingBoxBottom")] then
            jfall1 := true
            return (JR.asD (<- JR.add (<- JR.add (JR.toD (<- JR.call l_anyType "Y_0" #[])) (<- JR.mul (JR.toD (<- JR.getField l_anyType "height")) (JV.double 0.5))) (<- JR.callStatic "GDInstructionOperands" "halfExtent_2" #[l_anyType, (JV.bool false)])))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "Animation")] then
            jfall1 := true
            return (JR.asD (JR.toD (<- JR.getField l_anyType "animation")))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "AnimationSpeedScale")] then
            jfall1 := true
            return (JR.asD (JR.toD (<- JR.getField l_anyType "timeScale")))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "SpineObject::Animation")] then
            jfall1 := true
            pure ()
        if jfall1 || JR.caseOf jsw1 #[(JV.str "SpineObject::SpineObject::Animation")] then
            jfall1 := true
            return (JR.asD (JR.toD (<- JR.getField l_anyType "animationMixingDuration")))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "ZOrder")] then
            jfall1 := true
            return (JR.asD (JR.toD (<- JR.sub (<- JR.getField l_anyType "zOrder") (<- JR.getField l_anyType "placementDepthBase"))))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "Direction")] then
            jfall1 := true
            return (JR.asD (JR.toD (<- JR.call l_anyType "directionOrAngle_0" #[])))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "ScaleX")] then
            jfall1 := true
            return (JR.asD (JR.toD (<- JR.getField l_anyType "scaleX")))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "ScaleY")] then
            jfall1 := true
            return (JR.asD (JR.toD (<- JR.getField l_anyType "scaleY")))
        if jfall1 || JR.caseOf jsw1 #[(JV.str "Angle")] then
            jfall1 := true
            return (JR.asD (JR.toD (<- JR.call l_anyType "Angle_0" #[])))
        if jfall1 || !(JR.caseOf jsw1 #[(JV.str "Opacity"), (JV.str "CurrentTime"), (JV.str "Duration"), (JV.str "Volume"), (JV.str "PlaybackSpeed"), (JV.str "Width"), (JV.str "Height"), (JV.str "X"), (JV.str "Y"), (JV.str "BoundingBoxLeft"), (JV.str "BoundingBoxTop"), (JV.str "CenterX"), (JV.str "BoundingBoxCenterX"), (JV.str "CenterY"), (JV.str "BoundingBoxCenterY"), (JV.str "BoundingBoxRight"), (JV.str "BoundingBoxBottom"), (JV.str "Animation"), (JV.str "AnimationSpeedScale"), (JV.str "SpineObject::Animation"), (JV.str "SpineObject::SpineObject::Animation"), (JV.str "ZOrder"), (JV.str "Direction"), (JV.str "ScaleX"), (JV.str "ScaleY"), (JV.str "Angle")]) then
            jfall1 := true
            throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Object property ") l_name)])
        break
    pure JV.null


def m_operator_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_expression : JV := (JR.arg jargs 0)
    let mut l_operators : JV := (JR.arg jargs 1)
    let mut l_depth : JV := (JR.asI (JV.int 0))
    let mut l_last : JV := (JR.asI (JV.int (-1)))
    let mut l_quoted : JV := (JV.bool false)
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor2 := true
        repeat
            if !jfor2 then
                l_i := (JR.inc l_i)
                pure ()
            jfor2 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_expression "length_0" #[]))) then break
            let mut l_ch : JV := (JR.asC (<- JR.call l_expression "charAt_1" #[l_i]))
            if JR.truth (<- JR.cand l_quoted (do pure (<- JR.eq l_ch (JV.char 92)))) then
                l_i := (JR.inc l_i)
                continue
            if JR.truth (<- JR.eq l_ch (JV.char 34)) then
                l_quoted := (JR.not l_quoted)
                pure ()
            if JR.truth l_quoted then
                continue
            if JR.truth (<- JR.cor (<- JR.eq l_ch (JV.char 40)) (do pure (<- JR.eq l_ch (JV.char 91)))) then
                l_depth := (JR.inc l_depth)
                pure ()
            if JR.truth (<- JR.cor (<- JR.eq l_ch (JV.char 41)) (do pure (<- JR.eq l_ch (JV.char 93)))) then
                l_depth := (JR.dec l_depth)
                pure ()
            if JR.truth (<- JR.lt l_depth (JV.int 0)) then
                throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Unbalanced expression ") l_expression)])
            if JR.truth (<- JR.cand (<- JR.eq l_depth (JV.int 0)) (do pure (<- JR.ge (<- JR.call l_operators "indexOf_1" #[l_ch]) (JV.int 0)))) then
                let mut l_previous : JV := (JR.asI (<- JR.sub l_i (JV.int 1)))
                repeat
                    if !(JR.truth (<- JR.cand (<- JR.ge l_previous (JV.int 0)) (do pure (<- JR.callStatic "Character" "isWhitespace_1" #[(<- JR.call l_expression "charAt_1" #[l_previous])])))) then break
                    l_previous := (JR.dec l_previous)
                    pure ()
                if JR.truth (<- JR.cor (<- JR.lt l_previous (JV.int 0)) (do pure (<- JR.ge (<- JR.call (JV.str "+-*/(") "indexOf_1" #[(<- JR.call l_expression "charAt_1" #[l_previous])]) (JV.int 0)))) then
                    continue
                if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt l_previous (JV.int 0)) (do pure (<- JR.ge (<- JR.call (JV.str "eE") "indexOf_1" #[(<- JR.call l_expression "charAt_1" #[l_previous])]) (JV.int 0)))) (do pure (<- JR.callStatic "Character" "isDigit_1" #[(<- JR.call l_expression "charAt_1" #[(<- JR.sub l_previous (JV.int 1))])]))) (do pure ((<- JR.cor (<- JR.eq l_ch (JV.char 43)) (do pure (<- JR.eq l_ch (JV.char 45))))))) then
                    continue
                l_last := (JR.asI l_i)
                pure ()
            pure ()
        pure ()
    if JR.truth (<- JR.cor (<- JR.ne l_depth (JV.int 0)) (do pure l_quoted)) then
        throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Unbalanced expression ") l_expression)])
    return (JR.asI l_last)


def m_term_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let mut l_term : JV := (<- JR.call l_value "trim_0" #[])
    if JR.truth (<- JR.call l_term "startsWith_1" #[(JV.str "this.gdUtil.")]) then
        return (<- JR.call l_term "substring_1" #[(<- JR.call (JV.str "this.gdUtil.") "length_0" #[])])
    if JR.truth (<- JR.call l_term "startsWith_1" #[(JV.str "gdUtil.")]) then
        return (<- JR.call l_term "substring_1" #[(<- JR.call (JV.str "gdUtil.") "length_0" #[])])
    return l_term


def m_path_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let mut l_name : JV := (<- JR.call l_value "trim_0" #[])
    if JR.truth (<- JR.call l_name "startsWith_1" #[(JV.str "this.globals.")]) then
        return (<- JR.call l_name "substring_1" #[(<- JR.call (JV.str "this.globals.") "length_0" #[])])
    if JR.truth (<- JR.call l_name "startsWith_1" #[(JV.str "this.gameGlobals.")]) then
        return (<- JR.call l_name "substring_1" #[(<- JR.call (JV.str "this.gameGlobals.") "length_0" #[])])
    if JR.truth (<- JR.call l_name "startsWith_1" #[(JV.str "globals.")]) then
        return (<- JR.call l_name "substring_1" #[(<- JR.call (JV.str "globals.") "length_0" #[])])
    if JR.truth (<- JR.call l_name "startsWith_1" #[(JV.str "gameGlobals.")]) then
        return (<- JR.call l_name "substring_1" #[(<- JR.call (JV.str "gameGlobals.") "length_0" #[])])
    if JR.truth (<- JR.call l_name "startsWith_1" #[(JV.str "this.")]) then
        return (<- JR.call l_name "substring_1" #[(<- JR.call (JV.str "this.") "length_0" #[])])
    return l_name


def m_scope_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_expression : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.call l_expression "startsWith_1" #[(JV.str "this.gameGlobals.")]) (do pure (<- JR.call l_expression "startsWith_1" #[(JV.str "gameGlobals.")]))) then
        return (<- JR.getField this "game")
    if JR.truth (<- JR.cor (<- JR.call l_expression "startsWith_1" #[(JV.str "this.")]) (do pure (<- JR.call l_expression "startsWith_1" #[(JV.str "globals.")]))) then
        return (<- JR.getField this "scene")
    return (<- JR.call this "owner_1" #[l_expression])


def m_stringValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.instanceOf l_value "Number") then
        let mut l_number : JV := l_value
        if JR.truth (<- JR.eq (<- JR.call l_number "doubleValue_0" #[]) (<- JR.call l_number "longValue_0" #[])) then
            return (<- JR.callStatic "Long" "toString_1" #[(<- JR.call l_number "longValue_0" #[])])
        pure ()
    return (<- JR.callStatic "String" "valueOf_1" #[l_value])


def m_variableText_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_owner : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    let mut l_open : JV := (JR.asI (<- JR.call l_path "indexOf_1" #[(JV.char 91)]))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.gt l_open (JV.int 0)) (do pure (<- JR.call l_path "endsWith_1" #[(JV.str "]")]))) (do pure (JR.not (<- JR.call l_path "contains_1" #[(JV.str "][")])))) then
        let mut l_base : JV := (<- JR.call l_path "substring_2" #[(JV.int 0), l_open])
        if JR.truth (<- JR.call (<- JR.getField this "variables") "has_2" #[l_owner, l_base]) then
            let mut l_array : JV := (<- JR.call (<- JR.getField this "variables") "get_2" #[l_owner, l_base])
            if JR.truth (<- JR.call (<- JR.call l_array "getClass_0" #[]) "isArray_0" #[]) then
                let mut l_index : JV := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.call l_path "substring_2" #[(<- JR.add l_open (JV.int 1)), (<- JR.sub (<- JR.call l_path "length_0" #[]) (JV.int 1))])])))
                if JR.truth (<- JR.cor (<- JR.lt l_index (JV.int 0)) (do pure (<- JR.ge l_index (<- JR.callStatic "Array" "getLength_1" #[l_array])))) then
                    return (JV.str "")
                return (<- JR.callStatic "GDInstructionOperands" "stringValue_1" #[(<- JR.callStatic "Array" "get_2" #[l_array, l_index])])
            pure ()
        pure ()
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "variables") "has_2" #[l_owner, l_path])) then
        return (JV.str "")
    return (<- JR.callStatic "GDInstructionOperands" "stringValue_1" #[(<- JR.call (<- JR.getField this "variables") "get_2" #[l_owner, l_path])])


def m_channel_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hue : JV := (JR.asD (JR.arg jargs 0))
    let mut l_saturation : JV := (JR.asD (JR.arg jargs 1))
    let mut l_lightness : JV := (JR.asD (JR.arg jargs 2))
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let mut l_k : JV := (JR.asD (<- JR.rem ((<- JR.add (JR.toD l_offset) (<- JR.div l_hue (JV.double 30.0)))) (JV.double 12.0)))
    let mut l_amplitude : JV := (JR.asD (<- JR.mul l_saturation (<- JR.callStatic "Math" "min_2" #[l_lightness, (<- JR.sub (JV.double 1.0) l_lightness)])))
    let mut l_factor : JV := (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int (-1)), (<- JR.callStatic "Math" "min_2" #[(JV.int 1), (<- JR.callStatic "Math" "min_2" #[(<- JR.sub l_k (JV.double 3.0)), (<- JR.sub (JV.double 9.0) l_k)])])]))
    return (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JV.double 255.0) ((<- JR.sub l_lightness (<- JR.mul l_amplitude l_factor))))])))


def m_rgbMean_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_arguments : JV := (JR.arg jargs 0)
    let mut l_last : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arguments, (JV.str ",")]))
    let mut l_first : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[(<- JR.call l_arguments "substring_2" #[(JV.int 0), l_last]), (JV.str ",")]))
    let mut l_low : JV := (JR.asI (<- JR.callStatic "GDRichText" "rgb_1" #[(<- JR.call this "text_1" #[(<- JR.call l_arguments "substring_2" #[(JV.int 0), l_first])])]))
    let mut l_high : JV := (JR.asI (<- JR.callStatic "GDRichText" "rgb_1" #[(<- JR.call this "text_1" #[(<- JR.call l_arguments "substring_2" #[(<- JR.add l_first (JV.int 1)), l_last])])]))
    let mut l_ratio : JV := (JR.asD (<- JR.call this "number_1" #[(<- JR.call l_arguments "substring_1" #[(<- JR.add l_last (JV.int 1))])]))
    let mut l_color : JV := (<- JR.new "StringBuilder" #[])
    if true then
        let mut l_shift : JV := (JR.asI (JV.int 16))
        repeat
            if !(JR.truth (<- JR.ge l_shift (JV.int 0))) then break
            if JR.truth (<- JR.lt l_shift (JV.int 16)) then
                let _ := (<- JR.call l_color "append_1" #[(JV.char 59)])
                pure ()
            let mut l_a : JV := (JR.asI (<- JR.band ((<- JR.ushr l_low l_shift)) (JV.int 255)))
            let mut l_b : JV := (JR.asI (<- JR.band ((<- JR.ushr l_high l_shift)) (JV.int 255)))
            let _ := (<- JR.call l_color "append_1" #[(<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 255), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (JR.toD l_a) (<- JR.mul l_ratio (JR.toD ((<- JR.sub l_b l_a)))))]))])])])
            l_shift := (JR.castLike l_shift (<- JR.sub l_shift (JV.int 8)))
            pure ()
        pure ()
    return (<- JR.call l_color "toString_0" #[])


def m_hslToRgb_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_arguments : JV := (JR.arg jargs 0)
    let mut l_last : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arguments, (JV.str ",")]))
    if JR.truth (<- JR.le l_last (JV.int 0)) then
        throw (<- JR.new "IllegalArgumentException" #[(JV.str "Expected HSL components")])
    let mut l_first : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[(<- JR.call l_arguments "substring_2" #[(JV.int 0), l_last]), (JV.str ",")]))
    if JR.truth (<- JR.cor (<- JR.le l_first (JV.int 0)) (do pure (<- JR.ge (<- JR.callStatic "GDInstructionOperands" "operator_2" #[(<- JR.call l_arguments "substring_2" #[(JV.int 0), l_first]), (JV.str ",")]) (JV.int 0)))) then
        throw (<- JR.new "IllegalArgumentException" #[(JV.str "Expected three HSL components")])
    let mut l_hue : JV := (JR.asD (<- JR.rem ((<- JR.add (<- JR.rem (<- JR.call this "number_1" #[(<- JR.call l_arguments "substring_2" #[(JV.int 0), l_first])]) (JV.double 360.0)) (JV.double 360.0))) (JV.double 360.0)))
    let mut l_saturation : JV := (JR.asD (<- JR.div (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 100), (<- JR.call this "number_1" #[(<- JR.call l_arguments "substring_2" #[(<- JR.add l_first (JV.int 1)), l_last])])])]) (JV.int 100)))
    let mut l_lightness : JV := (JR.asD (<- JR.div (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 100), (<- JR.call this "number_1" #[(<- JR.call l_arguments "substring_1" #[(<- JR.add l_last (JV.int 1))])])])]) (JV.int 100)))
    return (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.callStatic "GDInstructionOperands" "channel_4" #[l_hue, l_saturation, l_lightness, (JV.int 0)]) (JV.str ";")) (<- JR.callStatic "GDInstructionOperands" "channel_4" #[l_hue, l_saturation, l_lightness, (JV.int 8)])) (JV.str ";")) (<- JR.callStatic "GDInstructionOperands" "channel_4" #[l_hue, l_saturation, l_lightness, (JV.int 4)]))


def m_cameraLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_arguments : JV := (JR.arg jargs 0)
    let mut l_comma : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arguments, (JV.str ",")]))
    return (<- JR.call this "text_1" #[(<- JR.cond (<- JR.lt l_comma (JV.int 0)) (do pure l_arguments) (do pure (<- JR.call l_arguments "substring_2" #[(JV.int 0), l_comma])))])


def m_structurePath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raw : JV := (JR.arg jargs 0)
    let mut l_path : JV := (<- JR.callStatic "GDInstructionOperands" "path_1" #[l_raw])
    let mut l_result : JV := (<- JR.new "StringBuilder" #[])
    let mut l_start : JV := (JR.asI (JV.int 0))
    let mut l_open : JV := (JR.asI (<- JR.call l_path "indexOf_1" #[(JV.char 91)]))
    repeat
        if !(JR.truth (<- JR.ge l_open (JV.int 0))) then break
        let mut l_end : JV := (JR.asI (<- JR.call l_path "indexOf_2" #[(JV.char 93), l_open]))
        if JR.truth (<- JR.eq l_end (JV.int (-1))) then
            return l_path
        let mut l_identifier : JV := (<- JR.call l_path "substring_2" #[(<- JR.add l_open (JV.int 1)), l_end])
        let mut l_base : JV := (<- JR.call l_path "substring_2" #[(JV.int 0), l_open])
        let mut l_arrayOwner : JV := (<- JR.call this "owner_1" #[l_base])
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.eq l_start (JV.int 0)) (do pure (<- JR.call (<- JR.getField this "variables") "has_2" #[l_arrayOwner, l_base]))) (do pure (<- JR.call (<- JR.call (<- JR.call (<- JR.getField this "variables") "get_2" #[l_arrayOwner, l_base]) "getClass_0" #[]) "isArray_0" #[]))) then
            let _ := (<- JR.call (<- JR.call (<- JR.call l_result "append_1" #[l_base]) "append_1" #[(JV.char 46)]) "append_1" #[(JR.toI (<- JR.call this "number_1" #[l_identifier]))])
            pure ()
        else
            if JR.truth (<- JR.cand (<- JR.gt (<- JR.call l_identifier "indexOf_1" #[(JV.char 46)]) (JV.int 0)) (do pure (JR.not (<- JR.call l_identifier "startsWith_1" #[(JV.str "\"")])))) then
                let _ := (<- JR.call (<- JR.call (<- JR.call l_result "append_3" #[l_path, l_start, l_open]) "append_1" #[(JV.char 46)]) "append_1" #[(<- JR.call this "text_1" #[l_identifier])])
                pure ()
            else
                if JR.truth (<- JR.call (<- JR.getField this "arguments") "containsKey_1" #[l_identifier]) then
                    let _ := (<- JR.call (<- JR.call (<- JR.call l_result "append_3" #[l_path, l_start, l_open]) "append_1" #[(JV.char 46)]) "append_1" #[(<- JR.call (<- JR.getField this "arguments") "get_1" #[l_identifier])])
                    pure ()
                else
                    if JR.truth (<- JR.cor (<- JR.call l_identifier "startsWith_1" #[(JV.str "\"")]) (do pure (<- JR.call l_identifier "endsWith_1" #[(JV.str ")")]))) then
                        let _ := (<- JR.call (<- JR.call (<- JR.call l_result "append_3" #[l_path, l_start, l_open]) "append_1" #[(JV.char 46)]) "append_1" #[(<- JR.call this "text_1" #[l_identifier])])
                        pure ()
                    else
                        let _ := (<- JR.call (<- JR.call (<- JR.call l_result "append_3" #[l_path, l_start, l_open]) "append_1" #[(JV.char 46)]) "append_1" #[l_identifier])
                        pure ()
        l_start := (JR.asI (<- JR.add l_end (JV.int 1)))
        l_open := (JR.asI (<- JR.call l_path "indexOf_2" #[(JV.char 91), l_start]))
        pure ()
    return (<- JR.call (<- JR.call l_result "append_1" #[(<- JR.call l_path "substring_1" #[l_start])]) "toString_0" #[])


def m_objectText_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_field : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "collect_2" #[l_name, (<- JR.getField this "other")])
    if JR.truth (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) then
        return (JV.str "")
    let mut l_owner : JV := (<- JR.getField (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")]) "gdObject")
    return (<- JR.cond (<- JR.call (<- JR.getField this "variables") "has_2" #[l_owner, l_field]) (do pure (<- JR.call this "variableText_2" #[l_owner, l_field])) (do pure (JV.str "")))


def m_choose_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_argument : JV := (JR.arg jargs 0)
    let mut l_choices : JV := (<- JR.call (<- JR.call this "text_1" #[l_argument]) "split_2" #[(JV.str ","), (JV.int (-1))])
    return (<- JR.aget l_choices (<- JR.call (<- JR.getField this "util") "Random_1" #[(<- JR.sub (<- JR.alen l_choices) (JV.int 1))]))


def m_parseChoice_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raw : JV := (JR.arg jargs 0)
    let mut l_value : JV := (<- JR.call l_raw "trim_0" #[])
    let mut l_index : JV := (JR.asI (<- JR.cond (<- JR.cor (<- JR.call l_value "startsWith_1" #[(JV.str "+")]) (do pure (<- JR.call l_value "startsWith_1" #[(JV.str "-")]))) (do pure (JV.int 1)) (do pure (JV.int 0))))
    let mut l_start : JV := (JR.asI l_index)
    repeat
        if !(JR.truth (<- JR.cand (<- JR.cand (<- JR.lt l_index (<- JR.call l_value "length_0" #[])) (do pure (<- JR.ge (<- JR.call l_value "charAt_1" #[l_index]) (JV.char 48)))) (do pure (<- JR.le (<- JR.call l_value "charAt_1" #[l_index]) (JV.char 57))))) then break
        l_index := (JR.inc l_index)
        pure ()
    let mut l_digits : JV := (JR.asI (<- JR.sub l_index l_start))
    if JR.truth (<- JR.cand (<- JR.lt l_index (<- JR.call l_value "length_0" #[])) (do pure (<- JR.eq (<- JR.call l_value "charAt_1" #[l_index]) (JV.char 46)))) then
        l_index := (JR.inc l_index)
        repeat
            if !(JR.truth (<- JR.cand (<- JR.cand (<- JR.lt l_index (<- JR.call l_value "length_0" #[])) (do pure (<- JR.ge (<- JR.call l_value "charAt_1" #[l_index]) (JV.char 48)))) (do pure (<- JR.le (<- JR.call l_value "charAt_1" #[l_index]) (JV.char 57))))) then break
            l_index := (JR.inc l_index)
            l_digits := (JR.inc l_digits)
            pure ()
        pure ()
    if JR.truth (<- JR.eq l_digits (JV.int 0)) then
        return (JR.asD (<- JR.getStatic "Double" "NaN"))
    if JR.truth (<- JR.cand (<- JR.lt l_index (<- JR.call l_value "length_0" #[])) (do pure ((<- JR.cor (<- JR.eq (<- JR.call l_value "charAt_1" #[l_index]) (JV.char 69)) (do pure (<- JR.eq (<- JR.call l_value "charAt_1" #[l_index]) (JV.char 101))))))) then
        let jtemp20 : JV := l_index
        l_index := (JR.inc jtemp20)
        let mut l_exp : JV := (JR.asI jtemp20)
        if JR.truth (<- JR.cand (<- JR.lt l_index (<- JR.call l_value "length_0" #[])) (do pure ((<- JR.cor (<- JR.eq (<- JR.call l_value "charAt_1" #[l_index]) (JV.char 45)) (do pure (<- JR.eq (<- JR.call l_value "charAt_1" #[l_index]) (JV.char 43))))))) then
            l_index := (JR.inc l_index)
            pure ()
        let mut l_after : JV := (JR.asI l_index)
        repeat
            if !(JR.truth (<- JR.cand (<- JR.cand (<- JR.lt l_index (<- JR.call l_value "length_0" #[])) (do pure (<- JR.ge (<- JR.call l_value "charAt_1" #[l_index]) (JV.char 48)))) (do pure (<- JR.le (<- JR.call l_value "charAt_1" #[l_index]) (JV.char 57))))) then break
            l_index := (JR.inc l_index)
            pure ()
        if JR.truth (<- JR.eq l_index l_after) then
            l_index := (JR.asI l_exp)
            pure ()
        pure ()
    return (JR.asD (<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.call l_value "substring_2" #[(JV.int 0), l_index])]))


def m_digits_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_size : JV := (JR.asI (JR.arg jargs 1))
    let mut l_text : JV := (<- JR.callStatic "Long" "toString_1" #[l_value])
    return (<- JR.cond (<- JR.lt (<- JR.call l_text "length_0" #[]) l_size) (do pure (<- JR.concat (<- JR.call (JV.str "000") "substring_2" #[(JV.int 0), (<- JR.sub l_size (<- JR.call l_text "length_0" #[]))]) l_text)) (do pure l_text))


def m_text_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let mut l_expression : JV := (<- JR.callStatic "GDInstructionOperands" "term_1" #[l_value])
    if JR.truth (<- JR.cor (<- JR.call l_expression "isEmpty_0" #[]) (do pure (<- JR.call l_expression "equals_1" #[(JV.str "EMPTY_STRING")]))) then
        return (JV.str "")
    let mut l_plus : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_expression, (JV.str "+")]))
    if JR.truth (<- JR.gt l_plus (JV.int 0)) then
        return (<- JR.add (<- JR.call this "text_1" #[(<- JR.call l_expression "substring_2" #[(JV.int 0), l_plus])]) (<- JR.call this "text_1" #[(<- JR.call l_expression "substring_1" #[(<- JR.add l_plus (JV.int 1))])]))
    if JR.truth (<- JR.call l_expression "startsWith_1" #[(JV.str "\"")]) then
        return (<- JR.callStatic "GDInstructionOperands" "unquote_1" #[l_expression])
    if JR.truth (<- JR.call l_expression "endsWith_1" #[(JV.str ".ClickedButtonId()")]) then
        let mut l_objectName : JV := (<- JR.callStatic "GDInstructionOperands" "path_1" #[(<- JR.call l_expression "substring_2" #[(JV.int 0), (<- JR.call l_expression "indexOf_1" #[(JV.str ".ClickedButtonId()")])])])
        return (<- (do let jmap := (<- JR.getField (<- JR.getField this "state") "titleClicks"); let ja : Array JV := #[l_objectName, (JV.str "")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))
    let mut l_open : JV := (JR.asI (<- JR.call l_expression "indexOf_1" #[(JV.char 40)]))
    if JR.truth (<- JR.cand (<- JR.ge l_open (JV.int 0)) (do pure (<- JR.call l_expression "endsWith_1" #[(JV.str ")")]))) then
        let mut l_function : JV := (<- JR.call l_expression "substring_2" #[(JV.int 0), l_open])
        let mut l_arg : JV := (<- JR.call (<- JR.call l_expression "substring_2" #[(<- JR.add l_open (JV.int 1)), (<- JR.sub (<- JR.call l_expression "length_0" #[]) (JV.int 1))]) "trim_0" #[])
        if JR.truth (<- JR.call l_function "startsWith_1" #[(JV.str "DialogueTree::")]) then
            let mut l_operation : JV := (<- JR.callStatic "GDInstructionOperands" "term_1" #[(<- JR.call l_function "substring_1" #[(<- JR.call (JV.str "DialogueTree::") "length_0" #[])])])
            if JR.truth (<- JR.call (JV.str "Option") "equals_1" #[l_operation]) then
                return (<- JR.call (<- JR.getField (<- JR.getField this "state") "dialogue") "option_1" #[(JR.toI (<- JR.call this "number_1" #[l_arg]))])
            if JR.truth (<- JR.call (JV.str "OptionsCount") "equals_1" #[l_operation]) then
                return (<- JR.callStatic "Integer" "toString_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "state") "dialogue") "optionCount_0" #[])])
            return (<- JR.call (<- JR.getField (<- JR.getField this "state") "dialogue") "expression_2" #[l_operation, (<- JR.callStatic "GDInstructionOperands" "unquote_1" #[l_arg])])
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call l_function "endsWith_1" #[(JV.str ".PickedChoice")]) (do pure (<- JR.call l_function "endsWith_1" #[(JV.str ".FocusedChoice")]))) (do pure (<- JR.call l_function "endsWith_1" #[(JV.str ".Speaker")]))) (do pure (<- JR.call l_function "endsWith_1" #[(JV.str ".Portrait")]))) then
            let _ := (<- JR.call this "collect_2" #[(<- JR.call l_function "substring_2" #[(JV.int 0), (<- JR.call l_function "indexOf_1" #[(JV.char 46)])]), (<- JR.getField this "other")])
            if JR.truth (JR.not (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[])) then
                let mut l_box : JV := (<- JR.getField (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")]) "dialogueBox")
                if JR.truth (<- JR.ne l_box (<- JR.getStatic "GDDialogueBox" "EMPTY")) then
                    if JR.truth (<- JR.call l_function "endsWith_1" #[(JV.str ".PickedChoice")]) then
                        return (<- JR.call l_box "picked_1" #[(<- JR.call (<- JR.getField this "state") "frameIndex_0" #[])])
                    if JR.truth (<- JR.call l_function "endsWith_1" #[(JV.str ".FocusedChoice")]) then
                        return (<- JR.call l_box "focusedChoice_0" #[])
                    if JR.truth (<- JR.call l_function "endsWith_1" #[(JV.str ".Speaker")]) then
                        return (<- JR.call l_box "speaker_0" #[])
                    return (<- JR.call l_box "portrait_0" #[])
                pure ()
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.call l_function "endsWith_1" #[(JV.str ".SelectedItem")]) (do pure (<- JR.call l_function "endsWith_1" #[(JV.str ".LockedItemChoice")]))) (do pure (<- JR.call l_function "endsWith_1" #[(JV.str ".FocusedItem")]))) then
            let _ := (<- JR.call this "collect_2" #[(<- JR.call l_function "substring_2" #[(JV.int 0), (<- JR.call l_function "indexOf_1" #[(JV.char 46)])]), (<- JR.getField this "other")])
            if JR.truth (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) then
                return (JV.str "")
            let mut l_owner : JV := (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")])
            if JR.truth (<- JR.ne (<- JR.getField l_owner "characterSelector") (<- JR.getStatic "GDCharacterSelector" "EMPTY")) then
                if JR.truth (<- JR.call l_function "endsWith_1" #[(JV.str ".LockedItemChoice")]) then
                    return (<- JR.call (<- JR.getField l_owner "characterSelector") "lockedChoice_0" #[])
                if JR.truth (<- JR.call l_function "endsWith_1" #[(JV.str ".FocusedItem")]) then
                    return (<- JR.call (<- JR.getField l_owner "characterSelector") "focused_0" #[])
                return (<- JR.call (<- JR.getField l_owner "characterSelector") "selected_0" #[])
            return (<- JR.call this "variableText_2" #[(<- JR.getField l_owner "gdObject"), (JV.str "SelectedItemId")])
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.call l_function "endsWith_1" #[(JV.str ".ItemIcon")]) (do pure (<- JR.call l_function "endsWith_1" #[(JV.str ".EquippedItem")]))) (do pure (<- JR.call l_function "endsWith_1" #[(JV.str ".FailureReason")]))) then
            let _ := (<- JR.call this "collect_2" #[(<- JR.call l_function "substring_2" #[(JV.int 0), (<- JR.call l_function "indexOf_1" #[(JV.char 46)])]), (<- JR.getField this "other")])
            if JR.truth (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) then
                return (JV.str "")
            let mut l_shop : JV := (<- JR.getField (<- JR.call (<- JR.getField this "other") "get_1" #[(JV.int 0)]) "shop")
            if JR.truth (<- JR.call l_function "endsWith_1" #[(JV.str ".FailureReason")]) then
                return (<- JR.call l_shop "failure_0" #[])
            return (<- JR.cond (<- JR.call l_function "endsWith_1" #[(JV.str ".ItemIcon")]) (do pure (<- JR.call l_shop "image_1" #[(<- JR.call this "text_1" #[l_arg])])) (do pure (<- JR.call l_shop "equipped_1" #[(<- JR.call this "text_1" #[l_arg])])))
        if JR.truth (<- JR.cor (<- JR.call l_function "equals_1" #[(JV.str "SettingsDialog::ChoiceValue")]) (do pure (<- JR.call l_function "equals_1" #[(JV.str "SettingsDialog::this.gdUtil.ChoiceValue")]))) then
            return (<- JR.call (<- JR.getField (<- JR.getField this "state") "dialogs") "label_1" #[(<- JR.call this "text_1" #[l_arg])])
        if JR.truth (<- JR.cand (<- JR.call l_function "contains_1" #[(JV.str ".Swipe::")]) (do pure (<- JR.call l_function "endsWith_1" #[(JV.str "Average4Direction")]))) then
            return (<- JR.call (<- JR.getField (<- JR.getField this "state") "objectSwipe") "average_1" #[(JV.bool false)])
        if JR.truth (<- JR.cand (<- JR.call l_function "contains_1" #[(JV.str ".Swipe::")]) (do pure (<- JR.call l_function "endsWith_1" #[(JV.str "Average8Direction")]))) then
            return (<- JR.call (<- JR.getField (<- JR.getField this "state") "objectSwipe") "average_1" #[(JV.bool true)])
        if true then
            let jsw2 : JV := l_function
            let mut jfall2 := false
            let mut l_globalTextPath : JV := JV.null
            let mut l_comma : JV := JV.null
            let mut l_source : JV := JV.null
            let mut l_values : JV := JV.null
            let mut l_end : JV := JV.null
            let mut l_split : JV := JV.null
            let mut l_original : JV := JV.null
            let mut l_begin : JV := JV.null
            let mut l_length : JV := JV.null
            let mut l_layoutComma : JV := JV.null
            let mut l_millis : JV := JV.null
            let mut l_clock : JV := JV.null
            repeat
                if jfall2 || JR.caseOf jsw2 #[(JV.str "")] then
                    jfall2 := true
                    return (<- JR.call this "text_1" #[l_arg])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "FileSystem.DesktopPath")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "FileSystem::DesktopPath")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "FileSystem::this.gdUtil.DesktopPath")] then
                    jfall2 := true
                    return (<- JR.call (<- JR.callStatic "GDDirectories" "getInstance_0" #[]) "desktopPath_0" #[])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "FileSystem.DocumentsPath")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "FileSystem::DocumentsPath")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "FileSystem::this.gdUtil.DocumentsPath")] then
                    jfall2 := true
                    return (<- JR.call (<- JR.callStatic "GDDirectories" "getInstance_0" #[]) "documentsPath_0" #[])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "FileSystem.PathDelimiter")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "FileSystem::PathDelimiter")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "FileSystem::this.gdUtil.PathDelimiter")] then
                    jfall2 := true
                    return (<- JR.callStatic "String" "valueOf_1" #[(<- JR.callStatic "FileSystem" "PathDelimiter_0" #[])])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "LastPressedKey")] then
                    jfall2 := true
                    return (<- JR.call (<- JR.getField this "state") "lastPressedKey_0" #[])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "Toolbar::SelectedTool")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "Toolbar::this.gdUtil.SelectedTool")] then
                    jfall2 := true
                    return (<- JR.getField (<- JR.getField this "state") "selectedTool")
                if jfall2 || JR.caseOf jsw2 #[(JV.str "NewLine")] then
                    jfall2 := true
                    return (JV.str "\n")
                if jfall2 || JR.caseOf jsw2 #[(JV.str "GetArgumentAsString")] then
                    jfall2 := true
                    return (<- JR.callStatic "GDInstructionOperands" "stringValue_1" #[(<- (do let jmap := (<- JR.getField this "arguments"); let ja : Array JV := #[(<- JR.callStatic "GDInstructionOperands" "unquote_1" #[l_arg]), (JV.str "")]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv))])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "VariableString")] then
                    jfall2 := true
                    return (<- JR.call this "variableText_2" #[(<- JR.call this "scope_1" #[l_arg]), (<- JR.cond (<- JR.call l_arg "contains_1" #[(JV.str "[")]) (do pure (<- JR.call this "structurePath_1" #[l_arg])) (do pure (<- JR.callStatic "GDInstructionOperands" "path_1" #[l_arg])))])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "GlobalVariableString")] then
                    jfall2 := true
                    l_globalTextPath := (<- JR.cond (<- JR.cor (<- JR.call l_arg "contains_1" #[(JV.str "][")]) (do pure (<- JR.call l_arg "contains_1" #[(JV.str ".")]))) (do pure (<- JR.call this "structurePath_1" #[l_arg])) (do pure (<- JR.callStatic "GDInstructionOperands" "path_1" #[l_arg])))
                    if JR.truth (<- JR.call (<- JR.getField (<- JR.getField this "game") "implicitStructureStrings") "containsKey_1" #[l_globalTextPath]) then
                        return (<- JR.call (<- JR.getField (<- JR.getField this "game") "implicitStructureStrings") "get_1" #[l_globalTextPath])
                    return (<- JR.call this "variableText_2" #[(<- JR.getField this "game"), l_globalTextPath])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "Choose::RandomString")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "Choose::this.gdUtil.RandomString")] then
                    jfall2 := true
                    return (<- JR.call this "choose_1" #[l_arg])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "ArrayTools::Join")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "ArrayTools::this.gdUtil.Join")] then
                    jfall2 := true
                    l_comma := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    l_source := (<- JR.call (<- JR.call l_arg "substring_2" #[(JV.int 0), l_comma]) "trim_0" #[])
                    l_values := (<- JR.call (<- JR.getField this "variables") "get_2" #[(<- JR.call this "scope_1" #[l_source]), (<- JR.callStatic "GDInstructionOperands" "path_1" #[l_source])])
                    if JR.truth (JR.not ((<- JR.instanceOf l_values "Object"))) then
                        return (JV.str "")
                    return (<- JR.callStatic "String" "join_2" #[(<- JR.call this "text_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_comma (JV.int 1))])]), l_values])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "SubStr")] then
                    jfall2 := true
                    l_end := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    l_split := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_end]), (JV.str ",")]))
                    l_original := (<- JR.call this "text_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_split])])
                    l_begin := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.call l_original "length_0" #[]), (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(<- JR.add l_split (JV.int 1)), l_end])]))])]))
                    l_length := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (JR.toI (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_end (JV.int 1))])]))]))
                    return (<- JR.call l_original "substring_2" #[l_begin, (<- JR.add l_begin (<- JR.callStatic "Math" "min_2" #[l_length, (<- JR.sub (<- JR.call l_original "length_0" #[]) l_begin)]))])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "VoiceRecognition::RetrieveStatus")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "VoiceRecognition::this.gdUtil.RetrieveStatus")] then
                    jfall2 := true
                    return (<- JR.call (<- JR.getField (<- JR.getField this "state") "voiceRecognition") "status_0" #[])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "VoiceRecognition::RetrieveError")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "VoiceRecognition::this.gdUtil.RetrieveError")] then
                    jfall2 := true
                    return (<- JR.call (<- JR.getField (<- JR.getField this "state") "voiceRecognition") "error_0" #[])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "VoiceRecognition::RetrievetResultText")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "VoiceRecognition::this.gdUtil.RetrievetResultText")] then
                    jfall2 := true
                    return (<- JR.call (<- JR.getField (<- JR.getField this "state") "voiceRecognition") "result_0" #[])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "Gamepads::this.gdUtil.GamepadType")] then
                    jfall2 := true
                    return (<- JR.call (<- JR.getField this "state") "gamepadType_1" #[(JR.toI (<- JR.call this "number_1" #[l_arg]))])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "Gamepads::this.gdUtil.LastButtonString")] then
                    jfall2 := true
                    l_layoutComma := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    return (<- JR.call (<- JR.getField this "state") "lastGamepadButton_2" #[(JR.toI (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_layoutComma])])), (<- JR.call this "text_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_layoutComma (JV.int 1))])])])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "CommonUtils::this.gdUtil.ToLocaleString")] then
                    jfall2 := true
                    return (<- JR.call (<- JR.callStatic "NumberFormat" "getNumberInstance_0" #[]) "format_1" #[(<- JR.call this "number_1" #[l_arg])])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "TimeFormatter::ClipTime")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "TimeFormatter::this.gdUtil.ClipTime")] then
                    jfall2 := true
                    if true then
                        let mut l_seconds : JV := (JR.asJ (<- JR.callStatic "Math" "max_2" #[(JV.long 0), (<- JR.callStatic "Math" "round_1" #[(<- JR.call this "number_1" #[l_arg])])]))
                        let mut l_partial : JV := (<- JR.concat (<- JR.concat (<- JR.call this "digits_2" #[(<- JR.rem (<- JR.div l_seconds (JV.long 60)) (JV.long 60)), (JV.int 2)]) (JV.str ":")) (<- JR.call this "digits_2" #[(<- JR.rem l_seconds (JV.long 60)), (JV.int 2)]))
                        return (<- JR.cond (<- JR.lt l_seconds (JV.long 3600)) (do pure l_partial) (do pure (<- JR.concat (<- JR.concat (<- JR.call this "digits_2" #[(<- JR.div l_seconds (JV.long 3600)), (JV.int 2)]) (JV.str ":")) l_partial)))
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "TimeFormatter::this.gdUtil.SecondsToHHMMSS000")] then
                    jfall2 := true
                    l_millis := (JR.asJ (<- JR.callStatic "Math" "floorMod_2" #[(JR.toJ ((<- JR.mul (<- JR.call this "number_1" #[l_arg]) (JV.double 1000.0)))), (JV.long 86400000)]))
                    l_clock := (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.call this "digits_2" #[(<- JR.div l_millis (JV.long 3600000)), (JV.int 2)]) (JV.str ":")) (<- JR.call this "digits_2" #[(<- JR.rem (<- JR.div l_millis (JV.long 60000)) (JV.long 60)), (JV.int 2)])) (JV.str ":")) (<- JR.call this "digits_2" #[(<- JR.rem (<- JR.div l_millis (JV.long 1000)) (JV.long 60)), (JV.int 2)])) (JV.str ".")) (<- JR.call this "digits_2" #[(<- JR.rem l_millis (JV.long 1000)), (JV.int 3)]))
                    return (<- JR.cond (<- JR.lt l_millis (JV.long 3600000)) (do pure (<- JR.call l_clock "substring_1" #[(JV.int 3)])) (do pure l_clock))
                if jfall2 || JR.caseOf jsw2 #[(JV.str "PlayerAuthentication::this.gdUtil.Username")] then
                    jfall2 := true
                    return (JV.str "")
                if jfall2 || JR.caseOf jsw2 #[(JV.str "SwipeGesture::Layer")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "SwipeGesture::this.gdUtil.Layer")] then
                    jfall2 := true
                    return (<- JR.getField (<- JR.getField (<- JR.getField this "state") "swipe") "layer")
                if jfall2 || JR.caseOf jsw2 #[(JV.str "LargeNumberToString")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "ToString")] then
                    jfall2 := true
                    return (<- JR.callStatic "GDInstructionOperands" "stringValue_1" #[(<- JR.call this "number_1" #[l_arg])])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "PlayingCard::Color")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "PlayingCard::this.gdUtil.Color")] then
                    jfall2 := true
                    return (<- JR.callStatic "GDInstructionOperands" "cardColor_1" #[(<- JR.call this "number_1" #[l_arg])])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "ColorConversion::HslToRgb")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "ColorConversion::this.gdUtil.HslToRgb")] then
                    jfall2 := true
                    return (<- JR.call this "hslToRgb_1" #[l_arg])
                if jfall2 || JR.caseOf jsw2 #[(JV.str "ColorConversion::RgbMean")] then
                    jfall2 := true
                    pure ()
                if jfall2 || JR.caseOf jsw2 #[(JV.str "ColorConversion::this.gdUtil.RgbMean")] then
                    jfall2 := true
                    return (<- JR.call this "rgbMean_1" #[l_arg])
                if jfall2 || !(JR.caseOf jsw2 #[(JV.str ""), (JV.str "FileSystem.DesktopPath"), (JV.str "FileSystem::DesktopPath"), (JV.str "FileSystem::this.gdUtil.DesktopPath"), (JV.str "FileSystem.DocumentsPath"), (JV.str "FileSystem::DocumentsPath"), (JV.str "FileSystem::this.gdUtil.DocumentsPath"), (JV.str "FileSystem.PathDelimiter"), (JV.str "FileSystem::PathDelimiter"), (JV.str "FileSystem::this.gdUtil.PathDelimiter"), (JV.str "LastPressedKey"), (JV.str "Toolbar::SelectedTool"), (JV.str "Toolbar::this.gdUtil.SelectedTool"), (JV.str "NewLine"), (JV.str "GetArgumentAsString"), (JV.str "VariableString"), (JV.str "GlobalVariableString"), (JV.str "Choose::RandomString"), (JV.str "Choose::this.gdUtil.RandomString"), (JV.str "ArrayTools::Join"), (JV.str "ArrayTools::this.gdUtil.Join"), (JV.str "SubStr"), (JV.str "VoiceRecognition::RetrieveStatus"), (JV.str "VoiceRecognition::this.gdUtil.RetrieveStatus"), (JV.str "VoiceRecognition::RetrieveError"), (JV.str "VoiceRecognition::this.gdUtil.RetrieveError"), (JV.str "VoiceRecognition::RetrievetResultText"), (JV.str "VoiceRecognition::this.gdUtil.RetrievetResultText"), (JV.str "Gamepads::this.gdUtil.GamepadType"), (JV.str "Gamepads::this.gdUtil.LastButtonString"), (JV.str "CommonUtils::this.gdUtil.ToLocaleString"), (JV.str "TimeFormatter::ClipTime"), (JV.str "TimeFormatter::this.gdUtil.ClipTime"), (JV.str "TimeFormatter::this.gdUtil.SecondsToHHMMSS000"), (JV.str "PlayerAuthentication::this.gdUtil.Username"), (JV.str "SwipeGesture::Layer"), (JV.str "SwipeGesture::this.gdUtil.Layer"), (JV.str "LargeNumberToString"), (JV.str "ToString"), (JV.str "PlayingCard::Color"), (JV.str "PlayingCard::this.gdUtil.Color"), (JV.str "ColorConversion::HslToRgb"), (JV.str "ColorConversion::this.gdUtil.HslToRgb"), (JV.str "ColorConversion::RgbMean"), (JV.str "ColorConversion::this.gdUtil.RgbMean")]) then
                    jfall2 := true
                    if JR.truth (<- JR.cand (<- JR.call l_function "endsWith_1" #[(JV.str ".VariableString")]) (do pure (<- JR.lt (<- JR.getField this "selected") (<- JR.call (<- JR.getField this "selection") "size_0" #[])))) then
                        let mut l_anyType : JV := (<- JR.getField (<- JR.call (<- JR.getField this "selection") "get_1" #[(<- JR.getField this "selected")]) "gdObject")
                        if JR.truth (<- JR.call l_function "equals_1" #[(<- JR.concat (<- JR.getField l_anyType "name") (JV.str ".VariableString"))]) then
                            return (<- JR.call this "variableText_2" #[l_anyType, (<- JR.callStatic "GDInstructionOperands" "path_1" #[l_arg])])
                        pure ()
                    if JR.truth (<- JR.call l_function "endsWith_1" #[(JV.str ".AnimationName")]) then
                        let _ := (<- JR.call this "collect_2" #[(<- JR.call l_function "substring_2" #[(JV.int 0), (<- JR.sub (<- JR.call l_function "length_0" #[]) (<- JR.call (JV.str ".AnimationName") "length_0" #[]))]), (<- JR.getField this "other")])
                        if JR.truth (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) then
                            return (JV.str "")
                        let mut l_anyType : JV := (<- JR.getField (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")]) "gdObject")
                        return (<- JR.call l_anyType "getAnimationFromIndex_1" #[(<- JR.getField l_anyType "animation")])
                    if JR.truth (<- JR.call l_function "endsWith_1" #[(JV.str ".ObjectName")]) then
                        let _ := (<- JR.call this "collect_2" #[(<- JR.call l_function "substring_2" #[(JV.int 0), (<- JR.sub (<- JR.call l_function "length_0" #[]) (<- JR.call (JV.str ".ObjectName") "length_0" #[]))]), (<- JR.getField this "other")])
                        return (<- JR.cond (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) (do pure (JV.str "")) (do pure (<- JR.getField (<- JR.getField (<- JR.call (<- JR.getField this "other") "get_1" #[(JV.int 0)]) "gdObject") "name")))
                    if JR.truth (<- JR.call l_function "endsWith_1" #[(JV.str ".String")]) then
                        let _ := (<- JR.call this "collect_2" #[(<- JR.call l_function "substring_2" #[(JV.int 0), (<- JR.sub (<- JR.call l_function "length_0" #[]) (<- JR.call (JV.str ".String") "length_0" #[]))]), (<- JR.getField this "other")])
                        return (<- JR.cond (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) (do pure (JV.str "")) (do pure (<- JR.call (<- JR.call (<- JR.getField this "other") "get_1" #[(JV.int 0)]) "Text_0" #[])))
                    if JR.truth (<- JR.call l_function "endsWith_1" #[(JV.str "GDGameLayer.Text")]) then
                        let _ := (<- JR.call this "collect_2" #[(<- JR.call l_function "substring_2" #[(JV.int 0), (<- JR.sub (<- JR.call l_function "length_0" #[]) (<- JR.call (JV.str "GDGameLayer.Text") "length_0" #[]))]), (<- JR.getField this "other")])
                        return (<- JR.cond (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) (do pure (JV.str "")) (do pure (<- JR.call (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")]) "Text_0" #[])))
                    if JR.truth (<- JR.call l_function "endsWith_1" #[(JV.str ".VariableString")]) then
                        return (<- JR.call this "objectText_2" #[(<- JR.call l_function "substring_2" #[(JV.int 0), (<- JR.call l_function "indexOf_1" #[(JV.char 46)])]), l_arg])
                    if JR.truth (<- JR.cor (<- JR.call l_function "endsWith_1" #[(JV.str ".Animation::Name")]) (do pure (<- JR.call l_function "endsWith_1" #[(JV.str ".Animation::this.gdUtil.Name")]))) then
                        let _ := (<- JR.call this "collect_2" #[(<- JR.call l_function "substring_2" #[(JV.int 0), (<- JR.call l_function "indexOf_1" #[(JV.char 46)])]), (<- JR.getField this "other")])
                        if JR.truth (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) then
                            return (JV.str "")
                        let mut l_animated : JV := (<- JR.getField (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")]) "gdObject")
                        return (<- JR.call l_animated "getAnimationFromIndex_1" #[(<- JR.getField l_animated "animation")])
                    if JR.truth (<- JR.call l_function "endsWith_1" #[(JV.str ".AnimationName")]) then
                        let _ := (<- JR.call this "collect_2" #[(<- JR.call l_function "substring_2" #[(JV.int 0), (<- JR.sub (<- JR.call l_function "length_0" #[]) (<- JR.call (JV.str ".AnimationName") "length_0" #[]))]), (<- JR.getField this "other")])
                        if JR.truth (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) then
                            return (JV.str "")
                        let mut l_anyType : JV := (<- JR.getField (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")]) "gdObject")
                        return (<- JR.call l_anyType "getAnimationFromIndex_1" #[(<- JR.getField l_anyType "animation")])
                    if JR.truth (<- JR.call l_function "endsWith_1" #[(JV.str ".ObjectName")]) then
                        if JR.truth (JR.not (<- JR.call (<- JR.getField (<- JR.getField this "state") "clickedObject") "isEmpty_0" #[])) then
                            return (<- JR.getField (<- JR.getField this "state") "clickedObject")
                        let _ := (<- JR.call this "collect_2" #[(<- JR.call l_function "substring_2" #[(JV.int 0), (<- JR.sub (<- JR.call l_function "length_0" #[]) (JV.int 11))]), (<- JR.getField this "other")])
                        return (<- JR.cond (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) (do pure (JV.str "")) (do pure (<- JR.getField (<- JR.getField (<- JR.call (<- JR.getField this "other") "get_1" #[(JV.int 0)]) "gdObject") "name")))
                    if JR.truth (<- JR.call l_function "endsWith_1" #[(JV.str ".Layer")]) then
                        let mut l_name : JV := (<- JR.call l_function "substring_2" #[(JV.int 0), (<- JR.sub (<- JR.call l_function "length_0" #[]) (JV.int 6))])
                        if JR.truth (<- JR.instanceOf (<- JR.call (<- JR.getField this "arguments") "get_1" #[l_name]) "GDGameLayer") then
                            return (<- JR.getField (<- JR.getField ((<- JR.call (<- JR.getField this "arguments") "get_1" #[l_name])) "gdObject") "gdLayerName")
                        if JR.truth (<- JR.cand (<- JR.lt (<- JR.getField this "selected") (<- JR.call (<- JR.getField this "selection") "size_0" #[])) (do pure (<- JR.call l_name "equals_1" #[(<- JR.getField (<- JR.getField (<- JR.call (<- JR.getField this "selection") "get_1" #[(<- JR.getField this "selected")]) "gdObject") "name")]))) then
                            return (<- JR.getField (<- JR.getField (<- JR.call (<- JR.getField this "selection") "get_1" #[(<- JR.getField this "selected")]) "gdObject") "gdLayerName")
                        let _ := (<- JR.call this "collect_2" #[l_name, (<- JR.getField this "other")])
                        return (<- JR.cond (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) (do pure (JV.str "")) (do pure (<- JR.getField (<- JR.getField (<- JR.call (<- JR.getField this "other") "get_1" #[(JV.int 0)]) "gdObject") "gdLayerName")))
                    return (<- JR.callStatic "GDInstructionOperands" "stringValue_1" #[(<- JR.call this "number_1" #[l_expression])])
                break
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getField (<- JR.getField this "state") "eventNumbers") "containsKey_1" #[l_expression]) then
        return (<- JR.callStatic "GDInstructionOperands" "stringValue_1" #[(<- JR.call (<- JR.getField (<- JR.getField this "state") "eventNumbers") "get_1" #[l_expression])])
    if JR.truth (<- JR.call (<- JR.getField this "arguments") "containsKey_1" #[l_expression]) then
        return (<- JR.callStatic "GDInstructionOperands" "stringValue_1" #[(<- JR.call (<- JR.getField this "arguments") "get_1" #[l_expression])])
    let mut l_name : JV := (<- JR.callStatic "GDInstructionOperands" "path_1" #[l_expression])
    let mut l_separator : JV := (JR.asI (<- JR.call l_expression "indexOf_1" #[(JV.char 46)]))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt l_separator (JV.int 0)) (do pure (JR.not (<- JR.call l_expression "startsWith_1" #[(JV.str "this.")])))) (do pure (JR.not (<- JR.call l_expression "startsWith_1" #[(JV.str "globals.")])))) (do pure (JR.not (<- JR.call l_expression "startsWith_1" #[(JV.str "gameGlobals.")])))) then
        let _ := (<- JR.call this "collect_2" #[(<- JR.call l_expression "substring_2" #[(JV.int 0), l_separator]), (<- JR.getField this "other")])
        if JR.truth (JR.not (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[])) then
            let mut l_data : JV := (<- JR.getField (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")]) "gdObject")
            let mut l_property : JV := (<- JR.call l_expression "substring_1" #[(<- JR.add l_separator (JV.int 1))])
            let mut l_arrayStart : JV := (JR.asI (<- JR.call l_property "indexOf_1" #[(JV.char 91)]))
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.gt l_arrayStart (JV.int 0)) (do pure (<- JR.call l_property "endsWith_1" #[(JV.str "]")]))) (do pure (<- JR.call (<- JR.getField this "variables") "has_2" #[l_data, (<- JR.call l_property "substring_2" #[(JV.int 0), l_arrayStart])]))) then
                return (<- JR.call this "variableText_2" #[l_data, l_property])
            if JR.truth (<- JR.call (<- JR.getField this "variables") "has_2" #[l_data, l_property]) then
                return (<- JR.call this "variableText_2" #[l_data, l_property])
            pure ()
        pure ()
    let mut l_bracket : JV := (JR.asI (<- JR.call l_name "indexOf_1" #[(JV.char 91)]))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.gt l_bracket (JV.int 0)) (do pure (<- JR.call l_name "endsWith_1" #[(JV.str "]")]))) (do pure (<- JR.call (<- JR.getField this "variables") "has_2" #[(<- JR.call this "owner_1" #[l_name]), (<- JR.call l_name "substring_2" #[(JV.int 0), l_bracket])]))) then
        return (<- JR.call this "variableText_2" #[(<- JR.call this "owner_1" #[l_name]), l_name])
    let mut l_close : JV := (JR.asI (<- JR.call l_name "indexOf_2" #[(JV.str "]."), (<- JR.add l_bracket (JV.int 1))]))
    if JR.truth (<- JR.cand (<- JR.gt l_bracket (JV.int 0)) (do pure (<- JR.gt l_close l_bracket))) then
        let mut l_index : JV := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.call l_name "substring_2" #[(<- JR.add l_bracket (JV.int 1)), l_close])])))
        let mut l_field : JV := (<- JR.concat (<- JR.concat (<- JR.call l_name "substring_2" #[(JV.int 0), (<- JR.add l_bracket (JV.int 1))]) l_index) (<- JR.call l_name "substring_1" #[l_close]))
        if JR.truth (<- JR.call (<- JR.getField (<- JR.getField this "state") "structureStrings") "containsKey_1" #[l_field]) then
            return (<- JR.call (<- JR.getField (<- JR.getField this "state") "structureStrings") "get_1" #[l_field])
        let mut l_childPath : JV := (<- JR.call this "structurePath_1" #[l_field])
        let mut l_childOwner : JV := (<- JR.call this "scope_1" #[l_expression])
        if JR.truth (<- JR.call (<- JR.getField this "variables") "has_2" #[l_childOwner, l_childPath]) then
            return (<- JR.call this "variableText_2" #[l_childOwner, l_childPath])
        pure ()
    let mut l_scope : JV := (<- JR.call this "scope_1" #[l_expression])
    if JR.truth (<- JR.call (<- JR.getField this "variables") "has_2" #[l_scope, l_name]) then
        return (<- JR.call this "variableText_2" #[l_scope, l_name])
    let mut l_field : JV := (JR.asI (<- JR.call l_expression "indexOf_1" #[(JV.char 46)]))
    if JR.truth (<- JR.cand (<- JR.gt l_field (JV.int 0)) (do pure (<- JR.callStatic "Character" "isJavaIdentifierStart_1" #[(<- JR.call l_expression "charAt_1" #[(JV.int 0)])]))) then
        return (<- JR.call this "objectText_2" #[(<- JR.call l_expression "substring_2" #[(JV.int 0), l_field]), (<- JR.call l_expression "substring_1" #[(<- JR.add l_field (JV.int 1))])])
    return l_expression


def m_numericVariable_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scope : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cand (<- JR.eq l_scope (<- JR.getField this "scene")) (do pure (<- JR.call (<- JR.getField (<- JR.getField this "state") "sliderNumbers") "containsKey_1" #[l_path]))) then
        return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "sliderNumbers") "get_1" #[l_path]))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "variables") "has_2" #[l_scope, l_path])) then
        return (JR.asD (JV.double 0.0))
    let mut l_value : JV := (<- JR.call (<- JR.getField this "variables") "get_2" #[l_scope, l_path])
    if JR.truth (<- JR.instanceOf l_value "Number") then
        return (JR.asD (<- JR.call (l_value) "doubleValue_0" #[]))
    if JR.truth (<- JR.instanceOf l_value "Boolean") then
        return (JR.asD (JR.toD (<- JR.cond (<- JR.call (JV.bool true) "equals_1" #[l_value]) (do pure (JV.int 1)) (do pure (JV.int 0)))))
    let mut l_literal : JV := (<- JR.call (<- JR.call l_value "toString_0" #[]) "trim_0" #[])
    if JR.truth (<- JR.call l_literal "isEmpty_0" #[]) then
        return (JR.asD (JV.double 0.0))
    return (JR.asD (<- JR.callStatic "Double" "parseDouble_1" #[l_literal]))


def m_behaviorValue_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_function : JV := (JR.arg jargs 1)
    let mut l_argument : JV := (JR.arg jargs 2)
    let mut l_method : JV := (<- JR.call l_function "replace_2" #[(JV.str "::this.gdUtil."), (JV.str "::")])
    if JR.truth (<- JR.call l_method "contains_1" #[(JV.str ".PlayingCard::")]) then
        return (JR.asD (<- JR.callStatic "GDInstructionOperands" "cardNumber_2" #[(<- JR.call this "cardId_2" #[l_layer, (JV.str "PlayingCard")]), (<- JR.call l_method "substring_1" #[(<- JR.add (<- JR.call l_method "lastIndexOf_1" #[(JV.str "::")]) (JV.int 2))])]))
    if JR.truth (<- JR.call l_method "endsWith_1" #[(JV.str "::AimingAngle")]) then
        return (JR.asD (<- JR.call (<- JR.call (<- JR.getField l_layer "gdObject") "turret_1" #[(<- JR.call l_method "substring_2" #[(<- JR.add (<- JR.call l_method "indexOf_1" #[(JV.char 46)]) (JV.int 1)), (<- JR.call l_method "indexOf_1" #[(JV.str "::")])])]) "angle_0" #[]))
    if JR.truth (<- JR.cor (<- JR.call l_method "endsWith_1" #[(JV.str ".PathPainter::IntersectionX")]) (do pure (<- JR.call l_method "endsWith_1" #[(JV.str ".PathPainter::IntersectionY")]))) then
        if JR.truth (<- JR.call (<- JR.getField (<- JR.getField this "state") "fieldPaths") "containsKey_1" #[l_layer]) then
            let mut l_path : JV := (<- JR.call (<- JR.getField (<- JR.getField this "state") "fieldPaths") "get_1" #[l_layer])
            return (JR.asD (<- JR.cond (<- JR.call l_method "endsWith_1" #[(JV.str "IntersectionX")]) (do pure (<- JR.getField l_path "hitX")) (do pure (<- JR.getField l_path "hitY"))))
        let mut l_field : JV := (<- JR.concat (JV.str "__behavior.PathPainter.MarchingSquare") (<- JR.call l_method "substring_1" #[(<- JR.add (<- JR.call l_method "indexOf_1" #[(JV.str "::")]) (JV.int 2))]))
        if JR.truth (<- JR.call (<- JR.getField this "variables") "has_2" #[(<- JR.getField l_layer "gdObject"), l_field]) then
            return (JR.asD (<- JR.call this "numericVariable_2" #[(<- JR.getField l_layer "gdObject"), l_field]))
        pure ()
    throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Unknown behavior expression ") l_function)])


def m_groupCenter_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_group : JV := (JR.arg jargs 0)
    let mut l_horizontal : JV := (JR.arg jargs 1)
    let mut l_layers : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.call this "collect_2" #[(<- JR.call l_group "trim_0" #[]), l_layers])
    let mut l_min : JV := (JR.asD (<- JR.getStatic "Double" "POSITIVE_INFINITY"))
    let mut l_max : JV := (JR.asD (<- JR.getStatic "Double" "NEGATIVE_INFINITY"))
    for jeach6 in (<- JR.elements l_layers) do
        let mut l_layer : JV := jeach6
        if JR.truth (<- JR.call l_layer "isDestroyed_0" #[]) then
            continue
        l_min := (JR.asD (<- JR.callStatic "Math" "min_2" #[l_min, (<- JR.callStatic "GDInstructionOperands" "property_2" #[(<- JR.getField l_layer "gdObject"), (<- JR.cond l_horizontal (do pure (JV.str "BoundingBoxLeft")) (do pure (JV.str "BoundingBoxTop")))])]))
        l_max := (JR.asD (<- JR.callStatic "Math" "max_2" #[l_max, (<- JR.callStatic "GDInstructionOperands" "property_2" #[(<- JR.getField l_layer "gdObject"), (<- JR.cond l_horizontal (do pure (JV.str "BoundingBoxRight")) (do pure (JV.str "BoundingBoxBottom")))])]))
        pure ()
    return (JR.asD (<- JR.cond (<- JR.le l_min l_max) (do pure (<- JR.mul ((<- JR.add l_min l_max)) (JV.double 0.5))) (do pure (JV.int 0))))


def m_betweenPositions_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_coordinates : JV := (JR.arg jargs 0)
    let mut l_distance : JV := (JR.arg jargs 1)
    let mut l_third : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_coordinates, (JV.str ",")]))
    let mut l_second : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[(<- JR.call l_coordinates "substring_2" #[(JV.int 0), l_third]), (JV.str ",")]))
    let mut l_first : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[(<- JR.call l_coordinates "substring_2" #[(JV.int 0), l_second]), (JV.str ",")]))
    let mut l_x1 : JV := (JR.asD (<- JR.call this "number_1" #[(<- JR.call l_coordinates "substring_2" #[(JV.int 0), l_first])]))
    let mut l_y1 : JV := (JR.asD (<- JR.call this "number_1" #[(<- JR.call l_coordinates "substring_2" #[(<- JR.add l_first (JV.int 1)), l_second])]))
    let mut l_x2 : JV := (JR.asD (<- JR.call this "number_1" #[(<- JR.call l_coordinates "substring_2" #[(<- JR.add l_second (JV.int 1)), l_third])]))
    let mut l_y2 : JV := (JR.asD (<- JR.call this "number_1" #[(<- JR.call l_coordinates "substring_1" #[(<- JR.add l_third (JV.int 1))])]))
    if JR.truth l_distance then
        return (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.sub l_x2 l_x1), (<- JR.sub l_y2 l_y1)]))
    return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.sub l_y2 l_y1), (<- JR.sub l_x2 l_x1)])]))


def m_number_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let mut l_expression : JV := (<- JR.callStatic "GDInstructionOperands" "term_1" #[l_value])
    if JR.truth (<- JR.call l_expression "isEmpty_0" #[]) then
        return (JR.asD (JV.double 0.0))
    if JR.truth (<- JR.cor (<- JR.call l_expression "equals_1" #[(JV.str "gameTickTimeDelayHelper.startTime")]) (do pure (<- JR.call l_expression "equals_1" #[(JV.str "this.gameTickTimeDelayHelper.startTime")]))) then
        return (JR.asD (<- JR.getField (<- JR.getField (<- JR.getField this "util") "globalsGameTickTimeDelayHelper") "startTime"))
    try
        return (JR.asD (<- JR.callStatic "Double" "parseDouble_1" #[l_expression]))
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["NumberFormatException"]) then
            let mut l_notLiteral : JV := jex0
            pure ()
        else
            throw jex0
    let mut l_split : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_expression, (JV.str "+-")]))
    if JR.truth (<- JR.lt l_split (JV.int 0)) then
        l_split := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_expression, (JV.str "*/")]))
        pure ()
    if JR.truth (<- JR.gt l_split (JV.int 0)) then
        let mut l_left : JV := (JR.asD (<- JR.call this "number_1" #[(<- JR.call l_expression "substring_2" #[(JV.int 0), l_split])]))
        let mut l_right : JV := (JR.asD (<- JR.call this "number_1" #[(<- JR.call l_expression "substring_1" #[(<- JR.add l_split (JV.int 1))])]))
        let jsw3 : JV := (<- JR.call l_expression "charAt_1" #[l_split])
        let mut jfall3 := false
        repeat
            if jfall3 || JR.caseOf jsw3 #[(JV.char 43)] then
                jfall3 := true
                return (JR.asD (<- JR.add l_left l_right))
            if jfall3 || JR.caseOf jsw3 #[(JV.char 45)] then
                jfall3 := true
                return (JR.asD (<- JR.sub l_left l_right))
            if jfall3 || JR.caseOf jsw3 #[(JV.char 42)] then
                jfall3 := true
                return (JR.asD (<- JR.mul l_left l_right))
            if jfall3 || !(JR.caseOf jsw3 #[(JV.char 43), (JV.char 45), (JV.char 42)]) then
                jfall3 := true
                return (JR.asD (<- JR.div l_left l_right))
            break
        pure ()
    if JR.truth (<- JR.call l_expression "startsWith_1" #[(JV.str "-")]) then
        return (JR.asD (JR.neg (<- JR.call this "number_1" #[(<- JR.call l_expression "substring_1" #[(JV.int 1)])])))
    let mut l_open : JV := (JR.asI (<- JR.call l_expression "indexOf_1" #[(JV.char 40)]))
    if JR.truth (<- JR.cand (<- JR.ge l_open (JV.int 0)) (do pure (<- JR.call l_expression "endsWith_1" #[(JV.str ")")]))) then
        let mut l_function : JV := (<- JR.call l_expression "substring_2" #[(JV.int 0), l_open])
        let mut l_arg : JV := (<- JR.call l_expression "substring_2" #[(<- JR.add l_open (JV.int 1)), (<- JR.sub (<- JR.call l_expression "length_0" #[]) (JV.int 1))])
        if JR.truth (<- JR.call l_function "contains_1" #[(JV.str ".Swipe::")]) then
            return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "objectSwipe") "measure_1" #[l_function]))
        if JR.truth (<- JR.call l_function "startsWith_1" #[(JV.str "SwipeGesture::")]) then
            return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "swipe") "value_2" #[l_function, (<- JR.call (<- JR.getField this "state") "sceneTime_0" #[])]))
        if true then
            let jsw4 : JV := l_function
            let mut jfall4 := false
            let mut l_axes : JV := JV.null
            let mut l_centerX : JV := JV.null
            let mut l_mouseLayerX : JV := JV.null
            let mut l_centerY : JV := JV.null
            let mut l_mouseLayerY : JV := JV.null
            let mut l_divider : JV := JV.null
            let mut l_lhs : JV := JV.null
            let mut l_rhs : JV := JV.null
            let mut l_weight : JV := JV.null
            let mut l_boundary : JV := JV.null
            let mut l_from : JV := JV.null
            let mut l_last : JV := JV.null
            let mut l_first : JV := JV.null
            let mut l_idExpression : JV := JV.null
            let mut l_touchSeparator : JV := JV.null
            let mut l_touchId : JV := JV.null
            let mut l_moduloComma : JV := JV.null
            let mut l_divisor : JV := JV.null
            let mut l_powerComma : JV := JV.null
            let mut l_pixelComma : JV := JV.null
            let mut l_px : JV := JV.null
            let mut l_py : JV := JV.null
            let mut l_roundSeparator : JV := JV.null
            let mut l_precision : JV := JV.null
            let mut l_stepSeparator : JV := JV.null
            let mut l_limitSeparator : JV := JV.null
            let mut l_floatComma : JV := JV.null
            let mut l_comma : JV := JV.null
            let mut l_angleSeparator : JV := JV.null
            let mut l_axis : JV := JV.null
            let mut l_music : JV := JV.null
            let mut l_splitAt : JV := JV.null
            let mut l_sourceName : JV := JV.null
            let mut l_items : JV := JV.null
            let mut l_sought : JV := JV.null
            let mut l_separator : JV := JV.null
            let mut l_inventoryName : JV := JV.null
            let mut l_itemName : JV := JV.null
            let mut l_dot : JV := JV.null
            repeat
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Gamepads::GamepadCount")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Gamepads::this.gdUtil.GamepadCount")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "state") "gamepadCount_0" #[])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "SpriteMultitouchJoystick::StickAngle")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "SpriteMultitouchJoystick::this.gdUtil.StickAngle")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "SpriteMultitouchJoystick::StickForce")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "SpriteMultitouchJoystick::this.gdUtil.StickForce")] then
                    jfall4 := true
                    if true then
                        l_separator := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                        if JR.truth (<- JR.lt l_separator (JV.int 0)) then
                            return (JR.asD (JV.double 0.0))
                        return (JR.asD (<- JR.call (<- JR.getField this "state") "touchStick_3" #[(JR.toI (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_separator])])), (<- JR.call this "text_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_separator (JV.int 1))])]), (<- JR.call l_function "endsWith_1" #[(JV.str "StickAngle")])]))
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Gamepads::StickAngle")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Gamepads::this.gdUtil.StickAngle")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Gamepads::StickForce")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Gamepads::this.gdUtil.StickForce")] then
                    jfall4 := true
                    if true then
                        let mut l_stickComma : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                        return (JR.asD (<- JR.call (<- JR.getField this "state") "stick_3" #[(JR.toI (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_stickComma])])), (<- JR.call this "text_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_stickComma (JV.int 1))])]), (<- JR.call l_function "endsWith_1" #[(JV.str "StickAngle")])]))
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Gamepads::LastButtonID")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Gamepads::this.gdUtil.LastButtonID")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "state") "lastButtonId_1" #[(JR.toI (<- JR.call this "number_1" #[l_arg]))])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Gamepads::AxisValue")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Gamepads::this.gdUtil.AxisValue")] then
                    jfall4 := true
                    if true then
                        let mut l_lastComma : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                        let mut l_firstComma : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_lastComma]), (JV.str ",")]))
                        return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "state") "axisValue_3" #[(JR.toI (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_firstComma])])), (<- JR.call this "text_1" #[(<- JR.call l_arg "substring_2" #[(<- JR.add l_firstComma (JV.int 1)), l_lastComma])]), (<- JR.call this "text_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_lastComma (JV.int 1))])])])))
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "SettingsDialog::NumberValue")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "SettingsDialog::this.gdUtil.NumberValue")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "dialogs") "number_1" #[(<- JR.call this "text_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "StrFind")] then
                    jfall4 := true
                    if true then
                        l_separator := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                        if JR.truth (<- JR.lt l_separator (JV.int 0)) then
                            return (JR.asD (JR.toD (JV.int (-1))))
                        let mut l_searched : JV := (<- JR.call this "text_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_separator])])
                        return (JR.asD (<- JR.call l_searched "indexOf_1" #[(<- JR.call this "text_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_separator (JV.int 1))])])]))
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "StrLength")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.call this "text_1" #[l_arg]) "length_0" #[])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "DistanceBetweenPositions")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call this "betweenPositions_2" #[l_arg, (JV.bool true)]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "DeviceSensors::OrientationAlpha")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "DeviceSensors::this.gdUtil.OrientationAlpha")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call (<- JR.getField this "state") "orientationAlpha_0" #[]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "DeviceSensors::OrientationBeta")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "DeviceSensors::this.gdUtil.OrientationBeta")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call (<- JR.getField this "state") "orientationBeta_0" #[]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "DeviceSensors::OrientationGamma")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "DeviceSensors::this.gdUtil.OrientationGamma")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call (<- JR.getField this "state") "orientationGamma_0" #[]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "SaveState::TimeSinceLastSave")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "SaveState::this.gdUtil.TimeSinceLastSave")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "saves") "elapsed_2" #[(JV.bool true), (<- JR.call (<- JR.getField this "state") "sceneTime_0" #[])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "SaveState::TimeSinceLastLoad")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "SaveState::this.gdUtil.TimeSinceLastLoad")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "saves") "elapsed_2" #[(JV.bool false), (<- JR.call (<- JR.getField this "state") "sceneTime_0" #[])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ToRad")] then
                    jfall4 := true
                    return (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call this "number_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ToDeg")] then
                    jfall4 := true
                    return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call this "number_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "cos")] then
                    jfall4 := true
                    return (JR.asD (<- JR.callStatic "Math" "cos_1" #[(<- JR.call this "number_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "sign")] then
                    jfall4 := true
                    return (JR.asD (<- JR.callStatic "Math" "signum_1" #[(<- JR.call this "number_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "sin")] then
                    jfall4 := true
                    return (JR.asD (<- JR.callStatic "Math" "sin_1" #[(<- JR.call this "number_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "atan2")] then
                    jfall4 := true
                    l_axes := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    return (JR.asD (<- JR.callStatic "Math" "atan2_2" #[(<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_axes])]), (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_axes (JV.int 1))])])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "AngleBetweenPositions")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call this "betweenPositions_2" #[l_arg, (JV.bool false)]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "FindCenterOfObjects::CenterOfObjectsX")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "FindCenterOfObjects::CenterOfObjectsY")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY")] then
                    jfall4 := true
                    if true then
                        let _ := (<- JR.call this "collect_2" #[(<- JR.callStatic "GDInstructionOperands" "path_1" #[l_arg]), (<- JR.getField this "other")])
                        let mut l_horizontal : JV := (<- JR.call l_function "endsWith_1" #[(JV.str "X")])
                        let mut l_min : JV := (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
                        let mut l_max : JV := (JR.asI (<- JR.getStatic "Integer" "MIN_VALUE"))
                        for jeach7 in (<- JR.elements (<- JR.getField this "other")) do
                            let mut l_item : JV := jeach7
                            if JR.truth (JR.not (<- JR.call l_item "isDestroyed_0" #[])) then
                                l_min := (JR.asI (<- JR.callStatic "Math" "min_2" #[l_min, (<- JR.cond l_horizontal (do pure (<- JR.call l_item "getXP_0" #[])) (do pure (<- JR.call l_item "getYP_0" #[])))]))
                                l_max := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_max, (<- JR.cond l_horizontal (do pure (<- JR.call l_item "getX2_0" #[])) (do pure (<- JR.call l_item "getY2_0" #[])))]))
                                pure ()
                            pure ()
                        if JR.truth (<- JR.lt l_max l_min) then
                            return (JR.asD (JR.toD ((<- JR.cond l_horizontal (do pure (<- JR.add (<- JR.call (<- JR.getField this "state") "cameraLeft_1" #[(JV.str "")]) (<- JR.div (<- JR.call (<- JR.getField this "util") "SceneWindowWidth_0" #[]) (JV.int 2)))) (do pure (<- JR.add (<- JR.call (<- JR.getField this "state") "cameraTop_1" #[(JV.str "")]) (<- JR.div (<- JR.call (<- JR.getField this "util") "SceneWindowHeight_0" #[]) (JV.int 2))))))))
                        return (JR.asD (<- JR.div ((<- JR.add (JR.toD l_max) (JR.toD l_min))) (JV.double 2.0)))
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "DungeonGenerator::RoomID")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "DungeonGenerator::this.gdUtil.RoomID")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "DungeonGenerator::NeighborCount")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "DungeonGenerator::this.gdUtil.NeighborCount")] then
                    jfall4 := true
                    let _ := (<- JR.call this "collect_2" #[(<- JR.callStatic "GDInstructionOperands" "path_1" #[l_arg]), (<- JR.getField this "other")])
                    return (JR.asD (<- JR.cond (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) (do pure (JV.int 0)) (do pure (<- JR.call this "numericVariable_2" #[(<- JR.getField (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")]) "gdObject"), (<- JR.cond (<- JR.call l_function "endsWith_1" #[(JV.str "RoomID")]) (do pure (JV.str "__DungeonGenerator.RoomID")) (do pure (JV.str "__DungeonGenerator.Neighbors")))]))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MinesweeperFunctions::NeighborCount")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MinesweeperFunctions::this.gdUtil.NeighborCount")] then
                    jfall4 := true
                    let _ := (<- JR.call this "collect_2" #[(<- JR.callStatic "GDInstructionOperands" "path_1" #[l_arg]), (<- JR.getField this "other")])
                    return (JR.asD (<- JR.cond (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) (do pure (JV.int 0)) (do pure (<- JR.call this "numericVariable_2" #[(<- JR.getField (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")]) "gdObject"), (<- JR.getStatic "GDInstructionOperands" "GRID_NEIGHBORS")]))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Count")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call this "countInstances_2" #[(<- JR.callStatic "GDInstructionOperands" "path_1" #[l_arg]), (JV.bool true)])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Variable")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "VariableNumber")] then
                    jfall4 := true
                    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call l_arg "contains_1" #[(JV.str "][")]) (do pure (<- JR.call l_arg "contains_1" #[(JV.str "].")]))) (do pure (<- JR.call l_arg "contains_1" #[(JV.str ".VariableString(")]))) (do pure (<- JR.call l_arg "contains_1" #[(JV.str "[\"")]))) then
                        return (JR.asD (<- JR.call this "numericVariable_2" #[(<- JR.call this "scope_1" #[l_arg]), (<- JR.call this "structurePath_1" #[l_arg])]))
                    return (JR.asD (<- JR.call this "number_1" #[l_arg]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "GlobalVariable")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call this "numericVariable_2" #[(<- JR.getField this "game"), (<- JR.callStatic "GDInstructionOperands" "path_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "GetArgumentAsNumber")] then
                    jfall4 := true
                    if true then
                        let mut l_argument : JV := (<- JR.call (<- JR.call (<- (do let jmap := (<- JR.getField this "arguments"); let ja : Array JV := #[(<- JR.callStatic "GDInstructionOperands" "unquote_1" #[l_arg]), (JV.int 0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)) "toString_0" #[]) "trim_0" #[])
                        return (JR.asD (<- JR.cond (<- JR.call l_argument "isEmpty_0" #[]) (do pure (JV.double 0.0)) (do pure (<- JR.callStatic "Double" "parseDouble_1" #[l_argument]))))
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "SceneWindowWidth")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CameraWidth")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "util") "SceneWindowWidth_0" #[])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ScreenHeight")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "SceneWindowHeight")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CameraHeight")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "util") "SceneWindowHeight_0" #[])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MouseX")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CursorX")] then
                    jfall4 := true
                    l_centerX := (JR.asD (<- JR.div (JR.toD (<- JR.call (<- JR.getField this "util") "SceneWindowWidth_0" #[])) (JV.double 2.0)))
                    l_mouseLayerX := (<- JR.call this "cameraLayer_1" #[l_arg])
                    return (JR.asD (<- JR.add (<- JR.add (JR.toD (<- JR.call (<- JR.getField this "state") "projectedOrigin_2" #[l_mouseLayerX, (JV.bool true)])) l_centerX) (<- JR.div ((<- JR.sub (JR.toD (<- JR.call (<- JR.getField this "util") "MouseX_0" #[])) l_centerX)) (<- JR.call (<- JR.getField this "state") "cameraZoom_1" #[l_mouseLayerX]))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MouseY")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CursorY")] then
                    jfall4 := true
                    l_centerY := (JR.asD (<- JR.div (JR.toD (<- JR.call (<- JR.getField this "util") "SceneWindowHeight_0" #[])) (JV.double 2.0)))
                    l_mouseLayerY := (<- JR.call this "cameraLayer_1" #[l_arg])
                    return (JR.asD (<- JR.add (<- JR.add (JR.toD (<- JR.call (<- JR.getField this "state") "projectedOrigin_2" #[l_mouseLayerY, (JV.bool false)])) l_centerY) (<- JR.div ((<- JR.sub (JR.toD (<- JR.call (<- JR.getField this "util") "MouseY_0" #[])) l_centerY)) (<- JR.call (<- JR.getField this "state") "cameraZoom_1" #[l_mouseLayerY]))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "min")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "max")] then
                    jfall4 := true
                    l_divider := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    l_lhs := (JR.asD (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_divider])]))
                    l_rhs := (JR.asD (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_divider (JV.int 1))])]))
                    return (JR.asD (<- JR.cond (<- JR.call (JV.str "min") "equals_1" #[l_function]) (do pure (<- JR.callStatic "Math" "min_2" #[l_lhs, l_rhs])) (do pure (<- JR.callStatic "Math" "max_2" #[l_lhs, l_rhs]))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "lerp")] then
                    jfall4 := true
                    l_weight := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    l_boundary := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_weight]), (JV.str ",")]))
                    l_from := (JR.asD (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_boundary])]))
                    return (JR.asD (<- JR.add l_from (<- JR.mul ((<- JR.sub (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(<- JR.add l_boundary (JV.int 1)), l_weight])]) l_from)) (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_weight (JV.int 1))])]))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "clamp")] then
                    jfall4 := true
                    l_last := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    l_first := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_last]), (JV.str ",")]))
                    return (JR.asD (<- JR.callStatic "Math" "max_2" #[(<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(<- JR.add l_first (JV.int 1)), l_last])]), (<- JR.callStatic "Math" "min_2" #[(<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_last (JV.int 1))])]), (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_first])])])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "PinchGesture::CurrentCenterX")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "PinchGesture::this.gdUtil.CurrentCenterX")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call (<- JR.getField this "state") "pinchCenter_2" #[(JV.bool true), (<- JR.call this "text_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "PinchGesture::CurrentCenterY")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "PinchGesture::this.gdUtil.CurrentCenterY")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call (<- JR.getField this "state") "pinchCenter_2" #[(JV.bool false), (<- JR.call this "text_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "StartedTouchOrMouseCount")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "StartedTouchCount")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "state") "startedTouches_0" #[])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "StartedTouchOrMouseId")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "StartedTouchId")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "state") "startedId_1" #[(JR.toI (<- JR.call this "number_1" #[l_arg]))])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "TouchX")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "TouchY")] then
                    jfall4 := true
                    l_idExpression := l_arg
                    l_touchSeparator := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_idExpression, (JV.str ",")]))
                    repeat
                        if !(JR.truth (<- JR.ge l_touchSeparator (JV.int 0))) then break
                        l_idExpression := (<- JR.call l_idExpression "substring_2" #[(JV.int 0), l_touchSeparator])
                        l_touchSeparator := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_idExpression, (JV.str ",")]))
                        pure ()
                    l_touchId := (JR.asI (JR.toI (<- JR.call this "number_1" #[l_idExpression])))
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "state") "touchCoordinate_2" #[l_touchId, (<- JR.call (JV.str "TouchX") "equals_1" #[l_function])])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ToNumber")] then
                    jfall4 := true
                    try
                        return (JR.asD (<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.call this "text_1" #[l_arg])]))
                    catch jex1 =>
                        if (<- JR.isInstanceOfAny jex1 #["NumberFormatException"]) then
                            let mut l_invalid : JV := jex1
                            return (JR.asD (JV.double 0.0))
                        else
                            throw jex1
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "sqrt")] then
                    jfall4 := true
                    return (JR.asD (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.call this "number_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "mod")] then
                    jfall4 := true
                    l_moduloComma := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    l_divisor := (JR.asD (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_moduloComma (JV.int 1))])]))
                    return (JR.asD (<- JR.cond (<- JR.eq l_divisor (JV.double 0.0)) (do pure (JV.int 0)) (do pure (<- JR.rem (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_moduloComma])]) l_divisor))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "pow")] then
                    jfall4 := true
                    l_powerComma := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    return (JR.asD (<- JR.callStatic "Math" "pow_2" #[(<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_powerComma])]), (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_powerComma (JV.int 1))])])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "floor")] then
                    jfall4 := true
                    return (JR.asD (<- JR.callStatic "Math" "floor_1" #[(<- JR.call this "number_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ReadPixels::this.gdUtil.ReadPixelRed")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ReadPixels::this.gdUtil.ReadPixelGreen")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ReadPixels::this.gdUtil.ReadPixelBlue")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ReadPixels::this.gdUtil.ReadPixelAlpha")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ReadPixels::ReadPixelRed")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ReadPixels::ReadPixelGreen")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ReadPixels::ReadPixelBlue")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ReadPixels::ReadPixelAlpha")] then
                    jfall4 := true
                    l_pixelComma := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    l_px := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_pixelComma])])))
                    l_py := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_pixelComma (JV.int 1))])])))
                    return (JR.asD (<- JR.call (<- JR.getField this "state") "channel_3" #[l_function, l_px, l_py]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "roundTo")] then
                    jfall4 := true
                    l_roundSeparator := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    l_precision := (JR.asD (<- JR.callStatic "Math" "pow_2" #[(JV.int 10), (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_roundSeparator (JV.int 1))])])]))
                    return (JR.asD (<- JR.div (<- JR.callStatic "Math" "floor_1" #[(<- JR.add (<- JR.mul (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_roundSeparator])]) l_precision) (JV.double 0.5))]) l_precision))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "round")] then
                    jfall4 := true
                    return (JR.asD (<- JR.callStatic "Math" "floor_1" #[(<- JR.add (<- JR.call this "number_1" #[l_arg]) (JV.double 0.5))]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ceil")] then
                    jfall4 := true
                    return (JR.asD (<- JR.callStatic "Math" "ceil_1" #[(<- JR.call this "number_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call this "groupCenter_2" #[l_arg, (<- JR.call l_function "endsWith_1" #[(JV.str "X")])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "PlayingCard::Value")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "PlayingCard::this.gdUtil.Value")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "PlayingCard::SuiteId")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "PlayingCard::this.gdUtil.SuiteId")] then
                    jfall4 := true
                    return (JR.asD (<- JR.callStatic "GDInstructionOperands" "cardNumber_2" #[(<- JR.call this "number_1" #[l_arg]), (<- JR.call (<- JR.call l_function "substring_1" #[(<- JR.add (<- JR.call l_function "lastIndexOf_1" #[(JV.str "::")]) (JV.int 2))]) "replace_2" #[(JV.str "this.gdUtil."), (JV.str "")])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "PlayingCard::Count")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "PlayingCard::this.gdUtil.Count")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.mul (<- JR.getStatic "GDInstructionOperands" "RANKS_PER_SUIT") (<- JR.getStatic "GDInstructionOperands" "SUITS"))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "RectangleMovement::DistanceToClosestEdge")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "RectangleMovement::this.gdUtil.DistanceToClosestEdge")] then
                    jfall4 := true
                    if true then
                        let mut l_edgeSeparator : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                        if JR.truth (<- JR.lt l_edgeSeparator (JV.int 0)) then
                            return (JR.asD (JV.double 0.0))
                        let _ := (<- JR.call this "rectangleObjects_1" #[(<- JR.call (<- JR.call l_arg "substring_2" #[(JV.int 0), l_edgeSeparator]) "trim_0" #[])])
                        if JR.truth (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) then
                            return (JR.asD (JV.double 0.0))
                        let mut l_center : JV := (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")])
                        let _ := (<- JR.call this "rectangleObjects_1" #[(<- JR.call (<- JR.call l_arg "substring_1" #[(<- JR.add l_edgeSeparator (JV.int 1))]) "trim_0" #[])])
                        if JR.truth (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) then
                            return (JR.asD (JV.double 0.0))
                        return (JR.asD (<- JR.callStatic "GDInstructionOperands" "distanceToClosestEdge_2" #[l_center, (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")])]))
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "PlayingCard::MaxValue")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "PlayingCard::this.gdUtil.MaxValue")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.sub (<- JR.getStatic "GDInstructionOperands" "RANKS_PER_SUIT") (JV.int 1))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CurvedMovement::PathEndX")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CurvedMovement::PathEndY")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CurvedMovement::this.gdUtil.PathEndX")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CurvedMovement::this.gdUtil.PathEndY")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "curves") "endpoint_2" #[(<- JR.call this "text_1" #[l_arg]), (<- JR.call l_function "endsWith_1" #[(JV.str "X")])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "XFromAngleAndDistance")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "YFromAngleAndDistance")] then
                    jfall4 := true
                    if true then
                        l_splitAt := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                        if JR.truth (<- JR.lt l_splitAt (JV.int 0)) then
                            throw (<- JR.new "IllegalArgumentException" #[(JV.str "Expected angle and distance")])
                        let mut l_radians : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_splitAt])])]))
                        let mut l_distance : JV := (JR.asD (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_splitAt (JV.int 1))])]))
                        return (JR.asD (<- JR.mul l_distance ((<- JR.cond (<- JR.call l_function "startsWith_1" #[(JV.str "X")]) (do pure (<- JR.callStatic "Math" "cos_1" #[l_radians])) (do pure (<- JR.callStatic "Math" "sin_1" #[l_radians]))))))
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Choose::RandomNumber")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Choose::this.gdUtil.RandomNumber")] then
                    jfall4 := true
                    return (JR.asD (<- JR.callStatic "GDInstructionOperands" "parseChoice_1" #[(<- JR.call this "choose_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "RandomWithStep")] then
                    jfall4 := true
                    l_stepSeparator := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    l_limitSeparator := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_stepSeparator]), (JV.str ",")]))
                    return (JR.asD (<- JR.call (<- JR.getField this "util") "RandomWithStep_3" #[(JR.toI (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_limitSeparator])])), (JR.toI (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(<- JR.add l_limitSeparator (JV.int 1)), l_stepSeparator])])), (JR.toI (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_stepSeparator (JV.int 1))])]))]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Noise::Seed")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Noise::this.gdUtil.Seed")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField (<- JR.getField this "state") "noise") "seed_0" #[])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Noise::Simplex2")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Noise::this.gdUtil.Simplex2")] then
                    jfall4 := true
                    if true then
                        let mut l_noiseSeparator : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                        return (JR.asD (<- JR.call (<- JR.getField this "state") "noise2d_3" #[(JV.str ""), (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_noiseSeparator])]), (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_noiseSeparator (JV.int 1))])])]))
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Noise::Noise2d")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Noise::this.gdUtil.Noise2d")] then
                    jfall4 := true
                    if true then
                        let mut l_noiseSecondComma : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                        let mut l_noiseFirstComma : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_noiseSecondComma]), (JV.str ",")]))
                        let mut l_generator : JV := (<- JR.call this "text_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_noiseFirstComma])])
                        return (JR.asD (<- JR.call (<- JR.getField this "state") "noise2d_3" #[l_generator, (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(<- JR.add l_noiseFirstComma (JV.int 1)), l_noiseSecondComma])]), (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_noiseSecondComma (JV.int 1))])])]))
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ExtendedMath::Map")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ExtendedMath::this.gdUtil.Map")] then
                    jfall4 := true
                    if true then
                        let mut l_numbers : JV := (<- JR.newArray "D" 1 #[(JV.int 5)])
                        let mut l_end : JV := (JR.asI (<- JR.call l_arg "length_0" #[]))
                        if true then
                            let mut l_index : JV := (JR.asI (JV.int 4))
                            repeat
                                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                                let mut l_start : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_end]), (JV.str ",")]))
                                JR.aset l_numbers l_index (JR.asD (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(<- JR.add l_start (JV.int 1)), l_end])]))
                                l_end := (JR.asI l_start)
                                l_index := (JR.dec l_index)
                                pure ()
                            pure ()
                        if JR.truth (<- JR.eq (<- JR.aget l_numbers (JV.int 2)) (<- JR.aget l_numbers (JV.int 1))) then
                            return (JR.asD (<- JR.aget l_numbers (JV.int 3)))
                        return (JR.asD (<- JR.add (<- JR.aget l_numbers (JV.int 3)) (<- JR.div (<- JR.mul ((<- JR.sub (<- JR.aget l_numbers (JV.int 0)) (<- JR.aget l_numbers (JV.int 1)))) ((<- JR.sub (<- JR.aget l_numbers (JV.int 4)) (<- JR.aget l_numbers (JV.int 3))))) ((<- JR.sub (<- JR.aget l_numbers (JV.int 2)) (<- JR.aget l_numbers (JV.int 1)))))))
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "RandomFloat")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "util") "RandomFloat_1" #[(<- JR.call this "number_1" #[l_arg])])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "RandomFloatInRange")] then
                    jfall4 := true
                    l_floatComma := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "util") "RandomFloatInRange_2" #[(<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_floatComma])]), (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_floatComma (JV.int 1))])])])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "RandomInRange")] then
                    jfall4 := true
                    l_comma := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "util") "RandomInRange_2" #[(JR.toI (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_comma])])), (JR.toI (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_comma (JV.int 1))])]))])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Random")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call (<- JR.getField this "util") "Random_1" #[(JR.toI (<- JR.call this "number_1" #[l_arg]))]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "DialogueTree::OptionsCount")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "DialogueTree::this.gdUtil.OptionsCount")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField (<- JR.getField this "state") "dialogue") "optionCount_0" #[])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "AngleDifference")] then
                    jfall4 := true
                    l_angleSeparator := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    return (JR.asD (<- JR.callStatic "Math" "IEEEremainder_2" #[(<- JR.sub (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_angleSeparator])]) (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_angleSeparator (JV.int 1))])])), (JV.double 360.0)]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "exp")] then
                    jfall4 := true
                    return (JR.asD (<- JR.callStatic "Math" "exp_1" #[(<- JR.call this "number_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "abs")] then
                    jfall4 := true
                    return (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.call this "number_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MousePointerLock::MovementX")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MousePointerLock::this.gdUtil.MovementX")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MousePointerLock::MovementY")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MousePointerLock::this.gdUtil.MovementY")] then
                    jfall4 := true
                    let _ := (<- JR.call (<- JR.getField (<- JR.getField this "state") "relativePointer") "hover_2" #[(<- JR.call (<- JR.getField this "util") "MouseX_0" #[]), (<- JR.call (<- JR.getField this "util") "MouseY_0" #[])])
                    return (JR.asD (<- JR.cond (<- JR.call l_function "endsWith_1" #[(JV.str "MovementX")]) (do pure (<- JR.getField (<- JR.getField (<- JR.getField this "state") "relativePointer") "dx")) (do pure (<- JR.getField (<- JR.getField (<- JR.getField this "state") "relativePointer") "dy"))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MousePointerLock::TouchSpeedFactor")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MousePointerLock::this.gdUtil.TouchSpeedFactor")] then
                    jfall4 := true
                    return (JR.asD (<- JR.getField (<- JR.getField (<- JR.getField this "state") "relativePointer") "touchSpeed"))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MousePointerLock::TouchX")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MousePointerLock::this.gdUtil.TouchX")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MousePointerLock::TouchY")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MousePointerLock::this.gdUtil.TouchY")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "state") "touchCoordinate_2" #[(JR.toI (<- JR.call this "number_1" #[l_arg])), (<- JR.call l_function "endsWith_1" #[(JV.str "TouchX")])])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "WithThreeJS::this.gdUtil.CameraAngle")] then
                    jfall4 := true
                    l_axis := (<- JR.call this "text_1" #[l_arg])
                    if JR.truth (<- JR.call (JV.str "X") "equals_1" #[l_axis]) then
                        return (JR.asD (JR.neg (<- JR.callStatic "Math" "IEEEremainder_2" #[(<- JR.getField (<- JR.getField this "state") "cameraPitch"), (JV.int 360)])))
                    if JR.truth (<- JR.call (JV.str "Y") "equals_1" #[l_axis]) then
                        return (JR.asD (<- JR.callStatic "Math" "IEEEremainder_2" #[(<- JR.getField (<- JR.getField this "state") "cameraYaw"), (JV.int 360)]))
                    throw (<- JR.new "UnsupportedOperationException" #[(<- JR.concat (JV.str "Camera axis ") l_axis)])
                if jfall4 || JR.caseOf jsw4 #[(JV.str "TimerElapsedTime")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call (<- JR.getField this "state") "timerSeconds_1" #[(<- JR.call this "text_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Raycaster3D::IntersectionX")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Raycaster3D::this.gdUtil.IntersectionX")] then
                    jfall4 := true
                    return (JR.asD (<- JR.getField (<- JR.getField this "state") "intersectionX"))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Raycaster3D::IntersectionY")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Raycaster3D::this.gdUtil.IntersectionY")] then
                    jfall4 := true
                    return (JR.asD (<- JR.getField (<- JR.getField this "state") "intersectionY"))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ColorConversion::Hue")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ColorConversion::this.gdUtil.Hue")] then
                    jfall4 := true
                    return (JR.asD (<- JR.mul (<- JR.getField (<- JR.new "GDRecolorizer_Hsl" #[(<- JR.callStatic "GDInstruction" "tintColor_1" #[(<- JR.call this "text_1" #[l_arg])])]) "hue") (JV.double 360.0)))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ColorConversion::Saturation")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ColorConversion::this.gdUtil.Saturation")] then
                    jfall4 := true
                    return (JR.asD (<- JR.mul (<- JR.getField (<- JR.new "GDRecolorizer_Hsl" #[(<- JR.callStatic "GDInstruction" "tintColor_1" #[(<- JR.call this "text_1" #[l_arg])])]) "saturation") (JV.double 100.0)))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ColorConversion::Lightness")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ColorConversion::this.gdUtil.Lightness")] then
                    jfall4 := true
                    return (JR.asD (<- JR.mul (<- JR.getField (<- JR.new "GDRecolorizer_Hsl" #[(<- JR.callStatic "GDInstruction" "tintColor_1" #[(<- JR.call this "text_1" #[l_arg])])]) "lightness") (JV.double 100.0)))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "LinkTools::CostSum")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "LinkTools::this.gdUtil.CostSum")] then
                    jfall4 := true
                    let _ := (<- JR.call this "collect_2" #[(<- JR.call l_arg "trim_0" #[]), (<- JR.getField this "other")])
                    if JR.truth (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) then
                        return (JR.asD (JV.double 0.0))
                    return (JR.asD (<- JR.call this "numericVariable_2" #[(<- JR.getField (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")]) "gdObject"), (<- JR.getStatic "GDLinkedGrid" "DISTANCE")]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "FPS::FPS")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "FPS::PreciseFPS")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call (<- JR.getField this "state") "frameRate_0" #[]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "TimeDelta")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call (<- JR.getField this "util") "TimeDelta_0" #[]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "SoundChannelVolume")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MusicChannelVolume")] then
                    jfall4 := true
                    if true then
                        let mut l_volumeChannel : JV := (<- JR.call ((<- JR.cond (<- JR.call (JV.str "SoundChannelVolume") "equals_1" #[l_function]) (do pure (<- JR.getField (<- JR.getField this "game") "soundChannels")) (do pure (<- JR.getField (<- JR.getField this "game") "musicChannels")))) "get_1" #[(JR.toI (<- JR.call this "number_1" #[l_arg]))])
                        return (JR.asD (<- JR.cond (<- JR.eq l_volumeChannel JV.null) (do pure (JV.int 0)) (do pure (<- JR.add (JR.toD (<- JR.getField l_volumeChannel "volume")) (<- JR.getField l_volumeChannel "volumeFraction")))))
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "MusicChannelPlayingOffset")] then
                    jfall4 := true
                    l_music := (<- JR.call (<- JR.getField (<- JR.getField this "game") "musicChannels") "get_1" #[(JR.toI (<- JR.call this "number_1" #[l_arg]))])
                    return (JR.asD (<- JR.cond (<- JR.eq l_music JV.null) (do pure (JV.int 0)) (do pure (<- JR.div (<- JR.call (<- JR.getField l_music "player") "getMediaTime_0" #[]) (JV.double 1000000.0)))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "TimeFromStart")] then
                    jfall4 := true
                    return (JR.asD (<- JR.mul (JR.toD (<- JR.call (<- JR.getField this "state") "sceneTime_0" #[])) (JV.double 0.001)))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "TimeScale")] then
                    jfall4 := true
                    return (JR.asD (<- JR.getField (<- JR.getField this "state") "timeScale"))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "LayerTimeScale")] then
                    jfall4 := true
                    return (JR.asD (<- (do let jmap := (<- JR.getField (<- JR.getField this "state") "layerTimeScale"); let ja : Array JV := #[(<- JR.call this "text_1" #[l_arg]), (JV.double 1.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Time")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "util") "Time_1" #[(<- JR.call this "text_1" #[l_arg])])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CameraZoom")] then
                    jfall4 := true
                    return (JR.asD (<- JR.call (<- JR.getField this "state") "cameraZoom_1" #[(<- JR.call this "cameraLayer_1" #[l_arg])]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CameraX")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CameraCenterX")] then
                    jfall4 := true
                    return (JR.asD (<- JR.add (JR.toD (<- JR.call (<- JR.getField this "state") "cameraLeft_1" #[(<- JR.call this "cameraLayer_1" #[l_arg])])) (<- JR.div (JR.toD (<- JR.call (<- JR.getField this "util") "SceneWindowWidth_0" #[])) (JV.double 2.0))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CameraY")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CameraCenterY")] then
                    jfall4 := true
                    return (JR.asD (<- JR.add (JR.toD (<- JR.call (<- JR.getField this "state") "cameraTop_1" #[(<- JR.call this "cameraLayer_1" #[l_arg])])) (<- JR.div (JR.toD (<- JR.call (<- JR.getField this "util") "SceneWindowHeight_0" #[])) (JV.double 2.0))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CameraRotation")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "VueRotation")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CameraAngle")] then
                    jfall4 := true
                    return (JR.asD (<- (do let jmap := (<- JR.getField (<- JR.getField this "state") "cameraAngles"); let ja : Array JV := #[(<- JR.call this "cameraLayer_1" #[l_arg]), (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CameraBorderLeft")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "state") "cameraLeft_1" #[(<- JR.call this "cameraLayer_1" #[l_arg])])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CameraBorderTop")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "state") "cameraTop_1" #[(<- JR.call this "cameraLayer_1" #[l_arg])])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CameraBorderRight")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.add (<- JR.call (<- JR.getField this "state") "cameraLeft_1" #[(<- JR.call this "cameraLayer_1" #[l_arg])]) (<- JR.call (<- JR.getField this "util") "SceneWindowWidth_0" #[]))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "CameraBorderBottom")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.add (<- JR.call (<- JR.getField this "state") "cameraTop_1" #[(<- JR.call this "cameraLayer_1" #[l_arg])]) (<- JR.call (<- JR.getField this "util") "SceneWindowHeight_0" #[]))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ArrayTools::IndexOf")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "ArrayTools::this.gdUtil.IndexOf")] then
                    jfall4 := true
                    l_splitAt := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    if JR.truth (<- JR.lt l_splitAt (JV.int 0)) then
                        return (JR.asD (JR.toD (JV.int (-1))))
                    l_sourceName := (<- JR.callStatic "GDInstructionOperands" "path_1" #[(<- JR.call (<- JR.call l_arg "substring_2" #[(JV.int 0), l_splitAt]) "trim_0" #[])])
                    l_items := (<- JR.call (<- JR.getField this "variables") "get_2" #[(<- JR.call this "scope_1" #[l_sourceName]), l_sourceName])
                    if JR.truth (JR.not (<- JR.call (<- JR.call l_items "getClass_0" #[]) "isArray_0" #[])) then
                        return (JR.asD (JR.toD (JV.int (-1))))
                    l_sought := (JR.asD (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_splitAt (JV.int 1))])]))
                    if true then
                        let mut l_at : JV := (JR.asI (JV.int 0))
                        repeat
                            if !(JR.truth (<- JR.lt l_at (<- JR.callStatic "Array" "getLength_1" #[l_items]))) then break
                            let mut l_item : JV := (<- JR.callStatic "Array" "get_2" #[l_items, l_at])
                            if JR.truth (<- JR.cand (<- JR.instanceOf l_item "Number") (do pure (<- JR.eq (<- JR.call (l_item) "doubleValue_0" #[]) l_sought))) then
                                return (JR.asD (JR.toD l_at))
                            l_at := (JR.inc l_at)
                            pure ()
                        pure ()
                    return (JR.asD (JR.toD (JV.int (-1))))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Inventory::Count")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Inventories::ItemCount")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Inventories::this.gdUtil.ItemCount")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Inventories::ItemCapacity")] then
                    jfall4 := true
                    pure ()
                if jfall4 || JR.caseOf jsw4 #[(JV.str "Inventories::this.gdUtil.ItemCapacity")] then
                    jfall4 := true
                    l_separator := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                    if JR.truth (<- JR.lt l_separator (JV.int 0)) then
                        return (JR.asD (JV.double 0.0))
                    l_inventoryName := (<- JR.call this "text_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_separator])])
                    l_itemName := (<- JR.call this "text_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_separator (JV.int 1))])])
                    if JR.truth (<- JR.call l_itemName "isEmpty_0" #[]) then
                        return (JR.asD (JV.double 0.0))
                    return (JR.asD (<- JR.call this "numericVariable_2" #[(<- JR.getField this "scene"), (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Inventories.") l_inventoryName) (JV.str ".")) l_itemName) ((<- JR.cond (<- JR.call l_function "endsWith_1" #[(JV.str "ItemCapacity")]) (do pure (JV.str ".Capacity")) (do pure (JV.str ".Count")))))]))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "SceneInstancesCount")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call this "countInstances_2" #[(<- JR.callStatic "GDInstructionOperands" "path_1" #[l_arg]), (JV.bool false)])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "PickedInstancesCount")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call this "countInstances_2" #[(<- JR.callStatic "GDInstructionOperands" "path_1" #[l_arg]), (JV.bool true)])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "VariableChildCount")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "variables") "count_2" #[(<- JR.call this "scope_1" #[l_arg]), (<- JR.cond (<- JR.call l_arg "contains_1" #[(JV.str "][")]) (do pure (<- JR.call this "structurePath_1" #[l_arg])) (do pure (<- JR.callStatic "GDInstructionOperands" "path_1" #[l_arg])))])))
                if jfall4 || JR.caseOf jsw4 #[(JV.str "GlobalVariableChildCount")] then
                    jfall4 := true
                    return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "variables") "count_2" #[(<- JR.getField this "game"), (<- JR.callStatic "GDInstructionOperands" "path_1" #[l_arg])])))
                if jfall4 || !(JR.caseOf jsw4 #[(JV.str "Gamepads::GamepadCount"), (JV.str "Gamepads::this.gdUtil.GamepadCount"), (JV.str "SpriteMultitouchJoystick::StickAngle"), (JV.str "SpriteMultitouchJoystick::this.gdUtil.StickAngle"), (JV.str "SpriteMultitouchJoystick::StickForce"), (JV.str "SpriteMultitouchJoystick::this.gdUtil.StickForce"), (JV.str "Gamepads::StickAngle"), (JV.str "Gamepads::this.gdUtil.StickAngle"), (JV.str "Gamepads::StickForce"), (JV.str "Gamepads::this.gdUtil.StickForce"), (JV.str "Gamepads::LastButtonID"), (JV.str "Gamepads::this.gdUtil.LastButtonID"), (JV.str "Gamepads::AxisValue"), (JV.str "Gamepads::this.gdUtil.AxisValue"), (JV.str "SettingsDialog::NumberValue"), (JV.str "SettingsDialog::this.gdUtil.NumberValue"), (JV.str "StrFind"), (JV.str "StrLength"), (JV.str "DistanceBetweenPositions"), (JV.str "DeviceSensors::OrientationAlpha"), (JV.str "DeviceSensors::this.gdUtil.OrientationAlpha"), (JV.str "DeviceSensors::OrientationBeta"), (JV.str "DeviceSensors::this.gdUtil.OrientationBeta"), (JV.str "DeviceSensors::OrientationGamma"), (JV.str "DeviceSensors::this.gdUtil.OrientationGamma"), (JV.str "SaveState::TimeSinceLastSave"), (JV.str "SaveState::this.gdUtil.TimeSinceLastSave"), (JV.str "SaveState::TimeSinceLastLoad"), (JV.str "SaveState::this.gdUtil.TimeSinceLastLoad"), (JV.str "ToRad"), (JV.str "ToDeg"), (JV.str "cos"), (JV.str "sign"), (JV.str "sin"), (JV.str "atan2"), (JV.str "AngleBetweenPositions"), (JV.str "FindCenterOfObjects::CenterOfObjectsX"), (JV.str "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX"), (JV.str "FindCenterOfObjects::CenterOfObjectsY"), (JV.str "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY"), (JV.str "DungeonGenerator::RoomID"), (JV.str "DungeonGenerator::this.gdUtil.RoomID"), (JV.str "DungeonGenerator::NeighborCount"), (JV.str "DungeonGenerator::this.gdUtil.NeighborCount"), (JV.str "MinesweeperFunctions::NeighborCount"), (JV.str "MinesweeperFunctions::this.gdUtil.NeighborCount"), (JV.str "Count"), (JV.str ""), (JV.str "Variable"), (JV.str "VariableNumber"), (JV.str "GlobalVariable"), (JV.str "GetArgumentAsNumber"), (JV.str "SceneWindowWidth"), (JV.str "CameraWidth"), (JV.str "ScreenHeight"), (JV.str "SceneWindowHeight"), (JV.str "CameraHeight"), (JV.str "MouseX"), (JV.str "CursorX"), (JV.str "MouseY"), (JV.str "CursorY"), (JV.str "min"), (JV.str "max"), (JV.str "lerp"), (JV.str "clamp"), (JV.str "PinchGesture::CurrentCenterX"), (JV.str "PinchGesture::this.gdUtil.CurrentCenterX"), (JV.str "PinchGesture::CurrentCenterY"), (JV.str "PinchGesture::this.gdUtil.CurrentCenterY"), (JV.str "StartedTouchOrMouseCount"), (JV.str "StartedTouchCount"), (JV.str "StartedTouchOrMouseId"), (JV.str "StartedTouchId"), (JV.str "TouchX"), (JV.str "TouchY"), (JV.str "ToNumber"), (JV.str "sqrt"), (JV.str "mod"), (JV.str "pow"), (JV.str "floor"), (JV.str "ReadPixels::this.gdUtil.ReadPixelRed"), (JV.str "ReadPixels::this.gdUtil.ReadPixelGreen"), (JV.str "ReadPixels::this.gdUtil.ReadPixelBlue"), (JV.str "ReadPixels::this.gdUtil.ReadPixelAlpha"), (JV.str "ReadPixels::ReadPixelRed"), (JV.str "ReadPixels::ReadPixelGreen"), (JV.str "ReadPixels::ReadPixelBlue"), (JV.str "ReadPixels::ReadPixelAlpha"), (JV.str "roundTo"), (JV.str "round"), (JV.str "ceil"), (JV.str "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX"), (JV.str "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY"), (JV.str "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX"), (JV.str "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY"), (JV.str "PlayingCard::Value"), (JV.str "PlayingCard::this.gdUtil.Value"), (JV.str "PlayingCard::SuiteId"), (JV.str "PlayingCard::this.gdUtil.SuiteId"), (JV.str "PlayingCard::Count"), (JV.str "PlayingCard::this.gdUtil.Count"), (JV.str "RectangleMovement::DistanceToClosestEdge"), (JV.str "RectangleMovement::this.gdUtil.DistanceToClosestEdge"), (JV.str "PlayingCard::MaxValue"), (JV.str "PlayingCard::this.gdUtil.MaxValue"), (JV.str "CurvedMovement::PathEndX"), (JV.str "CurvedMovement::PathEndY"), (JV.str "CurvedMovement::this.gdUtil.PathEndX"), (JV.str "CurvedMovement::this.gdUtil.PathEndY"), (JV.str "XFromAngleAndDistance"), (JV.str "YFromAngleAndDistance"), (JV.str "Choose::RandomNumber"), (JV.str "Choose::this.gdUtil.RandomNumber"), (JV.str "RandomWithStep"), (JV.str "Noise::Seed"), (JV.str "Noise::this.gdUtil.Seed"), (JV.str "Noise::Simplex2"), (JV.str "Noise::this.gdUtil.Simplex2"), (JV.str "Noise::Noise2d"), (JV.str "Noise::this.gdUtil.Noise2d"), (JV.str "ExtendedMath::Map"), (JV.str "ExtendedMath::this.gdUtil.Map"), (JV.str "RandomFloat"), (JV.str "RandomFloatInRange"), (JV.str "RandomInRange"), (JV.str "Random"), (JV.str "DialogueTree::OptionsCount"), (JV.str "DialogueTree::this.gdUtil.OptionsCount"), (JV.str "AngleDifference"), (JV.str "exp"), (JV.str "abs"), (JV.str "MousePointerLock::MovementX"), (JV.str "MousePointerLock::this.gdUtil.MovementX"), (JV.str "MousePointerLock::MovementY"), (JV.str "MousePointerLock::this.gdUtil.MovementY"), (JV.str "MousePointerLock::TouchSpeedFactor"), (JV.str "MousePointerLock::this.gdUtil.TouchSpeedFactor"), (JV.str "MousePointerLock::TouchX"), (JV.str "MousePointerLock::this.gdUtil.TouchX"), (JV.str "MousePointerLock::TouchY"), (JV.str "MousePointerLock::this.gdUtil.TouchY"), (JV.str "WithThreeJS::this.gdUtil.CameraAngle"), (JV.str "TimerElapsedTime"), (JV.str "Raycaster3D::IntersectionX"), (JV.str "Raycaster3D::this.gdUtil.IntersectionX"), (JV.str "Raycaster3D::IntersectionY"), (JV.str "Raycaster3D::this.gdUtil.IntersectionY"), (JV.str "ColorConversion::Hue"), (JV.str "ColorConversion::this.gdUtil.Hue"), (JV.str "ColorConversion::Saturation"), (JV.str "ColorConversion::this.gdUtil.Saturation"), (JV.str "ColorConversion::Lightness"), (JV.str "ColorConversion::this.gdUtil.Lightness"), (JV.str "LinkTools::CostSum"), (JV.str "LinkTools::this.gdUtil.CostSum"), (JV.str "FPS::FPS"), (JV.str "FPS::PreciseFPS"), (JV.str "TimeDelta"), (JV.str "SoundChannelVolume"), (JV.str "MusicChannelVolume"), (JV.str "MusicChannelPlayingOffset"), (JV.str "TimeFromStart"), (JV.str "TimeScale"), (JV.str "LayerTimeScale"), (JV.str "Time"), (JV.str "CameraZoom"), (JV.str "CameraX"), (JV.str "CameraCenterX"), (JV.str "CameraY"), (JV.str "CameraCenterY"), (JV.str "CameraRotation"), (JV.str "VueRotation"), (JV.str "CameraAngle"), (JV.str "CameraBorderLeft"), (JV.str "CameraBorderTop"), (JV.str "CameraBorderRight"), (JV.str "CameraBorderBottom"), (JV.str "ArrayTools::IndexOf"), (JV.str "ArrayTools::this.gdUtil.IndexOf"), (JV.str "Inventory::Count"), (JV.str "Inventories::ItemCount"), (JV.str "Inventories::this.gdUtil.ItemCount"), (JV.str "Inventories::ItemCapacity"), (JV.str "Inventories::this.gdUtil.ItemCapacity"), (JV.str "SceneInstancesCount"), (JV.str "PickedInstancesCount"), (JV.str "VariableChildCount"), (JV.str "GlobalVariableChildCount")]) then
                    jfall4 := true
                    l_dot := (JR.asI (<- JR.call l_function "indexOf_1" #[(JV.char 46)]))
                    if JR.truth (<- JR.gt l_dot (JV.int 0)) then
                        let mut l_name : JV := (<- JR.call l_function "substring_2" #[(JV.int 0), l_dot])
                        let mut l_method : JV := (<- JR.call l_function "substring_1" #[(<- JR.add l_dot (JV.int 1))])
                        let mut l_layer : JV := JV.null
                        if JR.truth (<- JR.cand (<- JR.lt (<- JR.getField this "selected") (<- JR.call (<- JR.getField this "selection") "size_0" #[])) (do pure (<- JR.call l_name "equals_1" #[(<- JR.getField (<- JR.getField (<- JR.call (<- JR.getField this "selection") "get_1" #[(<- JR.getField this "selected")]) "gdObject") "name")]))) then
                            l_layer := (<- JR.call (<- JR.getField this "selection") "get_1" #[(<- JR.getField this "selected")])
                            pure ()
                        else
                            let _ := (<- JR.call this "collect_2" #[l_name, (<- JR.getField this "other")])
                            if JR.truth (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) then
                                return (JR.asD (JV.double 0.0))
                            l_layer := (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")])
                            pure ()
                        let mut l_behaviorSeparator : JV := (JR.asI (<- JR.call l_method "indexOf_1" #[(JV.str "::")]))
                        if JR.truth (<- JR.ne (<- JR.getField l_layer "dialogueBox") (<- JR.getStatic "GDDialogueBox" "EMPTY")) then
                            if JR.truth (<- JR.call l_method "equals_1" #[(JV.str "LineCount")]) then
                                return (JR.asD (JR.toD (<- JR.call (<- JR.getField l_layer "dialogueBox") "lineCount_0" #[])))
                            if JR.truth (<- JR.call l_method "equals_1" #[(JV.str "CurrentLineIndex")]) then
                                return (JR.asD (JR.toD (<- JR.call (<- JR.getField l_layer "dialogueBox") "lineIndex_0" #[])))
                            pure ()
                        if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField l_layer "weaponHud") (<- JR.getStatic "GDWeaponHud" "EMPTY")) (do pure (<- JR.call l_method "equals_1" #[(JV.str "ActiveSlot")]))) then
                            return (JR.asD (<- JR.call (<- JR.getField l_layer "weaponHud") "selected_0" #[]))
                        if JR.truth (<- JR.call l_method "startsWith_1" #[(JV.str "FireBullet::")]) then
                            let mut l_stat : JV := (<- JR.callStatic "GDInstructionOperands" "term_1" #[(<- JR.call l_method "substring_1" #[(<- JR.call (JV.str "FireBullet::") "length_0" #[])])])
                            if JR.truth (<- JR.call l_stat "equals_1" #[(JV.str "ReloadTimeLeft")]) then
                                return (JR.asD (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub (<- JR.call this "numericVariable_2" #[(<- JR.getField l_layer "gdObject"), (JV.str "__behavior.FireBullet.ReloadDuration")]) (<- JR.call (<- JR.getField this "state") "readObjectTimer_2" #[l_layer, (JV.str "__FireBullet.ReloadingTimer")]))]))
                            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call l_stat "equals_1" #[(JV.str "ShotsPerReload")]) (do pure (<- JR.call l_stat "equals_1" #[(JV.str "ShotsBeforeNextReload")]))) (do pure (<- JR.call l_stat "equals_1" #[(JV.str "AmmoQuantity")]))) (do pure (<- JR.call l_stat "equals_1" #[(JV.str "ReloadDuration")]))) then
                                return (JR.asD (<- JR.call this "numericVariable_2" #[(<- JR.getField l_layer "gdObject"), (<- JR.concat (JV.str "__behavior.FireBullet.") l_stat)]))
                            pure ()
                        if JR.truth (<- JR.ne (<- JR.getField l_layer "upgradePicker") (<- JR.getStatic "GDUpgradePicker" "EMPTY")) then
                            if JR.truth (<- JR.cor (<- JR.call l_method "equals_1" #[(JV.str "RerollCount")]) (do pure (<- JR.call l_method "equals_1" #[(JV.str "this.gdUtil.RerollCount")]))) then
                                return (JR.asD (JR.toD (<- JR.getField (<- JR.getField l_layer "upgradePicker") "rerolls")))
                            if JR.truth (<- JR.cor (<- JR.call l_method "equals_1" #[(JV.str "CardCount")]) (do pure (<- JR.call l_method "equals_1" #[(JV.str "this.gdUtil.CardCount")]))) then
                                return (JR.asD (JR.toD (<- JR.call (<- JR.getField l_layer "upgradePicker") "count_0" #[])))
                            pure ()
                        if JR.truth (<- JR.call l_method "startsWith_1" #[(JV.str "PlayingCard::")]) then
                            return (JR.asD (<- JR.call this "behaviorValue_3" #[l_layer, l_function, l_arg]))
                        if JR.truth (<- JR.cand (<- JR.cand (<- JR.gt l_behaviorSeparator (JV.int 0)) (do pure (<- JR.call l_method "endsWith_1" #[(JV.str "Id")]))) (do pure (<- JR.call l_arg "isEmpty_0" #[]))) then
                            let mut l_behavior : JV := (<- JR.call l_method "substring_2" #[(JV.int 0), (<- JR.add l_behaviorSeparator (JV.int 2))])
                            let mut l_property : JV := (<- JR.callStatic "GDInstructionOperands" "term_1" #[(<- JR.call l_method "substring_1" #[(<- JR.add l_behaviorSeparator (JV.int 2))])])
                            return (JR.asD (<- JR.call this "numericVariable_2" #[(<- JR.getField l_layer "gdObject"), (<- JR.concat l_behavior l_property)]))
                        if JR.truth (<- JR.cor (<- JR.call l_method "equals_1" #[(JV.str "TweenBehavior::Progress")]) (do pure (<- JR.call l_method "equals_1" #[(JV.str "TweenBehavior::this.gdUtil.Progress")]))) then
                            return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "tweens") "progress_3" #[l_layer, (<- JR.call this "text_1" #[l_arg]), (<- JR.call (<- JR.getField this "state") "sceneTime_0" #[])]))
                        if JR.truth (<- JR.cor (<- JR.cor (<- JR.call (JV.str "JoystickAngle") "equals_1" #[l_method]) (do pure (<- JR.call (JV.str "JoystickForce") "equals_1" #[l_method]))) (do pure (<- JR.call (JV.str "StickAngle") "equals_1" #[l_method]))) then
                            return (JR.asD (<- JR.call (<- JR.getField this "state") "joystick_2" #[l_layer, (JR.not (<- JR.call (JV.str "JoystickForce") "equals_1" #[l_method]))]))
                        if JR.truth (<- JR.cand (<- JR.call (JV.str "StickForce") "equals_1" #[l_method]) (do pure (<- JR.instanceOf (<- JR.getField l_layer "gdObject") "SoftJoystickInterface"))) then
                            return (JR.asD (<- JR.call (<- JR.getField this "state") "joystick_2" #[l_layer, (JV.bool false)]))
                        if JR.truth (<- JR.cor (<- JR.call l_method "equals_1" #[(JV.str "PlatformerObject::MaxSpeed")]) (do pure (<- JR.call l_method "equals_1" #[(JV.str "PlatformerObject::this.gdUtil.MaxSpeed")]))) then
                            return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "platforms") "maximumSpeed_1" #[l_layer]))
                        if JR.truth (<- JR.call l_method "startsWith_1" #[(JV.str "PlatformerObject::")]) then
                            let mut l_setting : JV := (<- JR.call (<- JR.call l_method "substring_1" #[(<- JR.add l_behaviorSeparator (JV.int 2))]) "replace_2" #[(JV.str "this.gdUtil."), (JV.str "")])
                            let jsw5 : JV := l_setting
                            let mut jfall5 := false
                            repeat
                                if jfall5 || JR.caseOf jsw5 #[(JV.str "Gravity")] then
                                    jfall5 := true
                                    return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "platforms") "gravity_1" #[l_layer]))
                                if jfall5 || JR.caseOf jsw5 #[(JV.str "MaxFallingSpeed")] then
                                    jfall5 := true
                                    return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "platforms") "maxFall_1" #[l_layer]))
                                if jfall5 || JR.caseOf jsw5 #[(JV.str "JumpSustainTime")] then
                                    jfall5 := true
                                    return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "platforms") "sustain_1" #[l_layer]))
                                if jfall5 || JR.caseOf jsw5 #[(JV.str "JumpSpeed")] then
                                    jfall5 := true
                                    return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "platforms") "jumpSpeed_1" #[l_layer]))
                                break
                            pure ()
                        if JR.truth (<- JR.call l_method "startsWith_1" #[(JV.str "PlatformerEvaluator::")]) then
                            let mut l_measurement : JV := (<- JR.call (<- JR.call l_method "substring_1" #[(<- JR.add l_behaviorSeparator (JV.int 2))]) "replace_2" #[(JV.str "this.gdUtil."), (JV.str "")])
                            let mut l_jumpSeparator : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                            if JR.truth (<- JR.cor (<- JR.call l_measurement "equals_1" #[(JV.str "JumpPeakY")]) (do pure (<- JR.call l_measurement "equals_1" #[(JV.str "JumpPeakTime")]))) then
                                return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "platforms") "evaluateJump_4" #[l_layer, l_measurement, (JV.int 0), (<- JR.call this "number_1" #[l_arg])]))
                            if JR.truth (<- JR.cand (<- JR.ge l_jumpSeparator (JV.int 0)) (do pure ((<- JR.cor (<- JR.cor (<- JR.call l_measurement "equals_1" #[(JV.str "JumpY")]) (do pure (<- JR.call l_measurement "equals_1" #[(JV.str "JumpUpTime")]))) (do pure (<- JR.call l_measurement "equals_1" #[(JV.str "JumpDownTime")])))))) then
                                return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "platforms") "evaluateJump_4" #[l_layer, l_measurement, (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_jumpSeparator])]), (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_jumpSeparator (JV.int 1))])])]))
                            pure ()
                        if JR.truth (<- JR.cor (<- JR.call l_method "endsWith_1" #[(JV.str "::CurrentSpeed")]) (do pure (<- JR.call l_method "endsWith_1" #[(JV.str "::this.gdUtil.CurrentSpeed")]))) then
                            return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "platforms") "horizontalSpeed_1" #[l_layer]))
                        if JR.truth (<- JR.cor (<- JR.call l_method "startsWith_1" #[(JV.str "Physics2::")]) (do pure (<- JR.call l_method "startsWith_1" #[(JV.str "Physics2Behavior::")]))) then
                            let mut l_property : JV := (<- JR.call (<- JR.call l_method "substring_1" #[(<- JR.add (<- JR.call l_method "indexOf_1" #[(JV.str "::")]) (JV.int 2))]) "replace_2" #[(JV.str "this.gdUtil."), (JV.str "")])
                            if JR.truth (<- JR.call l_property "equals_1" #[(JV.str "TimeScale")]) then
                                return (JR.asD (<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "timeScale_0" #[]))
                            if JR.truth (<- JR.cand (<- JR.call l_property "contains_1" #[(JV.str "Joint")]) (do pure (JR.not (<- JR.call l_property "equals_1" #[(JV.str "JointReactionForce")])))) then
                                return (JR.asD (<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "jointValue_2" #[l_property, (JR.toI (<- JR.call this "number_1" #[l_arg]))]))
                            if JR.truth (<- JR.call l_property "equals_1" #[(JV.str "Mass")]) then
                                return (JR.asD (<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "mass_1" #[l_layer]))
                            if JR.truth (<- JR.call l_property "equals_1" #[(JV.str "MassCenterX")]) then
                                return (JR.asD (<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "massCenter_2" #[l_layer, (JV.bool true)]))
                            if JR.truth (<- JR.call l_property "equals_1" #[(JV.str "MassCenterY")]) then
                                return (JR.asD (<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "massCenter_2" #[l_layer, (JV.bool false)]))
                            if JR.truth (<- JR.call l_property "equals_1" #[(JV.str "LinearVelocityAngle")]) then
                                if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "ready_0" #[])) then
                                    return (JR.asD (JV.double 0.0))
                                return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "velocity_2" #[l_layer, (JV.bool false)]), (<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "velocity_2" #[l_layer, (JV.bool true)])])]))
                            if JR.truth (<- JR.cor (<- JR.call l_property "equals_1" #[(JV.str "LinearVelocity")]) (do pure (<- JR.call l_property "equals_1" #[(JV.str "LinearVelocityLength")]))) then
                                if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "ready_0" #[])) then
                                    return (JR.asD (JV.double 0.0))
                                return (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "velocity_2" #[l_layer, (JV.bool true)]), (<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "velocity_2" #[l_layer, (JV.bool false)])]))
                            if JR.truth (<- JR.cor (<- JR.call l_property "equals_1" #[(JV.str "LinearVelocityX")]) (do pure (<- JR.call l_property "equals_1" #[(JV.str "LinearVelocityY")]))) then
                                if JR.truth (<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "ready_0" #[]) then
                                    return (JR.asD (<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "velocity_2" #[l_layer, (<- JR.call l_property "endsWith_1" #[(JV.str "X")])]))
                                pure ()
                            pure ()
                        if JR.truth (<- JR.cor (<- JR.call l_method "endsWith_1" #[(JV.str "::JointReactionForce")]) (do pure (<- JR.call l_method "endsWith_1" #[(JV.str "::this.gdUtil.JointReactionForce")]))) then
                            return (JR.asD (<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "reactionForce_1" #[(JR.toI (<- JR.call this "number_1" #[l_arg]))]))
                        if JR.truth (<- JR.call l_method "startsWith_1" #[(JV.str "RectangleMovement::")]) then
                            return (JR.asD (<- JR.call (<- JR.getField l_layer "rectanglePath") "value_1" #[(<- JR.call (<- JR.call l_method "substring_1" #[(<- JR.add (<- JR.call l_method "lastIndexOf_1" #[(JV.char 58)]) (JV.int 1))]) "replace_2" #[(JV.str "this.gdUtil."), (JV.str "")])]))
                        if JR.truth (<- JR.cand (<- JR.call l_method "startsWith_1" #[(JV.str "SpeedPathMovement::")]) (do pure (<- JR.call l_method "endsWith_1" #[(JV.str "MovementAngle")]))) then
                            return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "curves") "angle_1" #[l_layer]))
                        if JR.truth (<- JR.cand (<- JR.call l_method "startsWith_1" #[(JV.str "SpeedPathMovement::")]) (do pure (<- JR.call l_method "endsWith_1" #[(JV.str "Speed")]))) then
                            return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "curves") "speed_1" #[l_layer]))
                        if JR.truth (<- JR.cor (<- JR.call (JV.str "TopDownMovement::Angle") "equals_1" #[l_method]) (do pure (<- JR.call (JV.str "TopDownMovement::this.gdUtil.Angle") "equals_1" #[l_method]))) then
                            return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "topDown") "angle_1" #[l_layer]))
                        if JR.truth (<- JR.cor (<- JR.call l_method "equals_1" #[(JV.str "Territory::Completion")]) (do pure (<- JR.call l_method "equals_1" #[(JV.str "Territory::this.gdUtil.Completion")]))) then
                            return (JR.asD (JR.toD (<- JR.call (<- JR.getField l_layer "field") "completion_0" #[])))
                        if JR.truth (<- JR.call l_method "startsWith_1" #[(JV.str "MarchingSquaresBehavior::")]) then
                            let mut l_fieldMethod : JV := (<- JR.callStatic "GDInstructionOperands" "term_1" #[(<- JR.call l_method "substring_1" #[(<- JR.add (<- JR.call l_method "indexOf_1" #[(JV.str "::")]) (JV.int 2))])])
                            if JR.truth (<- JR.call (JV.str "CellWidth") "equals_1" #[l_fieldMethod]) then
                                return (JR.asD (<- JR.call (<- JR.getField l_layer "field") "cellWidth_0" #[]))
                            if JR.truth (<- JR.call (JV.str "CellHeight") "equals_1" #[l_fieldMethod]) then
                                return (JR.asD (<- JR.call (<- JR.getField l_layer "field") "cellHeight_0" #[]))
                            if JR.truth (<- JR.call (JV.str "ContourThreshold") "equals_1" #[l_fieldMethod]) then
                                return (JR.asD (<- JR.call (<- JR.getField l_layer "field") "threshold_0" #[]))
                            if JR.truth (<- JR.call (JV.str "DimensionX") "equals_1" #[l_fieldMethod]) then
                                return (JR.asD (JR.toD (<- JR.call (<- JR.getField l_layer "field") "columns_0" #[])))
                            if JR.truth (<- JR.call (JV.str "DimensionY") "equals_1" #[l_fieldMethod]) then
                                return (JR.asD (JR.toD (<- JR.call (<- JR.getField l_layer "field") "rows_0" #[])))
                            if JR.truth (<- JR.cor (<- JR.call (JV.str "AreaLeft") "equals_1" #[l_fieldMethod]) (do pure (<- JR.call (JV.str "AreaTop") "equals_1" #[l_fieldMethod]))) then
                                return (JR.asD (JV.double 0.0))
                            if JR.truth (<- JR.call (JV.str "AreaRight") "equals_1" #[l_fieldMethod]) then
                                return (JR.asD (JR.toD (<- JR.call (<- JR.getField l_layer "field") "width_0" #[])))
                            if JR.truth (<- JR.call (JV.str "AreaBottom") "equals_1" #[l_fieldMethod]) then
                                return (JR.asD (JR.toD (<- JR.call (<- JR.getField l_layer "field") "height_0" #[])))
                            if JR.truth (<- JR.cor (<- JR.cor (<- JR.call (JV.str "NormalX") "equals_1" #[l_fieldMethod]) (do pure (<- JR.call (JV.str "NormalY") "equals_1" #[l_fieldMethod]))) (do pure (<- JR.call (JV.str "NormalZ") "equals_1" #[l_fieldMethod]))) then
                                let mut l_normalSeparator : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                                return (JR.asD (<- JR.call (<- JR.getField l_layer "field") "normal_3" #[(<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_normalSeparator])]), (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_normalSeparator (JV.int 1))])]), (<- JR.sub (<- JR.call l_fieldMethod "charAt_1" #[(JV.int 6)]) (JV.char 88))]))
                            if JR.truth (<- JR.call (JV.str "FieldValue") "equals_1" #[l_fieldMethod]) then
                                let mut l_pointComma : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                                return (JR.asD (<- JR.call (<- JR.getField l_layer "field") "valueAt_2" #[(<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_pointComma])]), (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_pointComma (JV.int 1))])])]))
                            pure ()
                        if JR.truth (<- JR.cand (<- JR.cand (<- JR.call l_method "contains_1" #[(JV.str "::")]) (do pure (JR.not (<- JR.call l_method "startsWith_1" #[(JV.str "DraggableSliderControl::")])))) (do pure (JR.not (<- JR.call l_method "startsWith_1" #[(JV.str "Physics2::this.gdUtil.LinearVelocity")])))) then
                            return (JR.asD (<- JR.call this "behaviorValue_3" #[l_layer, l_function, l_arg]))
                        if JR.truth (<- JR.cor (<- JR.call l_method "equals_1" #[(JV.str "Charges")]) (do pure (<- JR.call l_method "equals_1" #[(JV.str "this.gdUtil.Charges")]))) then
                            return (JR.asD (JR.toD (<- JR.call (<- JR.getField l_layer "abilities") "charges_1" #[(<- JR.call this "text_1" #[l_arg])])))
                        if JR.truth (<- JR.call l_method "equals_1" #[(JV.str "ForceLength")]) then
                            return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "eventForces") "speed_1" #[l_layer]))
                        if JR.truth (<- JR.cor (<- JR.call l_method "equals_1" #[(JV.str "ForceX")]) (do pure (<- JR.call l_method "equals_1" #[(JV.str "ForceY")]))) then
                            return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "eventForces") "component_3" #[l_layer, (<- JR.call l_method "equals_1" #[(JV.str "ForceX")]), (<- JR.call (<- JR.getField this "state") "frameIndex_0" #[])]))
                        if JR.truth (<- JR.call l_method "equals_1" #[(JV.str "ForceAngle")]) then
                            return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "eventForces") "angle_1" #[l_layer]))
                        if JR.truth (<- JR.call l_method "equals_1" #[(JV.str "ObjectTimerElapsedTime")]) then
                            return (JR.asD (<- JR.call (<- JR.getField this "state") "readObjectTimer_2" #[l_layer, (<- JR.call this "text_1" #[l_arg])]))
                        if JR.truth (<- JR.call l_method "equals_1" #[(JV.str "AngleToObject")]) then
                            let _ := (<- JR.call this "collect_2" #[(<- JR.call l_arg "trim_0" #[]), (<- JR.getField this "other")])
                            if JR.truth (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) then
                                return (JR.asD (JV.double 0.0))
                            let mut l_center : JV := (<- JR.getField (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")]) "gdObject")
                            return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.sub (<- JR.call l_center "CenterY_0" #[]) (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[])), (<- JR.sub (<- JR.call l_center "CenterX_0" #[]) (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[]))])]))
                        if JR.truth (<- JR.call l_method "equals_1" #[(JV.str "AngleToPosition")]) then
                            let mut l_angleSeparatorForPoint : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                            return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.sub (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_angleSeparatorForPoint (JV.int 1))])]) (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[]))), (<- JR.sub (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_angleSeparatorForPoint])]) (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[])))])]))
                        if JR.truth (<- JR.call l_method "equals_1" #[(JV.str "VariableChildCount")]) then
                            return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "variables") "count_2" #[(<- JR.getField l_layer "gdObject"), (<- JR.callStatic "GDInstructionOperands" "path_1" #[l_arg])])))
                        if JR.truth (<- JR.call l_method "equals_1" #[(JV.str "Sprite")]) then
                            return (JR.asD (<- JR.call (<- JR.call l_layer "getIndexedAnimationInterface_0" #[]) "getFrame_0" #[]))
                        if JR.truth (<- JR.call l_method "equals_1" #[(JV.str "XOffset")]) then
                            return (JR.asD (<- JR.getField l_layer "textureOffsetX"))
                        if JR.truth (<- JR.call l_method "equals_1" #[(JV.str "YOffset")]) then
                            return (JR.asD (<- JR.getField l_layer "textureOffsetY"))
                        if JR.truth (<- JR.call l_method "equals_1" #[(JV.str "ClaimedReward")]) then
                            return (JR.asD (<- JR.call this "numericVariable_2" #[(<- JR.getField l_layer "gdObject"), (JV.str "ClaimedAmount")]))
                        if JR.truth (<- JR.call l_method "equals_1" #[(JV.str "ActiveSlot")]) then
                            return (JR.asD (<- JR.call this "numericVariable_2" #[(<- JR.getField l_layer "gdObject"), (JV.str "ActiveSlotNum")]))
                        if JR.truth (<- JR.call l_method "equals_1" #[(JV.str "Variable")]) then
                            return (JR.asD (<- JR.call this "numericVariable_2" #[(<- JR.getField l_layer "gdObject"), l_arg]))
                        if JR.truth (<- JR.call (JV.str "Physics2::this.gdUtil.LinearVelocityX") "equals_1" #[l_method]) then
                            return (JR.asD (JR.toD (<- JR.call l_layer "isMovingX_0" #[])))
                        if JR.truth (<- JR.call (JV.str "Physics2::this.gdUtil.LinearVelocityY") "equals_1" #[l_method]) then
                            return (JR.asD (JR.toD (<- JR.call l_layer "isMovingY_0" #[])))
                        if JR.truth (<- JR.call (JV.str "DistanceToPosition") "equals_1" #[l_method]) then
                            let mut l_distanceComma : JV := (JR.asI (<- JR.callStatic "GDInstructionOperands" "operator_2" #[l_arg, (JV.str ",")]))
                            return (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.sub (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_2" #[(JV.int 0), l_distanceComma])]) (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[]))), (<- JR.sub (<- JR.call this "number_1" #[(<- JR.call l_arg "substring_1" #[(<- JR.add l_distanceComma (JV.int 1))])]) (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[])))]))
                        if JR.truth (<- JR.call (JV.str "Distance") "equals_1" #[l_method]) then
                            let _ := (<- JR.call this "collect_2" #[l_arg, (<- JR.getField this "other")])
                            if JR.truth (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[]) then
                                return (JR.asD (JV.double 0.0))
                            let mut l_target : JV := (<- JR.getField (<- JR.call (<- JR.getField this "other") "get_1" #[(JV.int 0)]) "gdObject")
                            return (JR.asD (<- JR.callStatic "Math" "hypot_2" #[(<- JR.sub (<- JR.call l_target "CenterX_0" #[]) (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[])), (<- JR.sub (<- JR.call l_target "CenterY_0" #[]) (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[]))]))
                        if JR.truth (<- JR.call (JV.str "ChosenLevel") "equals_1" #[l_method]) then
                            return (JR.asD (JR.toD (<- JR.getField (<- JR.getField l_layer "selector") "chosen")))
                        if JR.truth (<- JR.call (JV.str "ItemLevel") "equals_1" #[l_method]) then
                            return (JR.asD (JR.toD (<- JR.call (<- JR.getField l_layer "shop") "level_1" #[(<- JR.call this "text_1" #[l_arg])])))
                        if JR.truth (<- JR.call (JV.str "Money") "equals_1" #[l_method]) then
                            return (JR.asD (JR.toD (<- JR.call (<- JR.getField l_layer "shop") "money_1" #[(<- JR.call this "text_1" #[l_arg])])))
                        if JR.truth (<- JR.cor (<- JR.call (JV.str "Scale::Value") "equals_1" #[l_method]) (do pure (<- JR.call (JV.str "Scale::this.gdUtil.Value") "equals_1" #[l_method]))) then
                            return (JR.asD (<- JR.getField (<- JR.getField l_layer "gdObject") "scaleX"))
                        if JR.truth (<- JR.cor (<- JR.call (JV.str "Value") "equals_1" #[l_method]) (do pure (<- JR.call (JV.str "this.gdUtil.Value") "equals_1" #[l_method]))) then
                            return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "panelControls") "get_1" #[l_layer]))
                        if JR.truth (<- JR.cor (<- JR.call (JV.str "DraggableSliderControl::this.gdUtil.Value") "equals_1" #[l_method]) (do pure (<- JR.call (JV.str "DraggableSliderControl::Value") "equals_1" #[l_method]))) then
                            return (JR.asD (<- (do let jmap := (<- JR.getField (<- JR.getField this "state") "sliderValues"); let ja : Array JV := #[l_layer, (JV.double 0.0)]; if !(#["HashMap", "WeakHashMap", "Hashtable", "LinkedHashMap"].contains (<- JR.classNameOf jmap)) then JR.call jmap "getOrDefault_2" ja else do let jk := #[JR.arg ja 0]; let jv <- JR.call jmap "get_1" jk; if JR.truth (<- JR.eq jv JV.null) then (if JR.truth (<- JR.call jmap "containsKey_1" jk) then pure jv else pure (JR.arg ja 1)) else pure jv)))
                        if JR.truth (<- JR.cand (<- JR.cand ((<- JR.cor (<- JR.call (JV.str "PointX") "equals_1" #[l_method]) (do pure (<- JR.call (JV.str "PointY") "equals_1" #[l_method])))) (do pure (<- JR.call (<- JR.getField this "state") "hasPhysics_0" #[]))) (do pure (<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "hasAnchor_2" #[l_layer, (<- JR.callStatic "GDInstructionOperands" "path_1" #[(<- JR.callStatic "GDInstructionOperands" "unquote_1" #[l_arg])])]))) then
                            return (JR.asD (<- JR.call (<- JR.call (<- JR.getField this "state") "physics_0" #[]) "anchorValue_3" #[l_layer, (<- JR.callStatic "GDInstructionOperands" "path_1" #[(<- JR.callStatic "GDInstructionOperands" "unquote_1" #[l_arg])]), (<- JR.call (JV.str "PointX") "equals_1" #[l_method])]))
                        if JR.truth (<- JR.cor (<- JR.call (JV.str "PointX") "equals_1" #[l_method]) (do pure (<- JR.call (JV.str "PointY") "equals_1" #[l_method]))) then
                            let mut l_horizontal : JV := (<- JR.call (JV.str "PointX") "equals_1" #[l_method])
                            let mut l_point : JV := (<- JR.callStatic "GDInstructionOperands" "path_1" #[(<- JR.callStatic "GDInstructionOperands" "unquote_1" #[l_arg])])
                            if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "state") "hasOffsetOrigin_2" #[(<- JR.getField l_layer "gdObject"), l_point]) (do pure (JR.not (<- JR.call (<- JR.getField (<- JR.getField this "state") "platforms") "usesLayerBounds_1" #[l_layer])))) then
                                return (JR.asD (JR.toD (<- JR.call (<- JR.getField this "state") "spriteWorldPoint_3" #[(<- JR.getField l_layer "gdObject"), l_point, l_horizontal])))
                            let mut l_coordinate : JV := (JR.asI (<- JR.call (<- JR.getField this "state") "pointOffset_4" #[l_layer, l_point, (<- JR.cond l_horizontal (do pure (JV.int 0)) (do pure (JV.int 1))), (<- JR.cond l_horizontal (do pure (<- JR.getField this "pointOffsetX")) (do pure (<- JR.getField this "pointOffsetY")))]))
                            let mut l_scale : JV := (JR.asF (<- JR.cond l_horizontal (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "scaleX")) (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "scaleY"))))
                            let mut l_offset : JV := (JR.asI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (<- JR.callStatic "Math" "abs_1" #[l_scale]) l_coordinate)]))
                            let mut l_dimension : JV := (JR.asI (<- JR.cond l_horizontal (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "width")) (do pure (<- JR.getField (<- JR.getField l_layer "gdObject") "height"))))
                            return (JR.asD (<- JR.add ((<- JR.cond l_horizontal (do pure (<- JR.call l_layer "getXP_0" #[])) (do pure (<- JR.call l_layer "getYP_0" #[])))) ((<- JR.cond (<- JR.lt l_scale (JV.float 0.0)) (do pure (<- JR.sub l_dimension l_offset)) (do pure l_offset)))))
                        return (JR.asD (<- JR.call this "expressionProperty_2" #[(<- JR.getField l_layer "gdObject"), l_method]))
                    pure ()
                break
            pure ()
        throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Unsupported numeric expression ") l_expression)])
    if JR.truth (<- JR.call (<- JR.getField this "arguments") "containsKey_1" #[l_expression]) then
        return (JR.asD (<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.call (<- JR.call (<- JR.getField this "arguments") "get_1" #[l_expression]) "toString_0" #[])]))
    if JR.truth (<- JR.call (<- JR.getField (<- JR.getField this "state") "eventNumbers") "containsKey_1" #[l_expression]) then
        return (JR.asD (<- JR.call (<- JR.getField (<- JR.getField this "state") "eventNumbers") "get_1" #[l_expression]))
    let mut l_arrayStart : JV := (JR.asI (<- JR.call l_expression "indexOf_1" #[(JV.char 91)]))
    let mut l_arrayEnd : JV := (JR.asI (<- JR.call l_expression "indexOf_2" #[(JV.str "]."), (<- JR.add l_arrayStart (JV.int 1))]))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.gt l_arrayStart (JV.int 0)) (do pure (<- JR.gt l_arrayEnd l_arrayStart))) (do pure (JR.not (<- JR.call (<- JR.getField (<- JR.getField this "state") "structureStrings") "isEmpty_0" #[])))) then
        let mut l_arrayName : JV := (<- JR.callStatic "GDInstructionOperands" "path_1" #[(<- JR.call l_expression "substring_2" #[(JV.int 0), l_arrayStart])])
        let mut l_item : JV := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.call l_expression "substring_2" #[(<- JR.add l_arrayStart (JV.int 1)), l_arrayEnd])])))
        let mut l_key : JV := (<- JR.concat (<- JR.concat (<- JR.concat l_arrayName (JV.char 91)) l_item) (<- JR.call l_expression "substring_1" #[l_arrayEnd]))
        if JR.truth (<- JR.call (<- JR.getField (<- JR.getField this "state") "structureStrings") "containsKey_1" #[l_key]) then
            let mut l_valueText : JV := (<- JR.call (<- JR.getField (<- JR.getField this "state") "structureStrings") "get_1" #[l_key])
            return (JR.asD (<- JR.cond (<- JR.call l_valueText "isEmpty_0" #[]) (do pure (JV.int 0)) (do pure (<- JR.callStatic "Double" "parseDouble_1" #[l_valueText]))))
        pure ()
    let mut l_dot : JV := (JR.asI (<- JR.call l_expression "indexOf_1" #[(JV.char 46)]))
    if JR.truth (<- JR.cand (<- JR.gt l_dot (JV.int 0)) (do pure (JR.not (<- JR.call l_expression "startsWith_1" #[(JV.str "this.")])))) then
        let _ := (<- JR.call this "collect_2" #[(<- JR.call l_expression "substring_2" #[(JV.int 0), l_dot]), (<- JR.getField this "other")])
        if JR.truth (JR.not (<- JR.call (<- JR.getField this "other") "isEmpty_0" #[])) then
            let mut l_owner : JV := (<- JR.getField (<- JR.call this "sourceLayer_1" #[(<- JR.getField this "other")]) "gdObject")
            let mut l_path : JV := (<- JR.call l_expression "substring_1" #[(<- JR.add l_dot (JV.int 1))])
            let mut l_bracket : JV := (JR.asI (<- JR.call l_path "indexOf_1" #[(JV.char 91)]))
            if JR.truth (<- JR.cand (<- JR.gt l_bracket (JV.int 0)) (do pure (<- JR.call l_path "endsWith_1" #[(JV.str "]")]))) then
                let mut l_fieldName : JV := (<- JR.call l_path "substring_2" #[(JV.int 0), l_bracket])
                if JR.truth (JR.not (<- JR.call (<- JR.getField this "variables") "has_2" #[l_owner, l_fieldName])) then
                    return (JR.asD (JV.double 0.0))
                let mut l_array : JV := (<- JR.call (<- JR.getField this "variables") "get_2" #[l_owner, l_fieldName])
                let mut l_index : JV := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.call l_path "substring_2" #[(<- JR.add l_bracket (JV.int 1)), (<- JR.sub (<- JR.call l_path "length_0" #[]) (JV.int 1))])])))
                if JR.truth (<- JR.cor (<- JR.cor (JR.not (<- JR.call (<- JR.call l_array "getClass_0" #[]) "isArray_0" #[])) (do pure (<- JR.lt l_index (JV.int 0)))) (do pure (<- JR.ge l_index (<- JR.callStatic "Array" "getLength_1" #[l_array])))) then
                    return (JR.asD (JV.double 0.0))
                return (JR.asD (<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.call (<- JR.callStatic "Array" "get_2" #[l_array, l_index]) "toString_0" #[])]))
            return (JR.asD (<- JR.call this "numericVariable_2" #[l_owner, l_path]))
        pure ()
    let mut l_bracketStart : JV := (JR.asI (<- JR.call l_expression "indexOf_1" #[(JV.char 91)]))
    if JR.truth (<- JR.cand (<- JR.gt l_bracketStart (JV.int 0)) (do pure (<- JR.call l_expression "endsWith_1" #[(JV.str "]")]))) then
        let mut l_container : JV := (<- JR.call l_expression "substring_2" #[(JV.int 0), l_bracketStart])
        let mut l_parent : JV := (<- JR.call this "scope_1" #[l_container])
        let mut l_field : JV := (<- JR.callStatic "GDInstructionOperands" "path_1" #[l_container])
        if JR.truth (JR.not (<- JR.call (<- JR.getField this "variables") "has_2" #[l_parent, l_field])) then
            return (JR.asD (JV.double 0.0))
        let mut l_values : JV := (<- JR.call (<- JR.getField this "variables") "get_2" #[l_parent, l_field])
        if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.call l_values "getClass_0" #[]) "isArray_0" #[])) (do pure (<- JR.call (<- JR.call l_expression "substring_1" #[l_bracketStart]) "contains_1" #[(JV.str ".")]))) then
            return (JR.asD (<- JR.call this "numericVariable_2" #[l_parent, (<- JR.call this "structurePath_1" #[l_expression])]))
        let mut l_nested : JV := (JR.asI (<- JR.call l_expression "indexOf_2" #[(JV.str "]["), (<- JR.add l_bracketStart (JV.int 1))]))
        if JR.truth (<- JR.cand (<- JR.gt l_nested (JV.int 0)) (do pure (<- JR.instanceOf l_values "Object"))) then
            let mut l_row : JV := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.call l_expression "substring_2" #[(<- JR.add l_bracketStart (JV.int 1)), l_nested])])))
            let mut l_col : JV := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.call l_expression "substring_2" #[(<- JR.add l_nested (JV.int 2)), (<- JR.sub (<- JR.call l_expression "length_0" #[]) (JV.int 1))])])))
            let mut l_rows : JV := l_values
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.lt l_row (JV.int 0)) (do pure (<- JR.ge l_row (<- JR.alen l_rows)))) (do pure (<- JR.lt l_col (JV.int 0)))) (do pure (<- JR.ge l_col (<- JR.alen (<- JR.aget l_rows l_row))))) then
                return (JR.asD (JV.double 0.0))
            return (JR.asD (<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.aget (<- JR.aget l_rows l_row) l_col)]))
        let mut l_index : JV := (JR.asI (JR.toI (<- JR.call this "number_1" #[(<- JR.call l_expression "substring_2" #[(<- JR.add l_bracketStart (JV.int 1)), (<- JR.sub (<- JR.call l_expression "length_0" #[]) (JV.int 1))])])))
        if JR.truth (<- JR.cor (<- JR.cor (JR.not (<- JR.call (<- JR.call l_values "getClass_0" #[]) "isArray_0" #[])) (do pure (<- JR.lt l_index (JV.int 0)))) (do pure (<- JR.ge l_index (<- JR.callStatic "Array" "getLength_1" #[l_values])))) then
            return (JR.asD (JV.double 0.0))
        let mut l_entry : JV := (<- JR.callStatic "Array" "get_2" #[l_values, l_index])
        if JR.truth (<- JR.eq l_entry JV.null) then
            return (JR.asD (JV.double 0.0))
        if JR.truth (<- JR.instanceOf l_entry "Number") then
            return (JR.asD (<- JR.call (l_entry) "doubleValue_0" #[]))
        return (JR.asD (<- JR.callStatic "Double" "parseDouble_1" #[(<- JR.call l_entry "toString_0" #[])]))
    return (JR.asD (<- JR.call this "numericVariable_2" #[(<- JR.call this "scope_1" #[l_expression]), (<- JR.callStatic "GDInstructionOperands" "path_1" #[l_expression])]))


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scene : JV := (JR.arg jargs 0)
    let mut l_game : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "scene" l_scene
    JR.setField this "game" l_game
    JR.setField this "state" (<- JR.getField l_scene "instructions")
    JR.setField this "variables" (<- JR.getField (<- JR.getField this "state") "variables")
    pure this

initialize JR.registerClass {
    name := "GDInstructionOperands",
    javaName := "org.allbinary.game.canvas.GDInstructionOperands",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("scene", JV.null), ("game", JV.null), ("state", JV.null), ("variables", JV.null), ("util", JV.null), ("arguments", JV.null), ("selection", JV.null), ("other", JV.null), ("context", JV.null), ("selected", (JV.int 0)), ("nearestNode", (JV.int 0)), ("instanceFilters", JV.null), ("pointerSource", (JV.bool false)), ("pointerSelection", JV.null), ("countLayers", JV.null), ("positionFilters", JV.null), ("pointOffsetX", (JV.int 0)), ("pointOffsetY", (JV.int 0))],
    statics := #[("RANKS_PER_SUIT", (JR.asI (JV.int 13))), ("SUITS", (JR.asI (JV.int 4))), ("GRID_NEIGHBORS", (JV.str "__Minesweeper.Neighbors")), ("NO_FILTERS", JV.null)],
    methods := #[
        ("cardColor_1", #["double"], true, m_cardColor_1), 
        ("cardId_2", #["GDGameLayer", "String"], false, m_cardId_2), 
        ("setCardId_3", #["GDGameLayer", "String", "double"], false, m_setCardId_3), 
        ("cardNumber_2", #["double", "String"], true, m_cardNumber_2), 
        ("checkCard_4", #["GDGameLayer", "String", "String", "String"], false, m_checkCard_4), 
        ("sourceLayer_1", #["ArrayList"], false, m_sourceLayer_1), 
        ("addPositionFilter_5", #["String", "boolean", "String", "String", "boolean"], false, m_addPositionFilter_5), 
        ("pickedCount_2", #["String", "ArrayList"], false, m_pickedCount_2), 
        ("countInstances_2", #["String", "boolean"], false, m_countInstances_2), 
        ("collect_2", #["String", "ArrayList"], false, m_collect_2), 
        ("copyGridFields_3", #["GDGameLayer", "GDGameLayer", "StringArrArr"], false, m_copyGridFields_3), 
        ("collectScene_2", #["String", "ArrayList"], false, m_collectScene_2), 
        ("owner_1", #["String"], false, m_owner_1), 
        ("unquote_1", #["String"], true, m_unquote_1), 
        ("compare_3", #["double", "String", "double"], true, m_compare_3), 
        ("expressionProperty_2", #["GDObject", "String"], false, m_expressionProperty_2), 
        ("halfExtent_2", #["GDObject", "boolean"], true, m_halfExtent_2), 
        ("edgeCoordinate_2", #["GDGameLayer", "String"], true, m_edgeCoordinate_2), 
        ("movingCenter_2", #["GDGameLayer", "boolean"], true, m_movingCenter_2), 
        ("distanceToClosestEdge_2", #["GDGameLayer", "GDGameLayer"], true, m_distanceToClosestEdge_2), 
        ("rectangleObjects_1", #["String"], false, m_rectangleObjects_1), 
        ("property_2", #["GDObject", "String"], true, m_property_2), 
        ("operator_2", #["String", "String"], true, m_operator_2), 
        ("term_1", #["String"], true, m_term_1), 
        ("path_1", #["String"], true, m_path_1), 
        ("scope_1", #["String"], false, m_scope_1), 
        ("stringValue_1", #["Any"], true, m_stringValue_1), 
        ("variableText_2", #["Any", "String"], false, m_variableText_2), 
        ("channel_4", #["double", "double", "double", "int"], true, m_channel_4), 
        ("rgbMean_1", #["String"], false, m_rgbMean_1), 
        ("hslToRgb_1", #["String"], false, m_hslToRgb_1), 
        ("cameraLayer_1", #["String"], false, m_cameraLayer_1), 
        ("structurePath_1", #["String"], false, m_structurePath_1), 
        ("objectText_2", #["String", "String"], false, m_objectText_2), 
        ("choose_1", #["String"], false, m_choose_1), 
        ("parseChoice_1", #["String"], true, m_parseChoice_1), 
        ("digits_2", #["long", "int"], false, m_digits_2), 
        ("text_1", #["String"], false, m_text_1), 
        ("numericVariable_2", #["Any", "String"], false, m_numericVariable_2), 
        ("behaviorValue_3", #["GDGameLayer", "String", "String"], false, m_behaviorValue_3), 
        ("groupCenter_2", #["String", "boolean"], false, m_groupCenter_2), 
        ("betweenPositions_2", #["String", "boolean"], false, m_betweenPositions_2), 
        ("number_1", #["String"], false, m_number_1), 
        ("jinit_2", #["GDSceneGlobals", "GDGlobals"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionOperands


namespace jclass_GDInstructionOperands_PositionFilter

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.arg jargs 0)
    let mut l_horizontal : JV := (JR.arg jargs 1)
    let mut l_op : JV := (JR.arg jargs 2)
    let mut l_threshold : JV := (JR.arg jargs 3)
    let mut l_inverted : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "target" l_target
    JR.setField this "horizontal" l_horizontal
    JR.setField this "op" l_op
    JR.setField this "threshold" l_threshold
    JR.setField this "inverted" l_inverted
    pure this

initialize JR.registerClass {
    name := "GDInstructionOperands_PositionFilter",
    javaName := "org.allbinary.game.canvas.GDInstructionOperands$PositionFilter",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("target", JV.null), ("horizontal", (JV.bool false)), ("op", JV.null), ("threshold", JV.null), ("inverted", (JV.bool false))],
    statics := #[],
    methods := #[
        ("jinit_5", #["String", "boolean", "String", "String", "boolean"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionOperands_PositionFilter


