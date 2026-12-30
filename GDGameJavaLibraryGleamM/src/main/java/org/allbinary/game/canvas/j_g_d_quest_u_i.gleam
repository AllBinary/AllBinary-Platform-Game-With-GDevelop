// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class()]
}

// class GDQuestUI

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "items", jr.new("LinkedHashMap", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m6__panel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_title, l_inventory, l_w, l_h] = jargs
    let l_w = jr.as_i(l_w)
    let l_h = jr.as_i(l_h)
        jr.set_field(this, "enabled", jr.JBool(True))
    jr.new("GDQuestUI$Panel", [this, l_type, l_title, l_inventory, l_w, l_h])
}

fn c1_m7__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "items"), "clear_0", [])
        jr.set_field(this, "enabled", jr.JBool(False))
    jr.JNull
}

fn c1_m8__quantity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data, l_inventory, l_id, l_count] = jargs
    let l_count = jr.as_i(l_count)
        case jr.truth(jr.not(jr.call(jr.get_field(this, "items"), "containsKey_1", [l_id]))) {
            True -> {
            jr.call(jr.get_field(this, "items"), "put_2", [l_id, jr.new("GDQuestUI$Item", [l_id, jr.JBool(False)])])
            Nil
        }
            False -> Nil
        }
        let l_total = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), l_count]))
        jr.set_field(jr.call(jr.get_field(this, "items"), "get_1", [l_id]), "count", l_total)
        jr.call(jr.get_field(l_data, "variables"), "set_3", [jr.get_field(l_data, "scene"), jr.concat(jr.concat(jr.concat(jr.concat(jr.JStr("Inventories."), l_inventory), jr.JStr(".")), l_id), jr.JStr(".Count")), l_total])
    jr.JNull
}

