// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport java.util.LinkedHashMap
// jimport javax.microedition.lcdui.Font
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.layer.GDGameLayer

// jclass GDQuestUI extends Object
// jfield GDQuestUI items enabled
// jref GDQuestUI items
// jprivate GDQuestUI quantity_4
GDQuestUI__sinit: i64 = 0;
GDQuestUI__clinit :: proc() -> i64 {
    if GDQuestUI__sinit != 0 { return jr_classInitAgain(GDQuestUI__sinit, "org.allbinary.game.canvas.GDQuestUI"); }
    GDQuestUI__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDQuestUI__sinit = 2; }
    return 0;
}
GDQuestUI__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDQuestUI__uset_items(this, LinkedHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDQuestUI__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDQuestUI__initFields(this);
}
GDQuestUI__new_0 :: proc() -> i64 {
    if GDQuestUI__sinit != 1 { GDQuestUI__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDQuestUI, jsize_GDQuestUI);
    GDQuestUI__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDQuestUI__m_panel_5 :: proc(this: i64, p_type: i64, p_title: i64, p_inventory: i64, p_w: i64, p_h: i64) -> i64 {
    l_type: i64 = p_type;
    l_title: i64 = p_title;
    l_inventory: i64 = p_inventory;
    l_w: i64 = p_w;
    l_h: i64 = p_h;
    jfm := jr_enter();
        GDQuestUI__uset_enabled(this, 1);
        jr_tpop(jfm);
        { return jr_ret(Panel__new_6(this, l_type, l_title, l_inventory, l_w, l_h), jfm); }
    return 0;
}
GDQuestUI__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDQuestUI__uget_items(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDQuestUI__uset_enabled(this, 0);
        jr_tpop(jfm);
    return 0;
}
GDQuestUI__m_quantity_4 :: proc(this: i64, p_data: i64, p_inventory: i64, p_id: i64, p_count: i64) -> i64 {
    l_data: i64 = p_data;
    l_inventory: i64 = p_inventory;
    l_id: i64 = jr_own(p_id); defer jr_ldrop(&l_id);
    l_count: i64 = p_count;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDQuestUI__uget_items(this), l_id)) or_break jbody))), jfm) {
            jm_put_2(GDQuestUI__uget_items(this), l_id, (jx(Item__new_2(l_id, 0)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_total: i64 = jr_lmax(0, l_count);
        jr_tpop(jfm);
        jsetf_count((jx(jm_get_1(GDQuestUI__uget_items(this), l_id)) or_break jbody), l_total);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(jgetf_variables(l_data), (jx(jgetf_scene(l_data)) or_break jbody), jr_concat(jr_concat(jr_concat(jr_concat(jr_str("Inventories."), l_inventory), jr_str(".")), l_id), jr_str(".Count")), Integer__s_valueOf_1(l_total));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDQuestUI__m_process_2 :: proc(this: i64, p_data: i64, p_instruction: i64) -> i64 {
    l_data: i64 = p_data;
    l_instruction: i64 = p_instruction;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_equals_1(jr_str("InventoryUI::DefineItem"), l_instruction)) or_break jbody)), jfm) {
            jm_put_2(GDQuestUI__uget_items(this), (jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 1)) or_break jbody))) or_break jbody), (jx(Item__new_2((jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 2)) or_break jbody))) or_break jbody), (jx(jm_equals_1(jr_str("Consumable"), (jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 5)) or_break jbody))) or_break jbody))) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("Inventories::SetItemCount"), l_instruction)) or_break jbody)), jfm) {
            jm_quantity_4(this, l_data, (jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 3)) or_break jbody))) or_break jbody), (jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 4)) or_break jbody))) or_break jbody), jr_d2i((jx(jm_n_1(l_data, 2)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("InventoryUI::AddItems"), l_instruction)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("Inventories::RemoveItem"), l_instruction)) or_break jbody)))), jfm) {
            l_id: i64 = jr_own(jm_text_1(l_data, (jx(jm_p_1(l_data, 2)) or_break jbody))); defer jr_ldrop(&l_id);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_current: i64 = (jgetf_count(jm_get_1(GDQuestUI__uget_items(this), l_id)) if jt((jx(jm_containsKey_1(GDQuestUI__uget_items(this), l_id)) or_break jbody)) else 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_quantity_4(this, l_data, (jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 1)) or_break jbody))) or_break jbody), l_id, ji(l_current + (((-1) if jt((jx(jm_endsWith_1(l_instruction, jr_str("RemoveItem"))) or_break jbody)) else jr_d2i((jx(jm_n_1(l_data, 3)) or_break jbody))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("Inventories::SetIsItemEquipped"), l_instruction)) or_break jbody)), jfm) {
            l_item: i64 = jr_own(jm_get_1(GDQuestUI__uget_items(this), (jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 2)) or_break jbody))) or_break jbody))); defer jr_ldrop(&l_item);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_item == 0)), jfm) {
                { return 0; }
            }
            jsetf_equipped(l_item, (jx(jm_equalsIgnoreCase_1(jr_str("yes"), (jx(jm_p_1(l_data, 3)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        jm_collect_2(l_data, jm_p_1(l_data, 0), (jx(jgetf_selection(l_data)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_accepted: i64 = 0;
        l_operation: i64 = jr_own(jm_substring_1(l_instruction, ji((jx(jm_lastIndexOf_1(l_instruction, jr_str("::"))) or_break jbody) + 2))); defer jr_ldrop(&l_operation);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_8 := jr_own((jx(jgetf_selection(l_data)) or_break jbody)); defer jr_ldrop(&jiterable_8); jr_tpop(jfm);
            jiterator_8 := jr_own(jm_iterator_0(jiterable_8)); defer jr_ldrop(&jiterator_8); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_8), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_8)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb((jx(jgetf_questPanel(l_layer)) or_break jbody) != (jx(Panel__sget_EMPTY()) or_break jbody))), jfm) {
                l_accepted = (l_accepted | jm_process_3((jx(jgetf_questPanel(l_layer)) or_break jbody), l_data, l_layer, l_operation));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(l_accepted, jfm); }
    }
    return 0;
}

// jclass Task extends Object
// jfield Task title target reward progress claimed
// jref Task title
// jouter Task GDQuestUI
Task__sinit: i64 = 0;
Task__clinit :: proc() -> i64 {
    if Task__sinit != 0 { return jr_classInitAgain(Task__sinit, "org.allbinary.game.canvas.GDQuestUI$Task"); }
    Task__sinit = 1;
    Object__clinit();
    if jexc != 0 { Task__sinit = 2; }
    return 0;
}
Task__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Task__init_3 :: proc(this: i64, p_title: i64, p_target: i64, p_reward: i64) -> i64 {
    l_title: i64 = p_title;
    l_target: i64 = p_target;
    l_reward: i64 = p_reward;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Task__initFields(this);
    jfm := jr_enter();
            Task__uset_title(this, l_title);
            jr_tpop(jfm);
            Task__uset_target(this, jr_lmax(1, l_target));
            jr_tpop(jfm);
            Task__uset_reward(this, l_reward);
            jr_tpop(jfm);
    return 0;
}
Task__new_3 :: proc(p_title: i64, p_target: i64, p_reward: i64) -> i64 {
    if Task__sinit != 1 { Task__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Task, jsize_Task);
    Task__init_3(this, p_title, p_target, p_reward);
    if jexc != 0 { return 0; }
    return this;
}

// jclass Item extends Object
// jfield Item name consumable count equipped
// jref Item name
// jouter Item GDQuestUI
Item__sinit: i64 = 0;
Item__clinit :: proc() -> i64 {
    if Item__sinit != 0 { return jr_classInitAgain(Item__sinit, "org.allbinary.game.canvas.GDQuestUI$Item"); }
    Item__sinit = 1;
    Object__clinit();
    if jexc != 0 { Item__sinit = 2; }
    return 0;
}
Item__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Item__init_2 :: proc(this: i64, p_name: i64, p_consumable: i64) -> i64 {
    l_name: i64 = p_name;
    l_consumable: i64 = p_consumable;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Item__initFields(this);
    jfm := jr_enter();
            Item__uset_name(this, l_name);
            jr_tpop(jfm);
            Item__uset_consumable(this, l_consumable);
            jr_tpop(jfm);
    return 0;
}
Item__new_2 :: proc(p_name: i64, p_consumable: i64) -> i64 {
    if Item__sinit != 1 { Item__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Item, jsize_Item);
    Item__init_2(this, p_name, p_consumable);
    if jexc != 0 { return 0; }
    return this;
}

// jclass Panel extends Object
// jfield Panel ui type title inventory width height tasks opened interactive closed used claimed sampled banner until previousScale markerX markerY pointing
// jref Panel ui type title inventory tasks banner
// jouter Panel GDQuestUI
// jprivate Panel show_2
// jprivate Panel input_2
// jprivate Panel process_3
Panel__sinit: i64 = 0;
Panel__sv_EMPTY: i64 = 0;
Panel__sget_EMPTY :: proc() -> i64 { if Panel__sinit != 1 { Panel__clinit(); if jexc != 0 { return 0; } } return jr_hold(Panel__sv_EMPTY); }
Panel__sset_EMPTY :: proc(v: i64) -> i64 { if Panel__sinit != 1 { Panel__clinit(); if jexc != 0 { return 0; } } jr_sset(&Panel__sv_EMPTY, v); return v; }
Panel__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jbody: {
    jr_sset(&Panel__sv_EMPTY, Panel__new_6((jx(GDQuestUI__new_0()) or_break jbody), jr_str(""), jr_str(""), jr_str(""), 0, 0));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    }
    return 0;
}
Panel__clinit :: proc() -> i64 {
    if Panel__sinit != 0 { return jr_classInitAgain(Panel__sinit, "org.allbinary.game.canvas.GDQuestUI$Panel"); }
    Panel__sinit = 1;
    Object__clinit();
    if jexc != 0 { Panel__sinit = 2; return 0; }
    Panel__sbody();
    if jexc != 0 { Panel__sinit = 2; jr_classInitFailed(); }
    return 0;
}
Panel__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Panel__uset_tasks(this, LinkedHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    Panel__uset_interactive(this, 1);
    jr_tpop(jfm);
    Panel__uset_closed(this, (-1));
    jr_tpop(jfm);
    Panel__uset_used(this, (-1));
    jr_tpop(jfm);
    Panel__uset_claimed(this, (-1));
    jr_tpop(jfm);
    Panel__uset_sampled(this, (-1));
    jr_tpop(jfm);
    Panel__uset_banner(this, jr_str(""));
    jr_tpop(jfm);
    Panel__uset_previousScale(this, jd(1.0));
    jr_tpop(jfm);
    return 0;
}
Panel__init_6 :: proc(this: i64, p_ui: i64, p_type: i64, p_title: i64, p_inventory: i64, p_width: i64, p_height: i64) -> i64 {
    l_ui: i64 = p_ui;
    l_type: i64 = p_type;
    l_title: i64 = p_title;
    l_inventory: i64 = p_inventory;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Panel__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
            Panel__uset_ui(this, l_ui);
            jr_tpop(jfm);
            Panel__uset_type(this, l_type);
            jr_tpop(jfm);
            Panel__uset_title(this, l_title);
            jr_tpop(jfm);
            Panel__uset_inventory(this, l_inventory);
            jr_tpop(jfm);
            Panel__uset_width(this, l_width);
            jr_tpop(jfm);
            Panel__uset_height(this, l_height);
            jr_tpop(jfm);
    return 0;
}
Panel__new_6 :: proc(p_ui: i64, p_type: i64, p_title: i64, p_inventory: i64, p_width: i64, p_height: i64) -> i64 {
    if Panel__sinit != 1 { Panel__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Panel, jsize_Panel);
    Panel__init_6(this, p_ui, p_type, p_title, p_inventory, p_width, p_height);
    if jexc != 0 { return 0; }
    return this;
}
Panel__m_show_2 :: proc(this: i64, p_state: i64, p_open: i64) -> i64 {
    l_state: i64 = jr_own(p_state); defer jr_ldrop(&l_state);
    l_open: i64 = p_open;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jb(Panel__uget_opened(this) == l_open)), jfm) {
                { return 0; }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("PauseDialog"), Panel__uget_type(this))) or_break jbody)), jfm) {
                if jr_tv(jt(l_open), jfm) {
                    Panel__uset_previousScale(this, (jx(jgetf_timeScale(l_state)) or_break jbody));
                    jr_tpop(jfm);
                }
                jsetf_timeScale(l_state, (jd(0.0) if jt(l_open) else Panel__uget_previousScale(this)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            Panel__uset_opened(this, l_open);
            jr_tpop(jfm);
            if jr_tv(jt(jnot(l_open)), jfm) {
                Panel__uset_closed(this, (jx(jm_frameIndex_0(l_state)) or_break jbody));
                jr_tpop(jfm);
            }
    }
    return 0;
}
Panel__m_input_2 :: proc(this: i64, p_data: i64, p_layer: i64) -> i64 {
    l_data: i64 = p_data;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
            l_state: i64 = jr_own(jgetf_state(l_data)); defer jr_ldrop(&l_state);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_frame: i64 = jm_frameIndex_0(l_state);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_frame == Panel__uget_sampled(this))), jfm) {
                { return 0; }
            }
            Panel__uset_sampled(this, l_frame);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(jb(jt(Panel__uget_opened(this)) && jt((jx(jm_justPressed_1(l_state, jr_str("Escape"))) or_break jbody)))) && jt(jnot((jx(jm_equals_1(jr_str("PauseDialog"), Panel__uget_type(this))) or_break jbody))))), jfm) {
                jm_show_2(this, l_state, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jt(jnot(Panel__uget_opened(this))) && jt(jnot((jx(jm_equals_1(jr_str("InventoryBar"), Panel__uget_type(this))) or_break jbody))))), jfm) {
                { return 0; }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("MissionsDialog"), Panel__uget_type(this))) or_break jbody)), jfm) {
                l_row: i64 = 0;
                if true {
                    jiterable_1 := jr_own((jx(jm_values_0(Panel__uget_tasks(this))) or_break jbody)); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
                    jiterator_1 := jr_own(jm_iterator_0(jiterable_1)); defer jr_ldrop(&jiterator_1); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_1), jfm) != 0 {
                        l_task: i64 = jr_own(jm_next_0(jiterator_1)); defer jr_ldrop(&l_task); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    if jr_tv(jt(jb(jt(jb(jt(jnot((jx(jgetf_claimed(l_task)) or_break jbody))) && jt(jb(jgetf_progress(l_task) >= (jx(jgetf_target(l_task)) or_break jbody))))) && jt(jb((jx(jm_titleHit_2(l_state, l_layer, jr_arrayOf([]i64{Panel__uget_width(this), Panel__uget_height(this), 12, ji(54 + ji(l_row * 44)), ji(Panel__uget_width(this) - 24), 40}))) or_break jbody) == 0)))), jfm) {
                        Panel__uset_claimed(this, l_frame);
                        jr_tpop(jfm);
                        jsetf_claimed(l_task, 1);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_set_3(jgetf_variables(l_data), jgetf_gdObject(l_layer), jr_str("ClaimedAmount"), (jx(Integer__s_valueOf_1(jgetf_reward(l_task))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    l_row = ji(l_row + 1);
                    }
                }
                if jexc != 0 { return 0; }
            } else if jr_tv(jt((jx(jm_equals_1(jr_str("PauseDialog"), Panel__uget_type(this))) or_break jbody)), jfm) {
                if jr_tv(jt(jb((jx(jm_titleHit_2(l_state, l_layer, jr_arrayOf([]i64{Panel__uget_width(this), Panel__uget_height(this), 0, 50, Panel__uget_width(this), ji(Panel__uget_height(this) - 50)}))) or_break jbody) == 0)), jfm) {
                    jm_show_2(this, l_state, 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            } else if jr_tv(jt(Panel__uget_interactive(this)), jfm) {
                l_slot: i64 = 0;
                if true {
                    jiterable_2 := jr_own((jx(jm_keySet_0((jx(jgetf_items(Panel__uget_ui(this))) or_break jbody))) or_break jbody)); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
                    jiterator_2 := jr_own(jm_iterator_0(jiterable_2)); defer jr_ldrop(&jiterator_2); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_2), jfm) != 0 {
                        l_key: i64 = jr_own(jm_next_0(jiterator_2)); defer jr_ldrop(&l_key); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    l_item: i64 = jr_own(jm_get_1((jx(jgetf_items(Panel__uget_ui(this))) or_break jbody), l_key)); defer jr_ldrop(&l_item);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb((jx(jgetf_count(l_item)) or_break jbody) < 1)), jfm) {
                        { continue; }
                    }
                    l_bar: i64 = jm_equals_1(jr_str("InventoryBar"), Panel__uget_type(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_x: i64 = (ji(l_slot * 84) if jt(l_bar) else 12);
                    jr_tpop(jfm);
                    l_y: i64 = (8 if jt(l_bar) else ji(54 + ji(l_slot * 44)));
                    jr_tpop(jfm);
                    l_w: i64 = (80 if jt(l_bar) else ji(Panel__uget_width(this) - 24));
                    jr_tpop(jfm);
                    if jr_tv(jt(jb(jt((jx(jgetf_consumable(l_item)) or_break jbody)) && jt((jb(jt((jx(jm_justPressed_1(l_state, jr_concat(jr_str("Num"), jr_strOfLong((ji(l_slot + 1)))))) or_break jbody)) || jt(jb((jx(jm_titleHit_2(l_state, l_layer, jr_arrayOf([]i64{Panel__uget_width(this), Panel__uget_height(this), l_x, l_y, l_w, (88 if jt(l_bar) else 40)}))) or_break jbody) == 0))))))), jfm) {
                        jm_quantity_4(Panel__uget_ui(this), l_data, Panel__uget_inventory(this), l_key, ji((jx(jgetf_count(l_item)) or_break jbody) - 1));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        Panel__uset_used(this, l_frame);
                        jr_tpop(jfm);
                        { break; }
                    }
                    l_slot = ji(l_slot + 1);
                    }
                }
                if jexc != 0 { return 0; }
            }
    }
    return 0;
}
Panel__m_process_3 :: proc(this: i64, p_data: i64, p_layer: i64, p_op: i64) -> i64 {
    l_data: i64 = p_data;
    l_layer: i64 = p_layer;
    l_op: i64 = p_op;
    jfm := jr_enter();
    jbody: {
            l_state: i64 = jr_own(jgetf_state(l_data)); defer jr_ldrop(&l_state);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_input_2(this, l_data, l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsw_3: {
                jswitch_3 := jr_own(l_op); defer jr_ldrop(&jswitch_3); jr_tpop(jfm);
                l_mission: i64 = 0;
                        l_task: i64 = 0; defer jr_ldrop(&l_task);
                        l_targets: i64 = 0; defer jr_ldrop(&l_targets);
                        if jr_seq(jswitch_3, jr_str("IsOpen")) {
                    { return jr_tv(Panel__uget_opened(this), jfm); }
                } else if jr_seq(jswitch_3, jr_str("WasClosed")) {
                    { return jr_tv(jb(Panel__uget_closed(this) == jm_frameIndex_0(l_state)), jfm); }
                } else if jr_seq(jswitch_3, jr_str("WasItemUsed")) {
                    { return jr_tv(jb(Panel__uget_used(this) == jm_frameIndex_0(l_state)), jfm); }
                } else if jr_seq(jswitch_3, jr_str("WasRewardClaimed")) {
                    { return jr_tv(jb(Panel__uget_claimed(this) == jm_frameIndex_0(l_state)), jfm); }
                } else if jr_seq(jswitch_3, jr_str("Toggle")) {
                    jm_show_2(this, l_state, jnot(Panel__uget_opened(this)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_3; }
                } else if jr_seq(jswitch_3, jr_str("Open")) {
                    jm_show_2(this, l_state, 1);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_3; }
                } else if jr_seq(jswitch_3, jr_str("Close")) {
                    jm_show_2(this, l_state, 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_3; }
                } else if jr_seq(jswitch_3, jr_str("SetInteractive")) {
                    Panel__uset_interactive(this, (jx(jm_equalsIgnoreCase_1(jr_str("yes"), (jx(jm_p_1(l_data, 1)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    { break jsw_3; }
                } else if jr_seq(jswitch_3, jr_str("StartMission")) {
                    Panel__uset_banner(this, jr_concat(jr_concat((jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 1)) or_break jbody))) or_break jbody), jr_str("  -  ")), (jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 2)) or_break jbody))) or_break jbody)));
                    jr_tpop(jfm);
                    Panel__uset_until(this, jladd(System__s_currentTimeMillis_0(), 4000));
                    jr_tpop(jfm);
                    { break jsw_3; }
                } else if jr_seq(jswitch_3, jr_str("CompleteMission")) {
                    Panel__uset_banner(this, jr_str("Mission complete!"));
                    jr_tpop(jfm);
                    Panel__uset_until(this, jladd(System__s_currentTimeMillis_0(), 4000));
                    jr_tpop(jfm);
                    { break jsw_3; }
                } else if jr_seq(jswitch_3, jr_str("AddMission")) || jr_seq(jswitch_3, jr_str("AddObjective")) {
                    l_mission = jm_equals_1(l_op, jr_str("AddMission"));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_put_2(Panel__uget_tasks(this), (jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 1)) or_break jbody))) or_break jbody), (jx(Task__new_3((jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 2)) or_break jbody))) or_break jbody), jr_d2i((jx(jm_n_1(l_data, (4 if jt(l_mission) else 3))) or_break jbody)), (jr_d2i((jx(jm_n_1(l_data, 5)) or_break jbody)) if jt(l_mission) else 0))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_3; }
                } else if jr_seq(jswitch_3, jr_str("AddObjectiveProgress")) || jr_seq(jswitch_3, jr_str("CompleteObjective")) || jr_seq(jswitch_3, jr_str("SetMissionProgress")) || jr_seq(jswitch_3, jr_str("AddMissionProgress")) {
                    jr_lset(&l_task, jm_get_1(Panel__uget_tasks(this), (jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 1)) or_break jbody))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(l_task == 0)), jfm) {
                        { return 0; }
                    }
                    if jr_tv(jt((jx(jm_equals_1(l_op, jr_str("CompleteObjective"))) or_break jbody)), jfm) {
                        jsetf_progress(l_task, (jx(jgetf_target(l_task)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    } else if jr_tv(jt((jx(jm_equals_1(l_op, jr_str("SetMissionProgress"))) or_break jbody)), jfm) {
                        jsetf_progress(l_task, jr_d2i((jx(jm_n_1(l_data, 2)) or_break jbody)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    } else {
                        jsetf_progress(l_task, ji((jx(jgetf_progress(l_task)) or_break jbody) + jr_d2i((jx(jm_n_1(l_data, 2)) or_break jbody))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    { break jsw_3; }
                } else if jr_seq(jswitch_3, jr_str("PointToObject")) {
                    jr_lset(&l_targets, ArrayList__new_0());
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_collect_2(l_data, (jx(jm_p_1(l_data, 2)) or_break jbody), l_targets);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    Panel__uset_pointing(this, jnot((jx(jm_isEmpty_0(l_targets)) or_break jbody)));
                    jr_tpop(jfm);
                    if jr_tv(jt(Panel__uget_pointing(this)), jfm) {
                        Panel__uset_markerX(this, (jx(jm_CenterX_0((jx(jgetf_gdObject(jm_get_1(l_targets, 0))) or_break jbody))) or_break jbody));
                        jr_tpop(jfm);
                        Panel__uset_markerY(this, ji((jx(jm_Y_0((jx(jgetf_gdObject(jm_get_1(l_targets, 0))) or_break jbody))) or_break jbody) - 16));
                        jr_tpop(jfm);
                    }
                    { break jsw_3; }
                } else if jr_seq(jswitch_3, jr_str("ClearTarget")) {
                    Panel__uset_pointing(this, 0);
                    jr_tpop(jfm);
                    { break jsw_3; }
                } else {
                    { return 0; }
                }
            }
            { return 1; }
    }
    return 0;
}
Panel__m_paint_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jb(jt((jx(jm_endsWith_1(Panel__uget_type(this), jr_str("Dialog"))) or_break jbody)) && jt(jnot(Panel__uget_opened(this))))), jfm) {
                { return 0; }
            }
            l_oldFont: i64 = jr_own(jm_getFont_0(l_graphics)); defer jr_ldrop(&l_oldFont);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_oldColor: i64 = jm_getColor_0(l_graphics);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jgo_4: i64 = 0;
            jret_4: i64 = 0;
            jfin_4: {
            jtry_4: {
                jm_setFont_1(l_graphics, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), 16)) or_break jtry_4));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_4; }
                if jr_tv(jt((jx(jm_equals_1(Panel__uget_type(this), jr_str("ObjectiveMarker"))) or_break jtry_4)), jfm) {
                    if jr_tv(jt(Panel__uget_pointing(this)), jfm) {
                        GDSettingsDialog__s_center_4(l_graphics, jr_str("V"), Panel__uget_markerX(this), Panel__uget_markerY(this));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_4; }
                    }
                    { jret_4 = 0; jgo_4 = 1; break jfin_4; }
                }
                if jr_tv(jt((jx(jm_equals_1(Panel__uget_type(this), jr_str("MissionBanner"))) or_break jtry_4)), jfm) {
                    if jr_tv(jt(jb(System__s_currentTimeMillis_0() < Panel__uget_until(this))), jfm) {
                        GDSettingsDialog__s_box_6(l_graphics, l_x, l_y, Panel__uget_width(this), 46, 0x263e5b);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_4; }
                        GDSettingsDialog__s_center_4(l_graphics, Panel__uget_banner(this), ji(l_x + jidiv(Panel__uget_width(this), 2)), ji(l_y + 23));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_4; }
                    }
                    { jret_4 = 0; jgo_4 = 1; break jfin_4; }
                }
                GDSettingsDialog__s_box_6(l_graphics, l_x, l_y, Panel__uget_width(this), Panel__uget_height(this), 0x162840);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_4; }
                GDSettingsDialog__s_center_4(l_graphics, Panel__uget_title(this), ji(l_x + jidiv(Panel__uget_width(this), 2)), ji(l_y + 18));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_4; }
                if jr_tv(jt((jx(jm_equals_1(Panel__uget_type(this), jr_str("PauseDialog"))) or_break jtry_4)), jfm) {
                    GDSettingsDialog__s_center_4(l_graphics, jr_str("Resume"), ji(l_x + jidiv(Panel__uget_width(this), 2)), ji(l_y + jidiv(Panel__uget_height(this), 2)));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_4; }
                } else if jr_tv(jt((jx(jm_startsWith_1(Panel__uget_type(this), jr_str("Inventory"))) or_break jtry_4)), jfm) {
                    l_slot: i64 = 0;
                    if true {
                        jiterable_6 := jr_own((jx(jm_values_0((jx(jgetf_items(Panel__uget_ui(this))) or_break jtry_4))) or_break jtry_4)); defer jr_ldrop(&jiterable_6); jr_tpop(jfm);
                        jiterator_6 := jr_own(jm_iterator_0(jiterable_6)); defer jr_ldrop(&jiterator_6); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_6), jfm) != 0 {
                            l_item: i64 = jr_own(jm_next_0(jiterator_6)); defer jr_ldrop(&l_item); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt(jb((jx(jgetf_count(l_item)) or_break jtry_4) < 1)), jfm) {
                            { continue; }
                        }
                        l_bar: i64 = jm_equals_1(Panel__uget_type(this), jr_str("InventoryBar"));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_4; }
                        l_left: i64 = (ji(ji(l_x + ji(l_slot * 84)) + 2) if jt(l_bar) else ji(l_x + 12));
                        jr_tpop(jfm);
                        l_top: i64 = (ji(l_y + 10) if jt(l_bar) else ji(ji(l_y + 54) + ji(l_slot * 44)));
                        jr_tpop(jfm);
                        l_w: i64 = (80 if jt(l_bar) else ji(Panel__uget_width(this) - 24));
                        jr_tpop(jfm);
                        GDSettingsDialog__s_box_6(l_graphics, l_left, l_top, l_w, (86 if jt(l_bar) else 40), (0x236e72 if jt((jx(jgetf_equipped(l_item)) or_break jtry_4)) else 0x34516c));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_4; }
                        GDSettingsDialog__s_center_4(l_graphics, (jx(jgetf_name(l_item)) or_break jtry_4), ji(l_left + jidiv(l_w, 2)), ji(l_top + ((26 if jt(l_bar) else 20))));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_4; }
                        if jr_tv(jt(l_bar), jfm) {
                            GDSettingsDialog__s_center_4(l_graphics, jr_concat(jr_str("x"), jr_strOfLong((jx(jgetf_count(l_item)) or_break jtry_4))), ji(l_left + jidiv(l_w, 2)), ji(l_top + 60));
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_4; }
                        }
                        l_slot = ji(l_slot + 1);
                        }
                    }
                    if jexc != 0 { break jtry_4; }
                } else {
                    l_row: i64 = 0;
                    if true {
                        jiterable_7 := jr_own((jx(jm_values_0(Panel__uget_tasks(this))) or_break jtry_4)); defer jr_ldrop(&jiterable_7); jr_tpop(jfm);
                        jiterator_7 := jr_own(jm_iterator_0(jiterable_7)); defer jr_ldrop(&jiterator_7); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_7), jfm) != 0 {
                            l_task: i64 = jr_own(jm_next_0(jiterator_7)); defer jr_ldrop(&l_task); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        l_progress: i64 = jr_own(jr_concat(jr_concat(jr_strOfLong(jr_lmin(jgetf_progress(l_task), jgetf_target(l_task))), jr_str(" / ")), jr_strOfLong(jgetf_target(l_task)))); defer jr_ldrop(&l_progress);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_4; }
                        l_done: i64 = jb(jgetf_progress(l_task) >= jgetf_target(l_task));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_4; }
                        l_claim: i64 = jb(jt(jb(jt(jnot(jgetf_claimed(l_task))) && jt(l_done))) && jt(jb(jgetf_reward(l_task) > 0)));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_4; }
                        GDSettingsDialog__s_text_5(l_graphics, jr_concat(jr_concat((jx(jgetf_title(l_task)) or_break jtry_4), jr_str("   ")), ((jr_concat(jr_str("Claim "), jr_strOfLong((jx(jgetf_reward(l_task)) or_break jtry_4))) if jt(l_claim) else l_progress))), ji(l_x + 15), ji(l_y + ((ji(74 + ji(44 * l_row)) if jt(Panel__uget_opened(this)) else ji(45 + ji(25 * l_row))))), (0x8ce6aa if jt(l_done) else 0xe4edf4));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_4; }
                        l_row = ji(l_row + 1);
                        }
                    }
                    if jexc != 0 { break jtry_4; }
                }
            }
            }
            if true {
                jsave_4 := jr_excTake(); defer jr_ldrop(&jsave_4); jr_tpop(jfm);
                jm_setFont_1(l_graphics, l_oldFont);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setColor_1(l_graphics, l_oldColor);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jexc == 0 { jexc = jsave_4; jsave_4 = 0; }
            }
            if jexc != 0 { return 0; }
            if jgo_4 == 1 { return jret_4; }
    }
    return 0;
}

