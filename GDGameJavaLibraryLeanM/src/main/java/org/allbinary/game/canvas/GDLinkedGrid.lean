-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDLinkedGrid

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_enqueue_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_open : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let mut l_left : JV := (JR.asI (JV.int 0))
    let mut l_right : JV := (JR.asI (<- JR.call l_open "size_0" #[]))
    repeat
        if !(JR.truth (<- JR.lt l_left l_right)) then break
        let mut l_middle : JV := (JR.asI (<- JR.div ((<- JR.add l_left l_right)) (JV.int 2)))
        let mut l_current : JV := (<- JR.call l_open "get_1" #[l_middle])
        if JR.truth (<- JR.cor (<- JR.lt (<- JR.getField l_current "cost") (<- JR.getField l_node "cost")) (do pure ((<- JR.cand (<- JR.eq (<- JR.getField l_current "cost") (<- JR.getField l_node "cost")) (do pure (<- JR.lt (<- JR.getField l_current "depth") (<- JR.getField l_node "depth"))))))) then
            l_right := (JR.asI l_middle)
            pure ()
        else
            l_left := (JR.asI (<- JR.add l_middle (JV.int 1)))
            pure ()
        pure ()
    let _ := (<- JR.call l_open "add_2" #[l_left, l_node])
    pure JV.null


def m_pathAction_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_operation : JV := (JR.arg jargs 1)
    let _ := (<- JR.call l_data "collect_2" #[(<- JR.call l_data "p_1" #[(JV.int 0)]), (<- JR.getField l_data "selection")])
    let mut l_terrain : JV := (<- JR.new "ArrayList" #[])
    let mut l_destinations : JV := (<- JR.new "ArrayList" #[])
    if JR.truth (<- JR.call l_operation "equals_1" #[(JV.str "MoveTo")]) then
        let _ := (<- JR.call l_data "collect_2" #[(<- JR.call l_data "p_1" #[(JV.int 2)]), l_terrain])
        let _ := (<- JR.call l_data "collect_2" #[(<- JR.call l_data "p_1" #[(JV.int 3)]), l_destinations])
        pure ()
    let mut l_result : JV := (JV.bool false)
    if true then
        JR.setField l_data "selected" (JV.int 0)
        let mut jfor1 := true
        repeat
            if !jfor1 then
                JR.setField l_data "selected" (JR.inc (<- JR.getField l_data "selected"))
                pure ()
            jfor1 := false
            if !(JR.truth (<- JR.lt (<- JR.getField l_data "selected") (<- JR.call (<- JR.getField l_data "selection") "size_0" #[]))) then break
            let mut l_actor : JV := (<- JR.call (<- JR.getField l_data "selection") "get_1" #[(<- JR.getField l_data "selected")])
            if JR.truth (<- JR.call l_actor "isDestroyed_0" #[]) then
                continue
            if JR.truth (<- JR.call l_operation "equals_1" #[(JV.str "MoveTo")]) then
                let mut l_motion : JV := (<- JR.new "GDLinkedGrid_Motion" #[])
                if JR.truth (<- JR.call l_motion "route_5" #[l_data, l_actor, l_terrain, l_destinations, (<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 4)])])]) then
                    let _ := (<- JR.call (<- JR.getField (<- JR.getField l_data "state") "linkMotion") "put_2" #[l_actor, l_motion])
                    l_result := (JV.bool true)
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getField (<- JR.getField l_data "state") "linkMotion") "remove_1" #[l_actor])
                    pure ()
                continue
            let mut l_motion : JV := (<- JR.call (<- JR.getField (<- JR.getField l_data "state") "linkMotion") "get_1" #[l_actor])
            if JR.truth (<- JR.eq l_motion JV.null) then
                continue
            if JR.truth (<- JR.call l_operation "equals_1" #[(JV.str "ForgetPath")]) then
                let _ := (<- JR.call (<- JR.getField (<- JR.getField l_data "state") "linkMotion") "remove_1" #[l_actor])
                l_result := (JV.bool true)
                pure ()
            else
                if JR.truth (<- JR.cor (<- JR.cor (<- JR.cand (<- JR.call l_operation "equals_1" #[(JV.str "HasReachedNode")]) (do pure (<- JR.getField l_motion "atNode"))) (do pure (<- JR.cand (<- JR.call l_operation "equals_1" #[(JV.str "HasReachedDestination")]) (do pure (<- JR.call l_motion "arrived_0" #[]))))) (do pure (<- JR.cand (<- JR.call l_operation "equals_1" #[(JV.str "IsMoving")]) (do pure (<- JR.call l_motion "moving_0" #[]))))) then
                    l_result := (JV.bool true)
                    pure ()
            pure ()
        pure ()
    return l_result


def m_reach_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.asI (JR.arg jargs 1))
    let mut l_weighted : JV := (JR.arg jargs 2)
    let mut l_matches : JV := (<- JR.call (<- JR.getField l_data "state") "picks_1" #[l_node])
    let _ := (<- JR.call l_matches "reset_0" #[])
    let mut l_candidates : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.call l_data "collectScene_2" #[(<- JR.call l_data "p_1" #[(JV.int 1)]), l_candidates])
    for jeach2 in (<- JR.elements l_candidates) do
        let mut l_layer : JV := jeach2
        let _ := (<- JR.call l_matches "consider_1" #[l_layer])
        pure ()
    let _ := (<- JR.call l_data "collect_2" #[(<- JR.call l_data "p_1" #[(JV.int 1)]), l_candidates])
    let mut l_available : JV := (<- JR.new "IdentityHashMap" #[])
    for jeach3 in (<- JR.elements l_candidates) do
        let mut l_layer : JV := jeach3
        if JR.truth (JR.not (<- JR.call l_layer "isDestroyed_0" #[])) then
            let _ := (<- JR.call l_available "put_2" #[l_layer, (JV.bool true)])
            pure ()
        pure ()
    let mut l_targets : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.call l_data "collect_2" #[(<- JR.call l_data "p_1" #[(JV.int 2)]), l_targets])
    if JR.truth (<- JR.cor (<- JR.call l_targets "isEmpty_0" #[]) (do pure (<- JR.call l_available "isEmpty_0" #[]))) then
        return (JV.bool false)
    let mut l_initial : JV := (<- JR.cond l_weighted (do pure (<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 3)])])) (do pure (JV.str "")))
    let mut l_limit : JV := (JR.asD (<- JR.call l_data "n_1" #[(<- JR.cond l_weighted (do pure (JV.int 4)) (do pure (JV.int 3)))]))
    let mut l_costClass : JV := (<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(<- JR.cond l_weighted (do pure (JV.int 5)) (do pure (JV.int 4)))])])
    let mut l_maxDepth : JV := (JR.asD (<- JR.cond l_weighted (do pure (<- JR.call l_data "n_1" #[(JV.int 6)])) (do pure (<- JR.getStatic "Integer" "MAX_VALUE"))))
    let mut l_skipFirst : JV := (<- JR.cand l_weighted (do pure ((<- JR.cor (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[(<- JR.call l_data "p_1" #[(JV.int 7)])]) (do pure (<- JR.call (JV.str "true") "equalsIgnoreCase_1" #[(<- JR.call l_data "p_1" #[(JV.int 7)])]))))))
    let mut l_path : JV := (<- JR.concat (JV.str "linktools_Cost.") l_costClass)
    let mut l_open : JV := (<- JR.new "ArrayList" #[])
    for jeach4 in (<- JR.elements l_targets) do
        let mut l_target : JV := jeach4
        if JR.truth (<- JR.call l_target "isDestroyed_0" #[]) then
            continue
        let mut l_start : JV := (JR.asD (<- JR.cond (<- JR.call l_initial "isEmpty_0" #[]) (do pure (JV.int 0)) (do pure (<- JR.call l_data "numericVariable_2" #[(<- JR.getField l_target "gdObject"), l_initial]))))
        let _ := (<- JR.call (<- JR.getField l_data "variables") "set_3" #[(<- JR.getField l_target "gdObject"), (<- JR.getStatic "GDLinkedGrid" "DISTANCE"), l_start])
        let _ := (<- JR.callStatic "GDLinkedGrid" "enqueue_2" #[l_open, (<- JR.new "GDLinkedGrid_Node" #[l_target, l_start, (JV.int 0)])])
        pure ()
    let mut l_found : JV := (JV.bool false)
    repeat
        if !(JR.truth (JR.not (<- JR.call l_open "isEmpty_0" #[]))) then break
        let mut l_current : JV := (<- JR.call l_open "remove_1" #[(<- JR.sub (<- JR.call l_open "size_0" #[]) (JV.int 1))])
        if JR.truth (<- JR.ge (<- JR.getField l_current "depth") l_maxDepth) then
            continue
        let mut l_links : JV := (<- JR.getField (<- JR.getField l_current "layer") "linkedGDGameLayerList")
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            let mut jfor2 := true
            repeat
                if !jfor2 then
                    l_i := (JR.inc l_i)
                    pure ()
                jfor2 := false
                if !(JR.truth (<- JR.lt l_i (<- JR.call l_links "size_0" #[]))) then break
                let mut l_next : JV := (<- JR.call l_links "get_1" #[l_i])
                if JR.truth (JR.not (<- JR.call l_available "containsKey_1" #[l_next])) then
                    continue
                if JR.truth (<- JR.cand (JR.not (<- JR.call l_costClass "isEmpty_0" #[])) (do pure (JR.not (<- JR.call (<- JR.getField l_data "variables") "has_2" #[(<- JR.getField l_next "gdObject"), l_path])))) then
                    continue
                let mut l_terrain : JV := (JR.asD (<- JR.cond (<- JR.call l_costClass "isEmpty_0" #[]) (do pure (JV.int 1)) (do pure (<- JR.call l_data "numericVariable_2" #[(<- JR.getField l_next "gdObject"), l_path]))))
                let mut l_cost : JV := (JR.asD (<- JR.cond (<- JR.cor (<- JR.eq l_terrain (JV.double 0.0)) (do pure l_weighted)) (do pure l_terrain) (do pure (JV.int 1))))
                if JR.truth (<- JR.gt (<- JR.add (<- JR.getField l_current "cost") l_cost) l_limit) then
                    continue
                let mut l_sum : JV := (JR.asD (<- JR.cond (<- JR.cand l_skipFirst (do pure (<- JR.eq (<- JR.getField l_current "depth") (JV.int 0)))) (do pure (<- JR.getField l_current "cost")) (do pure (<- JR.add (<- JR.getField l_current "cost") l_cost))))
                let _ := (<- JR.call l_available "remove_1" #[l_next])
                let _ := (<- JR.call l_matches "include_1" #[l_next])
                l_found := (JV.bool true)
                let _ := (<- JR.call (<- JR.getField l_data "variables") "set_3" #[(<- JR.getField l_next "gdObject"), (<- JR.getStatic "GDLinkedGrid" "DISTANCE"), l_sum])
                let _ := (<- JR.callStatic "GDLinkedGrid" "enqueue_2" #[l_open, (<- JR.new "GDLinkedGrid_Node" #[l_next, l_sum, (<- JR.add (<- JR.getField l_current "depth") (JV.int 1))])])
                pure ()
            pure ()
        pure ()
    return l_found


def m_snap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asD (<- JR.call l_data "n_1" #[(JV.int 2)]))
    let mut l_height : JV := (JR.asD (<- JR.call l_data "n_1" #[(JV.int 3)]))
    if JR.truth (JR.not ((<- JR.cand (<- JR.gt l_width (JV.double 0.0)) (do pure (<- JR.gt l_height (JV.double 0.0)))))) then
        return (JV.bool false)
    let mut l_offsetX : JV := (JR.asD (<- JR.call l_data "n_1" #[(JV.int 4)]))
    let mut l_offsetY : JV := (JR.asD (<- JR.call l_data "n_1" #[(JV.int 5)]))
    let _ := (<- JR.call l_data "collect_2" #[(<- JR.call l_data "p_1" #[(JV.int 1)]), (<- JR.getField l_data "selection")])
    for jeach5 in (<- JR.elements (<- JR.getField l_data "selection")) do
        let mut l_layer : JV := jeach5
        if JR.truth (<- JR.call l_layer "isDestroyed_0" #[]) then
            continue
        let mut l_x : JV := (JR.asD (<- JR.div ((<- JR.sub (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "X_0" #[])) l_offsetX)) l_width))
        let mut l_y : JV := (JR.asD (<- JR.div ((<- JR.sub (JR.toD (<- JR.call (<- JR.getField l_layer "gdObject") "Y_0" #[])) l_offsetY)) l_height))
        let mut l_col : JV := (JR.asJ (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JV.double 2.0) l_x)]))
        let mut l_row : JV := (JR.asJ (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JV.double 2.0) l_y)]))
        if JR.truth (<- JR.ne (<- JR.rem ((<- JR.add l_col l_row)) (JV.long 2)) (JV.long 0)) then
            let mut l_dx : JV := (JR.asD (<- JR.sub l_x (<- JR.mul (JR.toD l_col) (JV.double 0.5))))
            let mut l_dy : JV := (JR.asD (<- JR.sub l_y (<- JR.mul (JR.toD l_row) (JV.double 0.5))))
            if JR.truth (<- JR.gt (<- JR.callStatic "Math" "abs_1" #[l_dx]) (<- JR.callStatic "Math" "abs_1" #[l_dy])) then
                l_col := (JR.castLike l_col (<- JR.add l_col (JR.toJ (<- JR.cond (<- JR.gt l_dx (JV.double 0.0)) (do pure (JV.int 1)) (do pure (JV.int (-1)))))))
                pure ()
            else
                l_row := (JR.castLike l_row (<- JR.add l_row (JR.toJ (<- JR.cond (<- JR.gt l_dy (JV.double 0.0)) (do pure (JV.int 1)) (do pure (JV.int (-1)))))))
                pure ()
            pure ()
        let _ := (<- JR.call l_layer "setPosition_3" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add l_offsetX (<- JR.mul (<- JR.mul (JR.toD l_col) (JV.double 0.5)) l_width))])), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add l_offsetY (<- JR.mul (<- JR.mul (JR.toD l_row) (JV.double 0.5)) l_height))])), (<- JR.call l_layer "getZP_0" #[])])
        let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
        pure ()
    return (JV.bool true)


def m_linkIsometric_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asD (<- JR.call l_data "n_1" #[(JV.int 3)]))
    let mut l_height : JV := (JR.asD (<- JR.call l_data "n_1" #[(JV.int 4)]))
    if JR.truth (JR.not ((<- JR.cand (<- JR.gt l_width (JV.double 0.0)) (do pure (<- JR.gt l_height (JV.double 0.0)))))) then
        return (JV.bool false)
    let mut l_diagonal : JV := (<- JR.cor (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[(<- JR.call l_data "p_1" #[(JV.int 5)])]) (do pure (<- JR.call (JV.str "true") "equalsIgnoreCase_1" #[(<- JR.call l_data "p_1" #[(JV.int 5)])])))
    let mut l_neighbors : JV := (<- JR.new "ArrayList" #[])
    let _ := (<- JR.call l_data "collect_2" #[(<- JR.call l_data "p_1" #[(JV.int 1)]), (<- JR.getField l_data "selection")])
    let _ := (<- JR.call l_data "collect_2" #[(<- JR.call l_data "p_1" #[(JV.int 2)]), l_neighbors])
    for jeach6 in (<- JR.elements (<- JR.getField l_data "selection")) do
        let mut l_source : JV := jeach6
        if JR.truth (<- JR.call l_source "isDestroyed_0" #[]) then
            continue
        for jeach7 in (<- JR.elements l_neighbors) do
            let mut l_neighbor : JV := jeach7
            if JR.truth (<- JR.cor (<- JR.eq l_source l_neighbor) (do pure (<- JR.call l_neighbor "isDestroyed_0" #[]))) then
                continue
            let mut l_x : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.call (<- JR.getField l_source "gdObject") "X_0" #[]) (<- JR.call (<- JR.getField l_neighbor "gdObject") "X_0" #[]))]))
            let mut l_y : JV := (JR.asD (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.call (<- JR.getField l_source "gdObject") "Y_0" #[]) (<- JR.call (<- JR.getField l_neighbor "gdObject") "Y_0" #[]))]))
            if JR.truth (<- JR.cor (<- JR.callStatic "GDLinkedGrid" "inCell_4" #[(<- JR.sub l_x (<- JR.mul l_width (JV.double 0.5))), (<- JR.sub l_y (<- JR.mul l_height (JV.double 0.5))), l_width, l_height]) (do pure ((<- JR.cand l_diagonal (do pure ((<- JR.cor (<- JR.callStatic "GDLinkedGrid" "inCell_4" #[(<- JR.sub l_x l_width), l_y, l_width, l_height]) (do pure (<- JR.callStatic "GDLinkedGrid" "inCell_4" #[l_x, (<- JR.sub l_y l_height), l_width, l_height]))))))))) then
                let _ := (<- JR.callStatic "GDInstruction" "link_2" #[l_source, l_neighbor])
                pure ()
            pure ()
        pure ()
    return (JV.bool true)


def m_inCell_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    let mut l_width : JV := (JR.asD (JR.arg jargs 2))
    let mut l_height : JV := (JR.asD (JR.arg jargs 3))
    return (<- JR.lt (<- JR.add (<- JR.div (<- JR.callStatic "Math" "abs_1" #[l_x]) l_width) (<- JR.div (<- JR.callStatic "Math" "abs_1" #[l_y]) l_height)) (JV.double 0.5))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDLinkedGrid",
    javaName := "org.allbinary.game.canvas.GDLinkedGrid",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("DISTANCE", (JV.str "__linkTools.weightSum"))],
    methods := #[
        ("enqueue_2", #["ArrayList", "Node"], true, m_enqueue_2), 
        ("pathAction_2", #["GDInstruction", "String"], true, m_pathAction_2), 
        ("reach_3", #["GDInstruction", "int", "boolean"], true, m_reach_3), 
        ("snap_1", #["GDInstruction"], true, m_snap_1), 
        ("linkIsometric_1", #["GDInstruction"], true, m_linkIsometric_1), 
        ("inCell_4", #["double", "double", "double", "double"], true, m_inCell_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDLinkedGrid


namespace jclass_GDLinkedGrid_Node

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_cost : JV := (JR.asD (JR.arg jargs 1))
    let mut l_depth : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "layer" l_layer
    JR.setField this "cost" (JR.asD l_cost)
    JR.setField this "depth" (JR.asI l_depth)
    pure this

initialize JR.registerClass {
    name := "GDLinkedGrid_Node",
    javaName := "org.allbinary.game.canvas.GDLinkedGrid$Node",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("layer", JV.null), ("cost", (JV.double 0.0)), ("depth", (JV.int 0))],
    statics := #[],
    methods := #[
        ("jinit_3", #["GDGameLayer", "double", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDLinkedGrid_Node


namespace jclass_GDLinkedGrid_Motion

def jfields (this : JV) : JM JV := do
    JR.setField this "path" (<- JR.new "ArrayList" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_moving_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.lt (<- JR.getField this "next") (<- JR.call (<- JR.getField this "path") "size_0" #[]))


def m_arrived_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cand (<- JR.getField this "atNode") (do pure (JR.not (<- JR.call this "moving_0" #[]))))


def m_route_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_actor : JV := (JR.arg jargs 1)
    let mut l_terrain : JV := (JR.arg jargs 2)
    let mut l_destinations : JV := (JR.arg jargs 3)
    let mut l_costClass : JV := (JR.arg jargs 4)
    let _ := (<- JR.call (<- JR.getField this "path") "clear_0" #[])
    JR.setField this "next" (JR.asI (JV.int 0))
    JR.setField this "atNode" (JV.bool false)
    JR.setField this "speed" (JR.asD (JV.double 0.0))
    JR.setField this "x" (JR.asD (JR.toD (<- JR.call (<- JR.getField l_actor "gdObject") "X_0" #[])))
    JR.setField this "y" (JR.asD (JR.toD (<- JR.call (<- JR.getField l_actor "gdObject") "Y_0" #[])))
    let mut l_toward : JV := (<- JR.new "IdentityHashMap" #[])
    let mut l_available : JV := (<- JR.new "IdentityHashMap" #[])
    for jeach0 in (<- JR.elements l_terrain) do
        let mut l_cell : JV := jeach0
        if JR.truth (JR.not (<- JR.call l_cell "isDestroyed_0" #[])) then
            let _ := (<- JR.call l_available "put_2" #[l_cell, (JV.bool true)])
            pure ()
        pure ()
    let mut l_open : JV := (<- JR.new "ArrayList" #[])
    for jeach1 in (<- JR.elements l_destinations) do
        let mut l_destination : JV := jeach1
        if JR.truth (JR.not (<- JR.call l_destination "isDestroyed_0" #[])) then
            let _ := (<- JR.call l_open "add_1" #[(<- JR.new "GDLinkedGrid_Node" #[l_destination, (JV.int 0), (JV.int 0)])])
            let _ := (<- JR.call l_available "remove_1" #[l_destination])
            pure ()
        pure ()
    let mut l_field : JV := (<- JR.concat (JV.str "linktools_Cost.") l_costClass)
    repeat
        if !(JR.truth (<- JR.cand (JR.not (<- JR.call l_open "isEmpty_0" #[])) (do pure (JR.not (<- JR.call l_toward "containsKey_1" #[l_actor]))))) then break
        let mut l_current : JV := (<- JR.call l_open "remove_1" #[(<- JR.sub (<- JR.call l_open "size_0" #[]) (JV.int 1))])
        let mut l_linked : JV := (<- JR.getField (<- JR.getField l_current "layer") "linkedGDGameLayerList")
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            let mut jfor0 := true
            repeat
                if !jfor0 then
                    l_i := (JR.inc l_i)
                    pure ()
                jfor0 := false
                if !(JR.truth (<- JR.lt l_i (<- JR.call l_linked "size_0" #[]))) then break
                let mut l_adjacent : JV := (<- JR.call l_linked "get_1" #[l_i])
                if JR.truth (<- JR.eq l_adjacent l_actor) then
                    let _ := (<- JR.call l_toward "put_2" #[l_actor, (<- JR.getField l_current "layer")])
                    break
                if JR.truth (<- JR.eq (<- JR.call l_available "remove_1" #[l_adjacent]) JV.null) then
                    continue
                if JR.truth (<- JR.cand (JR.not (<- JR.call l_costClass "isEmpty_0" #[])) (do pure (JR.not (<- JR.call (<- JR.getField l_data "variables") "has_2" #[(<- JR.getField l_adjacent "gdObject"), l_field])))) then
                    continue
                let mut l_weight : JV := (JR.asD (<- JR.cond (<- JR.call l_costClass "isEmpty_0" #[]) (do pure (JV.int 1)) (do pure (<- JR.call l_data "numericVariable_2" #[(<- JR.getField l_adjacent "gdObject"), l_field]))))
                let _ := (<- JR.call l_toward "put_2" #[l_adjacent, (<- JR.getField l_current "layer")])
                let _ := (<- JR.callStatic "GDLinkedGrid" "enqueue_2" #[l_open, (<- JR.new "GDLinkedGrid_Node" #[l_adjacent, (<- JR.add (<- JR.getField l_current "cost") l_weight), (<- JR.add (<- JR.getField l_current "depth") (JV.int 1))])])
                pure ()
            pure ()
        pure ()
    let mut l_step : JV := l_actor
    repeat
        if !(JR.truth (<- JR.call l_toward "containsKey_1" #[l_step])) then break
        let mut l_destination : JV := (<- JR.call l_toward "get_1" #[l_step])
        if JR.truth (<- JR.cor (<- JR.ne (<- JR.call (<- JR.getField l_destination "gdObject") "X_0" #[]) (<- JR.call (<- JR.getField l_step "gdObject") "X_0" #[])) (do pure (<- JR.ne (<- JR.call (<- JR.getField l_destination "gdObject") "Y_0" #[]) (<- JR.call (<- JR.getField l_step "gdObject") "Y_0" #[])))) then
            let _ := (<- JR.call (<- JR.getField this "path") "add_1" #[(<- JR.arrayOf "I" #[(<- JR.call (<- JR.getField l_destination "gdObject") "X_0" #[]), (<- JR.call (<- JR.getField l_destination "gdObject") "Y_0" #[])])])
            pure ()
        l_step := l_destination
        pure ()
    return (<- JR.call this "moving_0" #[])


def m_step_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_actor : JV := (JR.arg jargs 0)
    let mut l_millis : JV := (JR.asJ (JR.arg jargs 1))
    let mut l_acceleration : JV := (JR.asD (JR.arg jargs 2))
    let mut l_maximum : JV := (JR.asD (JR.arg jargs 3))
    let mut l_rotate : JV := (JR.arg jargs 4)
    let mut l_rotationSpeed : JV := (JR.asD (JR.arg jargs 5))
    let mut l_offset : JV := (JR.asD (JR.arg jargs 6))
    if JR.truth (JR.not (<- JR.call this "moving_0" #[])) then
        return JV.null
    let mut l_dt : JV := (JR.asD (<- JR.div (JR.toD l_millis) (JV.double 1000.0)))
    JR.setField this "speed" (JR.asD (<- JR.callStatic "Math" "min_2" #[l_maximum, (<- JR.add (<- JR.getField this "speed") (<- JR.mul l_acceleration l_dt))]))
    let mut l_target : JV := (<- JR.call (<- JR.getField this "path") "get_1" #[(<- JR.getField this "next")])
    let mut l_dx : JV := (JR.asD (<- JR.sub (JR.toD (<- JR.aget l_target (JV.int 0))) (<- JR.getField this "x")))
    let mut l_dy : JV := (JR.asD (<- JR.sub (JR.toD (<- JR.aget l_target (JV.int 1))) (<- JR.getField this "y")))
    let mut l_remaining : JV := (JR.asD (<- JR.callStatic "Math" "hypot_2" #[l_dx, l_dy]))
    let mut l_travel : JV := (JR.asD (<- JR.mul (<- JR.getField this "speed") l_dt))
    JR.setField this "atNode" (<- JR.le l_remaining l_travel)
    if JR.truth (<- JR.getField this "atNode") then
        JR.setField this "x" (JR.asD (JR.toD (<- JR.aget l_target (JV.int 0))))
        JR.setField this "y" (JR.asD (JR.toD (<- JR.aget l_target (JV.int 1))))
        JR.setField this "next" (JR.inc (<- JR.getField this "next"))
        if JR.truth (JR.not (<- JR.call this "moving_0" #[])) then
            JR.setField this "speed" (JR.asD (JV.double 0.0))
            pure ()
        pure ()
    else
        JR.setField this "x" (JR.castLike (<- JR.getField this "x") (<- JR.add (<- JR.getField this "x") (<- JR.div (<- JR.mul l_dx l_travel) l_remaining)))
        JR.setField this "y" (JR.castLike (<- JR.getField this "y") (<- JR.add (<- JR.getField this "y") (<- JR.div (<- JR.mul l_dy l_travel) l_remaining)))
        pure ()
    if JR.truth l_rotate then
        let mut l_heading : JV := (JR.asD (<- JR.add (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[l_dy, l_dx])]) l_offset))
        let mut l_angle : JV := (JR.asD (JR.toD (<- JR.call (<- JR.getField l_actor "gdObject") "Angle_0" #[])))
        let mut l_turn : JV := (JR.asD (<- JR.callStatic "Math" "IEEEremainder_2" #[(<- JR.sub l_heading l_angle), (JV.int 360)]))
        let mut l_maxTurn : JV := (JR.asD (<- JR.mul l_rotationSpeed l_dt))
        let _ := (<- JR.call (<- JR.getField l_actor "gdObject") "setAngle_2" #[(JR.toS (<- JR.callStatic "Math" "round_1" #[(<- JR.add l_angle (<- JR.callStatic "Math" "max_2" #[(JR.neg l_maxTurn), (<- JR.callStatic "Math" "min_2" #[l_maxTurn, l_turn])]))])), l_actor])
        pure ()
    let _ := (<- JR.call l_actor "setPosition_3" #[(JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField this "x")])), (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.getField this "y")])), (<- JR.call l_actor "getZP_0" #[])])
    let _ := (<- JR.call l_actor "updateGDObject_1" #[(JV.int 0)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDLinkedGrid_Motion",
    javaName := "org.allbinary.game.canvas.GDLinkedGrid$Motion",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("path", JV.null), ("next", (JV.int 0)), ("x", (JV.double 0.0)), ("y", (JV.double 0.0)), ("speed", (JV.double 0.0)), ("atNode", (JV.bool false))],
    statics := #[],
    methods := #[
        ("moving_0", #[], false, m_moving_0), 
        ("arrived_0", #[], false, m_arrived_0), 
        ("route_5", #["GDInstruction", "GDGameLayer", "ArrayList", "ArrayList", "String"], false, m_route_5), 
        ("step_7", #["GDGameLayer", "long", "double", "double", "boolean", "double", "double"], false, m_step_7), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDLinkedGrid_Motion