fn c1_m9__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data, l_instruction] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(jr.JStr("InventoryUI::DefineItem"), "equals_1", [l_instruction])) {
            True -> {
            jr.call(jr.get_field(this, "items"), "put_2", [jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(1)])]), jr.new("GDQuestUI$Item", [jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(2)])]), jr.call(jr.JStr("Consumable"), "equals_1", [jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(5)])])])])])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("Inventories::SetItemCount"), "equals_1", [l_instruction])) {
            True -> {
            jr.call(this, "quantity_4", [l_data, jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(3)])]), jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(4)])]), jr.to_i(jr.call(l_data, "n_1", [jr.JInt(2)]))])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.JStr("InventoryUI::AddItems"), "equals_1", [l_instruction])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("Inventories::RemoveItem"), "equals_1", [l_instruction]) }) {
            True -> {
            let l_id = jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(2)])])
            let l_current = jr.as_i(case jr.truth(jr.call(jr.get_field(this, "items"), "containsKey_1", [l_id])) { True -> jr.get_field(jr.call(jr.get_field(this, "items"), "get_1", [l_id]), "count") False -> jr.JInt(0) })
            jr.call(this, "quantity_4", [l_data, jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(1)])]), l_id, jr.add(l_current, case jr.truth(jr.call(l_instruction, "endsWith_1", [jr.JStr("RemoveItem")])) { True -> jr.JInt(-1) False -> jr.to_i(jr.call(l_data, "n_1", [jr.JInt(3)])) })])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("Inventories::SetIsItemEquipped"), "equals_1", [l_instruction])) {
            True -> {
            let l_item = jr.call(jr.get_field(this, "items"), "get_1", [jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(2)])])])
            case jr.truth(jr.eq(l_item, jr.JNull)) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            jr.set_field(l_item, "equipped", jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [jr.call(l_data, "p_1", [jr.JInt(3)])]))
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.call(l_data, "collect_2", [jr.call(l_data, "p_1", [jr.JInt(0)]), jr.get_field(l_data, "selection")])
            let l_accepted = jr.cell(jr.JBool(False))
            let l_operation = jr.call(l_instruction, "substring_1", [jr.add(jr.call(l_instruction, "lastIndexOf_1", [jr.JStr("::")]), jr.JInt(2))])
            jr.for_each_simple(jr.get_field(l_data, "selection"), fn(l_layer) { {
            case jr.truth(jr.ne(jr.get_field(l_layer, "questPanel"), jr.get_static("GDQuestUI$Panel", "EMPTY"))) {
                True -> {
                jr.compound(fn() { jr.get(l_accepted) }, fn(jv) { jr.bor(jv, jr.call(jr.get_field(l_layer, "questPanel"), "process_3", [l_data, l_layer, l_operation])) }, fn(jv) { jr.set(l_accepted, jv) })
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.get(l_accepted))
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
        "GDQuestUI",
        "org.allbinary.game.canvas.GDQuestUI",
        "Object",
        [],
        False,
        [#("items", jr.JNull), #("enabled", jr.JBool(False))],
        [],
        [
            jr.Method("panel_5", ["String", "String", "String", "int", "int"], False, c1_m6__panel), 
            jr.Method("reset_0", [], False, c1_m7__reset), 
            jr.Method("quantity_4", ["GDInstruction", "String", "String", "int"], False, c1_m8__quantity), 
            jr.Method("process_2", ["GDInstruction", "String"], False, c1_m9__process), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDQuestUI$Task

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_title, l_target, l_reward] = jargs
    let l_target = jr.as_i(l_target)
    let l_reward = jr.as_i(l_reward)
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "title", l_title)
            jr.set_field(this, "target", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), l_target])))
            jr.set_field(this, "reward", jr.as_i(l_reward))
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDQuestUI$Task",
        "org.allbinary.game.canvas.GDQuestUI$Task",
        "Object",
        [],
        False,
        [#("title", jr.JNull), #("target", jr.JInt(0)), #("reward", jr.JInt(0)), #("progress", jr.JInt(0)), #("claimed", jr.JBool(False))],
        [],
        [
            jr.Method("jinit_3", ["String", "int", "int"], False, c2_jinit6)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDQuestUI$Item

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_consumable] = jargs
    jr.super_init("Object", this, [])
    c3_jfields(this)
            jr.set_field(this, "name", l_name)
            jr.set_field(this, "consumable", l_consumable)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDQuestUI$Item",
        "org.allbinary.game.canvas.GDQuestUI$Item",
        "Object",
        [],
        False,
        [#("name", jr.JNull), #("consumable", jr.JBool(False)), #("count", jr.JInt(0)), #("equipped", jr.JBool(False))],
        [],
        [
            jr.Method("jinit_2", ["String", "boolean"], False, c3_jinit5)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GDQuestUI$Panel

fn c4_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "tasks", jr.new("LinkedHashMap", []))
    jr.set_field(this, "interactive", jr.JBool(True))
    jr.set_field(this, "closed", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "used", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "claimed", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "sampled", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "banner", jr.JStr(""))
    jr.set_field(this, "previousScale", jr.as_d(jr.JDouble(1.0)))
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDQuestUI$Panel", "EMPTY", jr.new("GDQuestUI$Panel", [jr.new("GDQuestUI", []), jr.JStr(""), jr.JStr(""), jr.JStr(""), jr.JInt(0), jr.JInt(0)]))
    jr.JNull
}

fn c4_m22__show(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_open] = jargs
    jr.method(fn() {
                case jr.truth(jr.eq(jr.get_field(this, "opened"), l_open)) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(jr.JStr("PauseDialog"), "equals_1", [jr.get_field(this, "type")])) {
                True -> {
                case jr.truth(l_open) {
                    True -> {
                    jr.set_field(this, "previousScale", jr.as_d(jr.get_field(l_state, "timeScale")))
                    Nil
                }
                    False -> Nil
                }
                jr.set_field(l_state, "timeScale", jr.as_d(case jr.truth(l_open) { True -> jr.JInt(0) False -> jr.get_field(this, "previousScale") }))
                Nil
            }
                False -> Nil
            }
                jr.set_field(this, "opened", l_open)
                case jr.truth(jr.not(l_open)) {
                True -> {
                jr.set_field(this, "closed", jr.as_j(jr.call(l_state, "frameIndex_0", [])))
                Nil
            }
                False -> Nil
            }
        jr.JNull
    })
}

