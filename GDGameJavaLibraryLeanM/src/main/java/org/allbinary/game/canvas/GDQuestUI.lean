-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDQuestUI

def jfields (this : JV) : JM JV := do
    JR.setField this "items" (<- JR.new "LinkedHashMap" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_panel_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_title : JV := (JR.arg jargs 1)
    let mut l_inventory : JV := (JR.arg jargs 2)
    let mut l_w : JV := (JR.asI (JR.arg jargs 3))
    let mut l_h : JV := (JR.asI (JR.arg jargs 4))
    JR.setField this "enabled" (JV.bool true)
    return (<- JR.new "GDQuestUI_Panel" #[this, l_type, l_title, l_inventory, l_w, l_h])


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "items") "clear_0" #[])
    JR.setField this "enabled" (JV.bool false)
    pure JV.null


def m_quantity_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_inventory : JV := (JR.arg jargs 1)
    let mut l_id : JV := (JR.arg jargs 2)
    let mut l_count : JV := (JR.asI (JR.arg jargs 3))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "items") "containsKey_1" #[l_id])) then
        let _ := (<- JR.call (<- JR.getField this "items") "put_2" #[l_id, (<- JR.new "GDQuestUI_Item" #[l_id, (JV.bool false)])])
        pure ()
    let mut l_total : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_count]))
    JR.setField (<- JR.call (<- JR.getField this "items") "get_1" #[l_id]) "count" l_total
    let _ := (<- JR.call (<- JR.getField l_data "variables") "set_3" #[(<- JR.getField l_data "scene"), (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Inventories.") l_inventory) (JV.str ".")) l_id) (JV.str ".Count")), l_total])
    pure JV.null


def m_process_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_instruction : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (JV.str "InventoryUI::DefineItem") "equals_1" #[l_instruction]) then
        let _ := (<- JR.call (<- JR.getField this "items") "put_2" #[(<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 1)])]), (<- JR.new "GDQuestUI_Item" #[(<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 2)])]), (<- JR.call (JV.str "Consumable") "equals_1" #[(<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 5)])])])])])
        return (JV.bool true)
    if JR.truth (<- JR.call (JV.str "Inventories::SetItemCount") "equals_1" #[l_instruction]) then
        let _ := (<- JR.call this "quantity_4" #[l_data, (<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 3)])]), (<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 4)])]), (JR.toI (<- JR.call l_data "n_1" #[(JV.int 2)]))])
        return (JV.bool true)
    if JR.truth (<- JR.cor (<- JR.call (JV.str "InventoryUI::AddItems") "equals_1" #[l_instruction]) (do pure (<- JR.call (JV.str "Inventories::RemoveItem") "equals_1" #[l_instruction]))) then
        let mut l_id : JV := (<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 2)])])
        let mut l_current : JV := (JR.asI (<- JR.cond (<- JR.call (<- JR.getField this "items") "containsKey_1" #[l_id]) (do pure (<- JR.getField (<- JR.call (<- JR.getField this "items") "get_1" #[l_id]) "count")) (do pure (JV.int 0))))
        let _ := (<- JR.call this "quantity_4" #[l_data, (<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 1)])]), l_id, (<- JR.add l_current ((<- JR.cond (<- JR.call l_instruction "endsWith_1" #[(JV.str "RemoveItem")]) (do pure (JV.int (-1))) (do pure (JR.toI (<- JR.call l_data "n_1" #[(JV.int 3)]))))))])
        return (JV.bool true)
    if JR.truth (<- JR.call (JV.str "Inventories::SetIsItemEquipped") "equals_1" #[l_instruction]) then
        let mut l_item : JV := (<- JR.call (<- JR.getField this "items") "get_1" #[(<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 2)])])])
        if JR.truth (<- JR.eq l_item JV.null) then
            return (JV.bool false)
        JR.setField l_item "equipped" (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[(<- JR.call l_data "p_1" #[(JV.int 3)])])
        return (JV.bool true)
    let _ := (<- JR.call l_data "collect_2" #[(<- JR.call l_data "p_1" #[(JV.int 0)]), (<- JR.getField l_data "selection")])
    let mut l_accepted : JV := (JV.bool false)
    let mut l_operation : JV := (<- JR.call l_instruction "substring_1" #[(<- JR.add (<- JR.call l_instruction "lastIndexOf_1" #[(JV.str "::")]) (JV.int 2))])
    for jeach4 in (<- JR.elements (<- JR.getField l_data "selection")) do
        let mut l_layer : JV := jeach4
        if JR.truth (<- JR.ne (<- JR.getField l_layer "questPanel") (<- JR.getStatic "GDQuestUI_Panel" "EMPTY")) then
            l_accepted := (JR.castLike l_accepted (<- JR.bor l_accepted (<- JR.call (<- JR.getField l_layer "questPanel") "process_3" #[l_data, l_layer, l_operation])))
            pure ()
        pure ()
    return l_accepted


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDQuestUI",
    javaName := "org.allbinary.game.canvas.GDQuestUI",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("items", JV.null), ("enabled", (JV.bool false))],
    statics := #[],
    methods := #[
        ("panel_5", #["String", "String", "String", "int", "int"], false, m_panel_5), 
        ("reset_0", #[], false, m_reset_0), 
        ("quantity_4", #["GDInstruction", "String", "String", "int"], false, m_quantity_4), 
        ("process_2", #["GDInstruction", "String"], false, m_process_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDQuestUI


namespace jclass_GDQuestUI_Task

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_title : JV := (JR.arg jargs 0)
    let mut l_target : JV := (JR.asI (JR.arg jargs 1))
    let mut l_reward : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "title" l_title
    JR.setField this "target" (JR.asI (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_target]))
    JR.setField this "reward" (JR.asI l_reward)
    pure this

initialize JR.registerClass {
    name := "GDQuestUI_Task",
    javaName := "org.allbinary.game.canvas.GDQuestUI$Task",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("title", JV.null), ("target", (JV.int 0)), ("reward", (JV.int 0)), ("progress", (JV.int 0)), ("claimed", (JV.bool false))],
    statics := #[],
    methods := #[
        ("jinit_3", #["String", "int", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDQuestUI_Task


namespace jclass_GDQuestUI_Item

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_consumable : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    JR.setField this "consumable" l_consumable
    pure this

initialize JR.registerClass {
    name := "GDQuestUI_Item",
    javaName := "org.allbinary.game.canvas.GDQuestUI$Item",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("consumable", (JV.bool false)), ("count", (JV.int 0)), ("equipped", (JV.bool false))],
    statics := #[],
    methods := #[
        ("jinit_2", #["String", "boolean"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDQuestUI_Item


namespace jclass_GDQuestUI_Panel

def jfields (this : JV) : JM JV := do
    JR.setField this "tasks" (<- JR.new "LinkedHashMap" #[])
    JR.setField this "interactive" (JV.bool true)
    JR.setField this "closed" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "used" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "claimed" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "sampled" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "banner" (JV.str "")
    JR.setField this "previousScale" (JR.asD (JV.double 1.0))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDQuestUI_Panel" "EMPTY" (<- JR.new "GDQuestUI_Panel" #[(<- JR.new "GDQuestUI" #[]), (JV.str ""), (JV.str ""), (JV.str ""), (JV.int 0), (JV.int 0)])
    pure JV.null


def m_show_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_open : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.eq (<- JR.getField this "opened") l_open) then
        return JV.null
    if JR.truth (<- JR.call (JV.str "PauseDialog") "equals_1" #[(<- JR.getField this "type")]) then
        if JR.truth l_open then
            JR.setField this "previousScale" (JR.asD (<- JR.getField l_state "timeScale"))
            pure ()
        JR.setField l_state "timeScale" (JR.asD (<- JR.cond l_open (do pure (JV.int 0)) (do pure (<- JR.getField this "previousScale"))))
        pure ()
    JR.setField this "opened" l_open
    if JR.truth (JR.not l_open) then
        JR.setField this "closed" (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
        pure ()
    pure JV.null


def m_input_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_state : JV := (<- JR.getField l_data "state")
    let mut l_frame : JV := (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
    if JR.truth (<- JR.eq l_frame (<- JR.getField this "sampled")) then
        return JV.null
    JR.setField this "sampled" (JR.asJ l_frame)
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.getField this "opened") (do pure (<- JR.call l_state "justPressed_1" #[(JV.str "Escape")]))) (do pure (JR.not (<- JR.call (JV.str "PauseDialog") "equals_1" #[(<- JR.getField this "type")])))) then
        let _ := (<- JR.call this "show_2" #[l_state, (JV.bool false)])
        pure ()
    if JR.truth (<- JR.cand (JR.not (<- JR.getField this "opened")) (do pure (JR.not (<- JR.call (JV.str "InventoryBar") "equals_1" #[(<- JR.getField this "type")])))) then
        return JV.null
    if JR.truth (<- JR.call (JV.str "MissionsDialog") "equals_1" #[(<- JR.getField this "type")]) then
        let mut l_row : JV := (JR.asI (JV.int 0))
        for jeach1 in (<- JR.elements (<- JR.call (<- JR.getField this "tasks") "values_0" #[])) do
            let mut l_task : JV := jeach1
            if JR.truth (<- JR.cand (<- JR.cand (JR.not (<- JR.getField l_task "claimed")) (do pure (<- JR.ge (<- JR.getField l_task "progress") (<- JR.getField l_task "target")))) (do pure (<- JR.eq (<- JR.call l_state "titleHit_2" #[l_layer, (<- JR.arrayOf "I" #[(<- JR.getField this "width"), (<- JR.getField this "height"), (JV.int 12), (<- JR.add (JV.int 54) (<- JR.mul l_row (JV.int 44))), (<- JR.sub (<- JR.getField this "width") (JV.int 24)), (JV.int 40)])]) (JV.int 0)))) then
                JR.setField this "claimed" l_frame
                JR.setField l_task "claimed" (JV.bool true)
                let _ := (<- JR.call (<- JR.getField l_data "variables") "set_3" #[(<- JR.getField l_layer "gdObject"), (JV.str "ClaimedAmount"), (<- JR.getField l_task "reward")])
                pure ()
            l_row := (JR.inc l_row)
            pure ()
        pure ()
    else
        if JR.truth (<- JR.call (JV.str "PauseDialog") "equals_1" #[(<- JR.getField this "type")]) then
            if JR.truth (<- JR.eq (<- JR.call l_state "titleHit_2" #[l_layer, (<- JR.arrayOf "I" #[(<- JR.getField this "width"), (<- JR.getField this "height"), (JV.int 0), (JV.int 50), (<- JR.getField this "width"), (<- JR.sub (<- JR.getField this "height") (JV.int 50))])]) (JV.int 0)) then
                let _ := (<- JR.call this "show_2" #[l_state, (JV.bool false)])
                pure ()
            pure ()
        else
            if JR.truth (<- JR.getField this "interactive") then
                let mut l_slot : JV := (JR.asI (JV.int 0))
                for jeach0 in (<- JR.elements (<- JR.call (<- JR.getField (<- JR.getField this "ui") "items") "keySet_0" #[])) do
                    let mut l_key : JV := jeach0
                    let mut l_item : JV := (<- JR.call (<- JR.getField (<- JR.getField this "ui") "items") "get_1" #[l_key])
                    if JR.truth (<- JR.lt (<- JR.getField l_item "count") (JV.int 1)) then
                        continue
                    let mut l_bar : JV := (<- JR.call (JV.str "InventoryBar") "equals_1" #[(<- JR.getField this "type")])
                    let mut l_x : JV := (JR.asI (<- JR.cond l_bar (do pure (<- JR.mul l_slot (JV.int 84))) (do pure (JV.int 12))))
                    let mut l_y : JV := (JR.asI (<- JR.cond l_bar (do pure (JV.int 8)) (do pure (<- JR.add (JV.int 54) (<- JR.mul l_slot (JV.int 44))))))
                    let mut l_w : JV := (JR.asI (<- JR.cond l_bar (do pure (JV.int 80)) (do pure (<- JR.sub (<- JR.getField this "width") (JV.int 24)))))
                    if JR.truth (<- JR.cand (<- JR.getField l_item "consumable") (do pure ((<- JR.cor (<- JR.call l_state "justPressed_1" #[(<- JR.concat (JV.str "Num") ((<- JR.add l_slot (JV.int 1))))]) (do pure (<- JR.eq (<- JR.call l_state "titleHit_2" #[l_layer, (<- JR.arrayOf "I" #[(<- JR.getField this "width"), (<- JR.getField this "height"), l_x, l_y, l_w, (<- JR.cond l_bar (do pure (JV.int 88)) (do pure (JV.int 40)))])]) (JV.int 0))))))) then
                        let _ := (<- JR.call (<- JR.getField this "ui") "quantity_4" #[l_data, (<- JR.getField this "inventory"), l_key, (<- JR.sub (<- JR.getField l_item "count") (JV.int 1))])
                        JR.setField this "used" (JR.asJ l_frame)
                        break
                    l_slot := (JR.inc l_slot)
                    pure ()
                pure ()
    pure JV.null


def m_process_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_op : JV := (JR.arg jargs 2)
    let mut l_state : JV := (<- JR.getField l_data "state")
    let _ := (<- JR.call this "input_2" #[l_data, l_layer])
    if true then
        let jsw0 : JV := l_op
        let mut jfall0 := false
        let mut l_mission : JV := JV.null
        let mut l_task : JV := JV.null
        let mut l_targets : JV := JV.null
        repeat
            if jfall0 || JR.caseOf jsw0 #[(JV.str "IsOpen")] then
                jfall0 := true
                return (<- JR.getField this "opened")
            if jfall0 || JR.caseOf jsw0 #[(JV.str "WasClosed")] then
                jfall0 := true
                return (<- JR.eq (<- JR.getField this "closed") (<- JR.call l_state "frameIndex_0" #[]))
            if jfall0 || JR.caseOf jsw0 #[(JV.str "WasItemUsed")] then
                jfall0 := true
                return (<- JR.eq (<- JR.getField this "used") (<- JR.call l_state "frameIndex_0" #[]))
            if jfall0 || JR.caseOf jsw0 #[(JV.str "WasRewardClaimed")] then
                jfall0 := true
                return (<- JR.eq (<- JR.getField this "claimed") (<- JR.call l_state "frameIndex_0" #[]))
            if jfall0 || JR.caseOf jsw0 #[(JV.str "Toggle")] then
                jfall0 := true
                let _ := (<- JR.call this "show_2" #[l_state, (JR.not (<- JR.getField this "opened"))])
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "Open")] then
                jfall0 := true
                let _ := (<- JR.call this "show_2" #[l_state, (JV.bool true)])
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "Close")] then
                jfall0 := true
                let _ := (<- JR.call this "show_2" #[l_state, (JV.bool false)])
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "SetInteractive")] then
                jfall0 := true
                JR.setField this "interactive" (<- JR.call (JV.str "yes") "equalsIgnoreCase_1" #[(<- JR.call l_data "p_1" #[(JV.int 1)])])
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "StartMission")] then
                jfall0 := true
                JR.setField this "banner" (<- JR.concat (<- JR.concat (<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 1)])]) (JV.str "  -  ")) (<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 2)])]))
                JR.setField this "until" (JR.asJ (<- JR.add (<- JR.callStatic "System" "currentTimeMillis_0" #[]) (JV.long 4000)))
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "CompleteMission")] then
                jfall0 := true
                JR.setField this "banner" (JV.str "Mission complete!")
                JR.setField this "until" (JR.asJ (<- JR.add (<- JR.callStatic "System" "currentTimeMillis_0" #[]) (JV.long 4000)))
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "AddMission")] then
                jfall0 := true
                pure ()
            if jfall0 || JR.caseOf jsw0 #[(JV.str "AddObjective")] then
                jfall0 := true
                l_mission := (<- JR.call l_op "equals_1" #[(JV.str "AddMission")])
                let _ := (<- JR.call (<- JR.getField this "tasks") "put_2" #[(<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 1)])]), (<- JR.new "GDQuestUI_Task" #[(<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 2)])]), (JR.toI (<- JR.call l_data "n_1" #[(<- JR.cond l_mission (do pure (JV.int 4)) (do pure (JV.int 3)))])), (<- JR.cond l_mission (do pure (JR.toI (<- JR.call l_data "n_1" #[(JV.int 5)]))) (do pure (JV.int 0)))])])
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "AddObjectiveProgress")] then
                jfall0 := true
                pure ()
            if jfall0 || JR.caseOf jsw0 #[(JV.str "CompleteObjective")] then
                jfall0 := true
                pure ()
            if jfall0 || JR.caseOf jsw0 #[(JV.str "SetMissionProgress")] then
                jfall0 := true
                pure ()
            if jfall0 || JR.caseOf jsw0 #[(JV.str "AddMissionProgress")] then
                jfall0 := true
                l_task := (<- JR.call (<- JR.getField this "tasks") "get_1" #[(<- JR.call l_data "text_1" #[(<- JR.call l_data "p_1" #[(JV.int 1)])])])
                if JR.truth (<- JR.eq l_task JV.null) then
                    return (JV.bool false)
                if JR.truth (<- JR.call l_op "equals_1" #[(JV.str "CompleteObjective")]) then
                    JR.setField l_task "progress" (<- JR.getField l_task "target")
                    pure ()
                else
                    if JR.truth (<- JR.call l_op "equals_1" #[(JV.str "SetMissionProgress")]) then
                        JR.setField l_task "progress" (JR.toI (<- JR.call l_data "n_1" #[(JV.int 2)]))
                        pure ()
                    else
                        JR.setField l_task "progress" (JR.castLike (<- JR.getField l_task "progress") (<- JR.add (<- JR.getField l_task "progress") (JR.toI (<- JR.call l_data "n_1" #[(JV.int 2)]))))
                        pure ()
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "PointToObject")] then
                jfall0 := true
                l_targets := (<- JR.new "ArrayList" #[])
                let _ := (<- JR.call l_data "collect_2" #[(<- JR.call l_data "p_1" #[(JV.int 2)]), l_targets])
                JR.setField this "pointing" (JR.not (<- JR.call l_targets "isEmpty_0" #[]))
                if JR.truth (<- JR.getField this "pointing") then
                    JR.setField this "markerX" (JR.asI (<- JR.call (<- JR.getField (<- JR.call l_targets "get_1" #[(JV.int 0)]) "gdObject") "CenterX_0" #[]))
                    JR.setField this "markerY" (JR.asI (<- JR.sub (<- JR.call (<- JR.getField (<- JR.call l_targets "get_1" #[(JV.int 0)]) "gdObject") "Y_0" #[]) (JV.int 16)))
                    pure ()
                break
            if jfall0 || JR.caseOf jsw0 #[(JV.str "ClearTarget")] then
                jfall0 := true
                JR.setField this "pointing" (JV.bool false)
                break
            if jfall0 || !(JR.caseOf jsw0 #[(JV.str "IsOpen"), (JV.str "WasClosed"), (JV.str "WasItemUsed"), (JV.str "WasRewardClaimed"), (JV.str "Toggle"), (JV.str "Open"), (JV.str "Close"), (JV.str "SetInteractive"), (JV.str "StartMission"), (JV.str "CompleteMission"), (JV.str "AddMission"), (JV.str "AddObjective"), (JV.str "AddObjectiveProgress"), (JV.str "CompleteObjective"), (JV.str "SetMissionProgress"), (JV.str "AddMissionProgress"), (JV.str "PointToObject"), (JV.str "ClearTarget")]) then
                jfall0 := true
                return (JV.bool false)
            break
        pure ()
    return (JV.bool true)


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "type") "endsWith_1" #[(JV.str "Dialog")]) (do pure (JR.not (<- JR.getField this "opened")))) then
        return JV.null
    let mut l_oldFont : JV := (<- JR.call l_graphics "getFont_0" #[])
    let mut l_oldColor : JV := (JR.asI (<- JR.call l_graphics "getColor_0" #[]))
    try
        let _ := (<- JR.call l_graphics "setFont_1" #[(<- JR.callStatic "J_javax_microedition_lcdui_Font" "getFont_3" #[(<- JR.getStatic "J_javax_microedition_lcdui_Font" "FACE_SYSTEM"), (<- JR.getStatic "J_javax_microedition_lcdui_Font" "STYLE_BOLD"), (JV.int 16)])])
        if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "ObjectiveMarker")]) then
            if JR.truth (<- JR.getField this "pointing") then
                let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (JV.str "V"), (<- JR.getField this "markerX"), (<- JR.getField this "markerY")])
                pure ()
            return JV.null
        if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "MissionBanner")]) then
            if JR.truth (<- JR.lt (<- JR.callStatic "System" "currentTimeMillis_0" #[]) (<- JR.getField this "until")) then
                let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_x, l_y, (<- JR.getField this "width"), (JV.int 46), (JV.int (JR.wrapI 0x263e5b))])
                let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField this "banner"), (<- JR.add l_x (<- JR.div (<- JR.getField this "width") (JV.int 2))), (<- JR.add l_y (JV.int 23))])
                pure ()
            return JV.null
        let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_x, l_y, (<- JR.getField this "width"), (<- JR.getField this "height"), (JV.int (JR.wrapI 0x162840))])
        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField this "title"), (<- JR.add l_x (<- JR.div (<- JR.getField this "width") (JV.int 2))), (<- JR.add l_y (JV.int 18))])
        if JR.truth (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "PauseDialog")]) then
            let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (JV.str "Resume"), (<- JR.add l_x (<- JR.div (<- JR.getField this "width") (JV.int 2))), (<- JR.add l_y (<- JR.div (<- JR.getField this "height") (JV.int 2)))])
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getField this "type") "startsWith_1" #[(JV.str "Inventory")]) then
                let mut l_slot : JV := (JR.asI (JV.int 0))
                for jeach3 in (<- JR.elements (<- JR.call (<- JR.getField (<- JR.getField this "ui") "items") "values_0" #[])) do
                    let mut l_item : JV := jeach3
                    if JR.truth (<- JR.lt (<- JR.getField l_item "count") (JV.int 1)) then
                        continue
                    let mut l_bar : JV := (<- JR.call (<- JR.getField this "type") "equals_1" #[(JV.str "InventoryBar")])
                    let mut l_left : JV := (JR.asI (<- JR.cond l_bar (do pure (<- JR.add (<- JR.add l_x (<- JR.mul l_slot (JV.int 84))) (JV.int 2))) (do pure (<- JR.add l_x (JV.int 12)))))
                    let mut l_top : JV := (JR.asI (<- JR.cond l_bar (do pure (<- JR.add l_y (JV.int 10))) (do pure (<- JR.add (<- JR.add l_y (JV.int 54)) (<- JR.mul l_slot (JV.int 44))))))
                    let mut l_w : JV := (JR.asI (<- JR.cond l_bar (do pure (JV.int 80)) (do pure (<- JR.sub (<- JR.getField this "width") (JV.int 24)))))
                    let _ := (<- JR.callStatic "GDSettingsDialog" "box_6" #[l_graphics, l_left, l_top, l_w, (<- JR.cond l_bar (do pure (JV.int 86)) (do pure (JV.int 40))), (<- JR.cond (<- JR.getField l_item "equipped") (do pure (JV.int (JR.wrapI 0x236e72))) (do pure (JV.int (JR.wrapI 0x34516c))))])
                    let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.getField l_item "name"), (<- JR.add l_left (<- JR.div l_w (JV.int 2))), (<- JR.add l_top ((<- JR.cond l_bar (do pure (JV.int 26)) (do pure (JV.int 20)))))])
                    if JR.truth l_bar then
                        let _ := (<- JR.callStatic "GDSettingsDialog" "center_4" #[l_graphics, (<- JR.concat (JV.str "x") (<- JR.getField l_item "count")), (<- JR.add l_left (<- JR.div l_w (JV.int 2))), (<- JR.add l_top (JV.int 60))])
                        pure ()
                    l_slot := (JR.inc l_slot)
                    pure ()
                pure ()
            else
                let mut l_row : JV := (JR.asI (JV.int 0))
                for jeach2 in (<- JR.elements (<- JR.call (<- JR.getField this "tasks") "values_0" #[])) do
                    let mut l_task : JV := jeach2
                    let mut l_progress : JV := (<- JR.concat (<- JR.concat (<- JR.callStatic "Math" "min_2" #[(<- JR.getField l_task "progress"), (<- JR.getField l_task "target")]) (JV.str " / ")) (<- JR.getField l_task "target"))
                    let mut l_done : JV := (<- JR.ge (<- JR.getField l_task "progress") (<- JR.getField l_task "target"))
                    let mut l_claim : JV := (<- JR.cand (<- JR.cand (JR.not (<- JR.getField l_task "claimed")) (do pure l_done)) (do pure (<- JR.gt (<- JR.getField l_task "reward") (JV.int 0))))
                    let _ := (<- JR.callStatic "GDSettingsDialog" "text_5" #[l_graphics, (<- JR.concat (<- JR.concat (<- JR.getField l_task "title") (JV.str "   ")) ((<- JR.cond l_claim (do pure (<- JR.concat (JV.str "Claim ") (<- JR.getField l_task "reward"))) (do pure l_progress)))), (<- JR.add l_x (JV.int 15)), (<- JR.add l_y ((<- JR.cond (<- JR.getField this "opened") (do pure (<- JR.add (JV.int 74) (<- JR.mul (JV.int 44) l_row))) (do pure (<- JR.add (JV.int 45) (<- JR.mul (JV.int 25) l_row)))))), (<- JR.cond l_done (do pure (JV.int (JR.wrapI 0x8ce6aa))) (do pure (JV.int (JR.wrapI 0xe4edf4))))])
                    l_row := (JR.inc l_row)
                    pure ()
                pure ()
        pure ()
    finally
        let _ := (<- JR.call l_graphics "setFont_1" #[l_oldFont])
        let _ := (<- JR.call l_graphics "setColor_1" #[l_oldColor])
        pure ()
    pure JV.null


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ui : JV := (JR.arg jargs 0)
    let mut l_type : JV := (JR.arg jargs 1)
    let mut l_title : JV := (JR.arg jargs 2)
    let mut l_inventory : JV := (JR.arg jargs 3)
    let mut l_width : JV := (JR.asI (JR.arg jargs 4))
    let mut l_height : JV := (JR.asI (JR.arg jargs 5))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "ui" l_ui
    JR.setField this "type" l_type
    JR.setField this "title" l_title
    JR.setField this "inventory" l_inventory
    JR.setField this "width" (JR.asI l_width)
    JR.setField this "height" (JR.asI l_height)
    pure this

initialize JR.registerClass {
    name := "GDQuestUI_Panel",
    javaName := "org.allbinary.game.canvas.GDQuestUI$Panel",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("ui", JV.null), ("type", JV.null), ("title", JV.null), ("inventory", JV.null), ("width", (JV.int 0)), ("height", (JV.int 0)), ("tasks", JV.null), ("opened", (JV.bool false)), ("interactive", (JV.bool false)), ("closed", (JV.long 0)), ("used", (JV.long 0)), ("claimed", (JV.long 0)), ("sampled", (JV.long 0)), ("banner", JV.null), ("until", (JV.long 0)), ("previousScale", (JV.double 0.0)), ("markerX", (JV.int 0)), ("markerY", (JV.int 0)), ("pointing", (JV.bool false))],
    statics := #[("EMPTY", JV.null)],
    methods := #[
        ("show_2", #["GDInstructionState", "boolean"], false, m_show_2), 
        ("input_2", #["GDInstruction", "GDGameLayer"], false, m_input_2), 
        ("process_3", #["GDInstruction", "GDGameLayer", "String"], false, m_process_3), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("jinit_6", #["GDQuestUI", "String", "String", "String", "int", "int"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDQuestUI_Panel