fn c4_m23__input(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data, l_layer] = jargs
    jr.method(fn() {
                let l_state = jr.get_field(l_data, "state")
                let l_frame = jr.as_j(jr.call(l_state, "frameIndex_0", []))
                case jr.truth(jr.eq(l_frame, jr.get_field(this, "sampled"))) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                jr.set_field(this, "sampled", jr.as_j(l_frame))
                case jr.truth(case jr.truth(case jr.truth(jr.get_field(this, "opened")) { True -> jr.call(l_state, "justPressed_1", [jr.JStr("Escape")]) False -> jr.JBool(False) }) { True -> jr.not(jr.call(jr.JStr("PauseDialog"), "equals_1", [jr.get_field(this, "type")])) False -> jr.JBool(False) }) {
                True -> {
                jr.call(this, "show_2", [l_state, jr.JBool(False)])
                Nil
            }
                False -> Nil
            }
                case jr.truth(case jr.truth(jr.not(jr.get_field(this, "opened"))) { True -> jr.not(jr.call(jr.JStr("InventoryBar"), "equals_1", [jr.get_field(this, "type")])) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(jr.JStr("MissionsDialog"), "equals_1", [jr.get_field(this, "type")])) {
                True -> {
                let l_row = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_each_simple(jr.call(jr.get_field(this, "tasks"), "values_0", []), fn(l_task) { {
                    case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(l_task, "claimed"))) { True -> jr.ge(jr.get_field(l_task, "progress"), jr.get_field(l_task, "target")) False -> jr.JBool(False) }) { True -> jr.eq(jr.call(l_state, "titleHit_2", [l_layer, jr.array_of("I", [jr.get_field(this, "width"), jr.get_field(this, "height"), jr.JInt(12), jr.add(jr.JInt(54), jr.mul(jr.get(l_row), jr.JInt(44))), jr.sub(jr.get_field(this, "width"), jr.JInt(24)), jr.JInt(40)])]), jr.JInt(0)) False -> jr.JBool(False) }) {
                        True -> {
                        jr.set_field(this, "claimed", l_frame)
                        jr.set_field(l_task, "claimed", jr.JBool(True))
                        jr.call(jr.get_field(l_data, "variables"), "set_3", [jr.get_field(l_layer, "gdObject"), jr.JStr("ClaimedAmount"), jr.get_field(l_task, "reward")])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True)
                    Nil
                } })
                Nil
            }
                False -> case jr.truth(jr.call(jr.JStr("PauseDialog"), "equals_1", [jr.get_field(this, "type")])) {
                True -> {
                case jr.truth(jr.eq(jr.call(l_state, "titleHit_2", [l_layer, jr.array_of("I", [jr.get_field(this, "width"), jr.get_field(this, "height"), jr.JInt(0), jr.JInt(50), jr.get_field(this, "width"), jr.sub(jr.get_field(this, "height"), jr.JInt(50))])]), jr.JInt(0))) {
                    True -> {
                    jr.call(this, "show_2", [l_state, jr.JBool(False)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> case jr.truth(jr.get_field(this, "interactive")) {
                True -> {
                let l_slot = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_each("", jr.call(jr.get_field(jr.get_field(this, "ui"), "items"), "keySet_0", []), fn(l_key) { {
                    let l_item = jr.call(jr.get_field(jr.get_field(this, "ui"), "items"), "get_1", [l_key])
                    case jr.truth(jr.lt(jr.get_field(l_item, "count"), jr.JInt(1))) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    let l_bar = jr.call(jr.JStr("InventoryBar"), "equals_1", [jr.get_field(this, "type")])
                    let l_x = jr.as_i(case jr.truth(l_bar) { True -> jr.mul(jr.get(l_slot), jr.JInt(84)) False -> jr.JInt(12) })
                    let l_y = jr.as_i(case jr.truth(l_bar) { True -> jr.JInt(8) False -> jr.add(jr.JInt(54), jr.mul(jr.get(l_slot), jr.JInt(44))) })
                    let l_w = jr.as_i(case jr.truth(l_bar) { True -> jr.JInt(80) False -> jr.sub(jr.get_field(this, "width"), jr.JInt(24)) })
                    case jr.truth(case jr.truth(jr.get_field(l_item, "consumable")) { True -> case jr.truth(jr.call(l_state, "justPressed_1", [jr.concat(jr.JStr("Num"), jr.add(jr.get(l_slot), jr.JInt(1)))])) { True -> jr.JBool(True) False -> jr.eq(jr.call(l_state, "titleHit_2", [l_layer, jr.array_of("I", [jr.get_field(this, "width"), jr.get_field(this, "height"), l_x, l_y, l_w, case jr.truth(l_bar) { True -> jr.JInt(88) False -> jr.JInt(40) }])]), jr.JInt(0)) } False -> jr.JBool(False) }) {
                        True -> {
                        jr.call(jr.get_field(this, "ui"), "quantity_4", [l_data, jr.get_field(this, "inventory"), l_key, jr.sub(jr.get_field(l_item, "count"), jr.JInt(1))])
                        jr.set_field(this, "used", jr.as_j(l_frame))
                        jr.brk("")
                        Nil
                    }
                        False -> Nil
                    }
                    jr.incr(fn() { jr.get(l_slot) }, fn(jv) { jr.set(l_slot, jv) }, 1, True)
                    Nil
                } })
                Nil
            }
                False -> Nil
            }
            }
            }
        jr.JNull
    })
}

fn c4_m24__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data, l_layer, l_op] = jargs
    jr.method(fn() {
                let l_state = jr.get_field(l_data, "state")
                jr.call(this, "input_2", [l_data, l_layer])
                {
                    let l_mission = jr.cell(jr.JBool(False))
                    let l_task = jr.cell(jr.JNull)
                    let l_targets = jr.cell(jr.JNull)
            jr.switch(l_op, [
            #(False, [jr.JStr("IsOpen")], fn() {
                    jr.ret(jr.get_field(this, "opened"))
                Nil
            }),
            #(False, [jr.JStr("WasClosed")], fn() {
                    jr.ret(jr.eq(jr.get_field(this, "closed"), jr.call(l_state, "frameIndex_0", [])))
                Nil
            }),
            #(False, [jr.JStr("WasItemUsed")], fn() {
                    jr.ret(jr.eq(jr.get_field(this, "used"), jr.call(l_state, "frameIndex_0", [])))
                Nil
            }),
            #(False, [jr.JStr("WasRewardClaimed")], fn() {
                    jr.ret(jr.eq(jr.get_field(this, "claimed"), jr.call(l_state, "frameIndex_0", [])))
                Nil
            }),
            #(False, [jr.JStr("Toggle")], fn() {
                    jr.call(this, "show_2", [l_state, jr.not(jr.get_field(this, "opened"))])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("Open")], fn() {
                    jr.call(this, "show_2", [l_state, jr.JBool(True)])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("Close")], fn() {
                    jr.call(this, "show_2", [l_state, jr.JBool(False)])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SetInteractive")], fn() {
                    jr.set_field(this, "interactive", jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [jr.call(l_data, "p_1", [jr.JInt(1)])]))
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("StartMission")], fn() {
                    jr.set_field(this, "banner", jr.concat(jr.concat(jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(1)])]), jr.JStr("  -  ")), jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(2)])])))
                    jr.set_field(this, "until", jr.as_j(jr.add(jr.call_static("System", "currentTimeMillis_0", []), jr.JLong(4000))))
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("CompleteMission")], fn() {
                    jr.set_field(this, "banner", jr.JStr("Mission complete!"))
                    jr.set_field(this, "until", jr.as_j(jr.add(jr.call_static("System", "currentTimeMillis_0", []), jr.JLong(4000))))
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("AddMission")], fn() {
                Nil
            }),
            #(False, [jr.JStr("AddObjective")], fn() {
                    jr.set(l_mission, jr.call(l_op, "equals_1", [jr.JStr("AddMission")]))
                    jr.call(jr.get_field(this, "tasks"), "put_2", [jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(1)])]), jr.new("GDQuestUI$Task", [jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(2)])]), jr.to_i(jr.call(l_data, "n_1", [case jr.truth(jr.get(l_mission)) { True -> jr.JInt(4) False -> jr.JInt(3) }])), case jr.truth(jr.get(l_mission)) { True -> jr.to_i(jr.call(l_data, "n_1", [jr.JInt(5)])) False -> jr.JInt(0) }])])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("AddObjectiveProgress")], fn() {
                Nil
            }),
            #(False, [jr.JStr("CompleteObjective")], fn() {
                Nil
            }),
            #(False, [jr.JStr("SetMissionProgress")], fn() {
                Nil
            }),
            #(False, [jr.JStr("AddMissionProgress")], fn() {
                    jr.set(l_task, jr.call(jr.get_field(this, "tasks"), "get_1", [jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(1)])])]))
                    case jr.truth(jr.eq(jr.get(l_task), jr.JNull)) {
                        True -> {
                        jr.ret(jr.JBool(False))
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(l_op, "equals_1", [jr.JStr("CompleteObjective")])) {
                        True -> {
                        jr.set_field(jr.get(l_task), "progress", jr.get_field(jr.get(l_task), "target"))
                        Nil
                    }
                        False -> case jr.truth(jr.call(l_op, "equals_1", [jr.JStr("SetMissionProgress")])) {
                        True -> {
                        jr.set_field(jr.get(l_task), "progress", jr.to_i(jr.call(l_data, "n_1", [jr.JInt(2)])))
                        Nil
                    }
                        False -> {
                        jr.compound(fn() { jr.get_field(jr.get(l_task), "progress") }, fn(jv) { jr.add(jv, jr.to_i(jr.call(l_data, "n_1", [jr.JInt(2)]))) }, fn(jv) { jr.set_field(jr.get(l_task), "progress", jv) })
                        Nil
                    }
                    }
                    }
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("PointToObject")], fn() {
                    jr.set(l_targets, jr.new("ArrayList", []))
                    jr.call(l_data, "collect_2", [jr.call(l_data, "p_1", [jr.JInt(2)]), jr.get(l_targets)])
                    jr.set_field(this, "pointing", jr.not(jr.call(jr.get(l_targets), "isEmpty_0", [])))
                    case jr.truth(jr.get_field(this, "pointing")) {
                        True -> {
                        jr.set_field(this, "markerX", jr.as_i(jr.call(jr.get_field(jr.call(jr.get(l_targets), "get_1", [jr.JInt(0)]), "gdObject"), "CenterX_0", [])))
                        jr.set_field(this, "markerY", jr.as_i(jr.sub(jr.call(jr.get_field(jr.call(jr.get(l_targets), "get_1", [jr.JInt(0)]), "gdObject"), "Y_0", []), jr.JInt(16))))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("ClearTarget")], fn() {
                    jr.set_field(this, "pointing", jr.JBool(False))
                    jr.brk("")
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.JBool(False))
                Nil
            })])
            Nil
            }
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c4_m25__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
                case jr.truth(case jr.truth(jr.call(jr.get_field(this, "type"), "endsWith_1", [jr.JStr("Dialog")])) { True -> jr.not(jr.get_field(this, "opened")) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                let l_old_font = jr.call(l_graphics, "getFont_0", [])
                let l_old_color = jr.as_i(jr.call(l_graphics, "getColor_0", []))
                jr.try_catch(fn() {
                jr.call(l_graphics, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.JInt(16)])])
                case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("ObjectiveMarker")])) {
                    True -> {
                    case jr.truth(jr.get_field(this, "pointing")) {
                        True -> {
                        jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.JStr("V"), jr.get_field(this, "markerX"), jr.get_field(this, "markerY")])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("MissionBanner")])) {
                    True -> {
                    case jr.truth(jr.lt(jr.call_static("System", "currentTimeMillis_0", []), jr.get_field(this, "until"))) {
                        True -> {
                        jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_x, l_y, jr.get_field(this, "width"), jr.JInt(46), jr.JInt(jr.wrap_i(0x263e5b))])
                        jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(this, "banner"), jr.add(l_x, jr.div(jr.get_field(this, "width"), jr.JInt(2))), jr.add(l_y, jr.JInt(23))])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_x, l_y, jr.get_field(this, "width"), jr.get_field(this, "height"), jr.JInt(jr.wrap_i(0x162840))])
                jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(this, "title"), jr.add(l_x, jr.div(jr.get_field(this, "width"), jr.JInt(2))), jr.add(l_y, jr.JInt(18))])
                case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("PauseDialog")])) {
                    True -> {
                    jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.JStr("Resume"), jr.add(l_x, jr.div(jr.get_field(this, "width"), jr.JInt(2))), jr.add(l_y, jr.div(jr.get_field(this, "height"), jr.JInt(2)))])
                    Nil
                }
                    False -> case jr.truth(jr.call(jr.get_field(this, "type"), "startsWith_1", [jr.JStr("Inventory")])) {
                    True -> {
                    let l_slot = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_each("", jr.call(jr.get_field(jr.get_field(this, "ui"), "items"), "values_0", []), fn(l_item) { {
                        case jr.truth(jr.lt(jr.get_field(l_item, "count"), jr.JInt(1))) {
                            True -> {
                            jr.cont("")
                            Nil
                        }
                            False -> Nil
                        }
                        let l_bar = jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("InventoryBar")])
                        let l_left = jr.as_i(case jr.truth(l_bar) { True -> jr.add(jr.add(l_x, jr.mul(jr.get(l_slot), jr.JInt(84))), jr.JInt(2)) False -> jr.add(l_x, jr.JInt(12)) })
                        let l_top = jr.as_i(case jr.truth(l_bar) { True -> jr.add(l_y, jr.JInt(10)) False -> jr.add(jr.add(l_y, jr.JInt(54)), jr.mul(jr.get(l_slot), jr.JInt(44))) })
                        let l_w = jr.as_i(case jr.truth(l_bar) { True -> jr.JInt(80) False -> jr.sub(jr.get_field(this, "width"), jr.JInt(24)) })
                        jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_left, l_top, l_w, case jr.truth(l_bar) { True -> jr.JInt(86) False -> jr.JInt(40) }, case jr.truth(jr.get_field(l_item, "equipped")) { True -> jr.JInt(jr.wrap_i(0x236e72)) False -> jr.JInt(jr.wrap_i(0x34516c)) }])
                        jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(l_item, "name"), jr.add(l_left, jr.div(l_w, jr.JInt(2))), jr.add(l_top, case jr.truth(l_bar) { True -> jr.JInt(26) False -> jr.JInt(20) })])
                        case jr.truth(l_bar) {
                            True -> {
                            jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.concat(jr.JStr("x"), jr.get_field(l_item, "count")), jr.add(l_left, jr.div(l_w, jr.JInt(2))), jr.add(l_top, jr.JInt(60))])
                            Nil
                        }
                            False -> Nil
                        }
                        jr.incr(fn() { jr.get(l_slot) }, fn(jv) { jr.set(l_slot, jv) }, 1, True)
                        Nil
                    } })
                    Nil
                }
                    False -> {
                    let l_row = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_each_simple(jr.call(jr.get_field(this, "tasks"), "values_0", []), fn(l_task) { {
                        let l_progress = jr.concat(jr.concat(jr.call_static("Math", "min_2", [jr.get_field(l_task, "progress"), jr.get_field(l_task, "target")]), jr.JStr(" / ")), jr.get_field(l_task, "target"))
                        let l_done = jr.ge(jr.get_field(l_task, "progress"), jr.get_field(l_task, "target"))
                        let l_claim = case jr.truth(case jr.truth(jr.not(jr.get_field(l_task, "claimed"))) { True -> l_done False -> jr.JBool(False) }) { True -> jr.gt(jr.get_field(l_task, "reward"), jr.JInt(0)) False -> jr.JBool(False) }
                        jr.call_static("GDSettingsDialog", "text_5", [l_graphics, jr.concat(jr.concat(jr.get_field(l_task, "title"), jr.JStr("   ")), case jr.truth(l_claim) { True -> jr.concat(jr.JStr("Claim "), jr.get_field(l_task, "reward")) False -> l_progress }), jr.add(l_x, jr.JInt(15)), jr.add(l_y, case jr.truth(jr.get_field(this, "opened")) { True -> jr.add(jr.JInt(74), jr.mul(jr.JInt(44), jr.get(l_row))) False -> jr.add(jr.JInt(45), jr.mul(jr.JInt(25), jr.get(l_row))) }), case jr.truth(l_done) { True -> jr.JInt(jr.wrap_i(0x8ce6aa)) False -> jr.JInt(jr.wrap_i(0xe4edf4)) }])
                        jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True)
                        Nil
                    } })
                    Nil
                }
                }
                }
                Nil
            }, [], fn() {
                jr.call(l_graphics, "setFont_1", [l_old_font])
                jr.call(l_graphics, "setColor_1", [l_old_color])
                Nil
            })
        jr.JNull
    })
}

fn c4_jinit21(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ui, l_type, l_title, l_inventory, l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.super_init("Object", this, [])
    c4_jfields(this)
            jr.set_field(this, "ui", l_ui)
            jr.set_field(this, "type", l_type)
            jr.set_field(this, "title", l_title)
            jr.set_field(this, "inventory", l_inventory)
            jr.set_field(this, "width", jr.as_i(l_width))
            jr.set_field(this, "height", jr.as_i(l_height))
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GDQuestUI$Panel",
        "org.allbinary.game.canvas.GDQuestUI$Panel",
        "Object",
        [],
        False,
        [#("ui", jr.JNull), #("type", jr.JNull), #("title", jr.JNull), #("inventory", jr.JNull), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("tasks", jr.JNull), #("opened", jr.JBool(False)), #("interactive", jr.JBool(False)), #("closed", jr.JLong(0)), #("used", jr.JLong(0)), #("claimed", jr.JLong(0)), #("sampled", jr.JLong(0)), #("banner", jr.JNull), #("until", jr.JLong(0)), #("previousScale", jr.JDouble(0.0)), #("markerX", jr.JInt(0)), #("markerY", jr.JInt(0)), #("pointing", jr.JBool(False))],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("show_2", ["GDInstructionState", "boolean"], False, c4_m22__show), 
            jr.Method("input_2", ["GDInstruction", "GDGameLayer"], False, c4_m23__input), 
            jr.Method("process_3", ["GDInstruction", "GDGameLayer", "String"], False, c4_m24__process), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c4_m25__paint), 
            jr.Method("jinit_6", ["GDQuestUI", "String", "String", "String", "int", "int"], False, c4_jinit21)],
        c4_jfields,
        c4_jclinit,
    )
}

