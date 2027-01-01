// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport java.util.HashMap
// jimport javax.microedition.lcdui.Font
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// jimport org.json.me.JSONObject

// jclass GDSettingsDialog extends Object
// jfield GDSettingsDialog pause freeze save closeOnEscape title storage resetLabel bounds buttons rows categories page selection first previousScale lastInput changed moved closed clicked
// jref GDSettingsDialog title storage resetLabel bounds buttons rows categories clicked
// jprivate GDSettingsDialog add_4
// jprivate GDSettingsDialog close_2
// jprivate GDSettingsDialog count_0
// jprivate GDSettingsDialog row_1
// jprivate GDSettingsDialog capacity_0
// jprivate GDSettingsDialog top_1
// jprivate GDSettingsDialog adjust_3
// jprivate GDSettingsDialog select_2
GDSettingsDialog__sinit: i64 = 0;
GDSettingsDialog__sv_EMPTY: i64 = 0;
GDSettingsDialog__sget_EMPTY :: proc() -> i64 { if GDSettingsDialog__sinit != 1 { GDSettingsDialog__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDSettingsDialog__sv_EMPTY); }
GDSettingsDialog__sset_EMPTY :: proc(v: i64) -> i64 { if GDSettingsDialog__sinit != 1 { GDSettingsDialog__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDSettingsDialog__sv_EMPTY, v); return v; }
GDSettingsDialog__sv_SLIDER: i64 = 0;
GDSettingsDialog__sget_SLIDER :: proc() -> i64 { return 0; }
GDSettingsDialog__sset_SLIDER :: proc(v: i64) -> i64 { if GDSettingsDialog__sinit != 1 { GDSettingsDialog__clinit(); if jexc != 0 { return 0; } } GDSettingsDialog__sv_SLIDER = v; return v; }
GDSettingsDialog__sv_TOGGLE: i64 = 0;
GDSettingsDialog__sget_TOGGLE :: proc() -> i64 { return 1; }
GDSettingsDialog__sset_TOGGLE :: proc(v: i64) -> i64 { if GDSettingsDialog__sinit != 1 { GDSettingsDialog__clinit(); if jexc != 0 { return 0; } } GDSettingsDialog__sv_TOGGLE = v; return v; }
GDSettingsDialog__sv_CHOICE: i64 = 0;
GDSettingsDialog__sget_CHOICE :: proc() -> i64 { return 2; }
GDSettingsDialog__sset_CHOICE :: proc(v: i64) -> i64 { if GDSettingsDialog__sinit != 1 { GDSettingsDialog__clinit(); if jexc != 0 { return 0; } } GDSettingsDialog__sv_CHOICE = v; return v; }
GDSettingsDialog__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDSettingsDialog__sv_EMPTY, GDSettingsDialog__new_9(0, 0, 0, 0, jr_str(""), jr_str(""), jr_str(""), jr_newArray(0), jr_newArrayR(0)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDSettingsDialog__sv_SLIDER = 0;
    jr_tpop(jfm);
    GDSettingsDialog__sv_TOGGLE = 1;
    jr_tpop(jfm);
    GDSettingsDialog__sv_CHOICE = 2;
    jr_tpop(jfm);
    return 0;
}
GDSettingsDialog__clinit :: proc() -> i64 {
    if GDSettingsDialog__sinit != 0 { return jr_classInitAgain(GDSettingsDialog__sinit, "org.allbinary.game.canvas.GDSettingsDialog"); }
    GDSettingsDialog__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDSettingsDialog__sinit = 2; return 0; }
    GDSettingsDialog__sbody();
    if jexc != 0 { GDSettingsDialog__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDSettingsDialog__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDSettingsDialog__uset_rows(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDSettingsDialog__uset_categories(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDSettingsDialog__uset_previousScale(this, jd(1.0));
    jr_tpop(jfm);
    GDSettingsDialog__uset_lastInput(this, (-1));
    jr_tpop(jfm);
    GDSettingsDialog__uset_changed(this, (-1));
    jr_tpop(jfm);
    GDSettingsDialog__uset_moved(this, (-1));
    jr_tpop(jfm);
    GDSettingsDialog__uset_closed(this, (-1));
    jr_tpop(jfm);
    GDSettingsDialog__uset_clicked(this, jr_str(""));
    jr_tpop(jfm);
    return 0;
}
GDSettingsDialog__init_9 :: proc(this: i64, p_pause: i64, p_freeze: i64, p_save: i64, p_closeOnEscape: i64, p_title: i64, p_storage: i64, p_resetLabel: i64, p_bounds: i64, p_buttons: i64) -> i64 {
    l_pause: i64 = p_pause;
    l_freeze: i64 = p_freeze;
    l_save: i64 = p_save;
    l_closeOnEscape: i64 = p_closeOnEscape;
    l_title: i64 = p_title;
    l_storage: i64 = p_storage;
    l_resetLabel: i64 = p_resetLabel;
    l_bounds: i64 = p_bounds;
    l_buttons: i64 = p_buttons;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDSettingsDialog__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
        GDSettingsDialog__uset_pause(this, l_pause);
        jr_tpop(jfm);
        GDSettingsDialog__uset_freeze(this, l_freeze);
        jr_tpop(jfm);
        GDSettingsDialog__uset_save(this, l_save);
        jr_tpop(jfm);
        GDSettingsDialog__uset_closeOnEscape(this, l_closeOnEscape);
        jr_tpop(jfm);
        GDSettingsDialog__uset_title(this, l_title);
        jr_tpop(jfm);
        GDSettingsDialog__uset_storage(this, l_storage);
        jr_tpop(jfm);
        GDSettingsDialog__uset_resetLabel(this, l_resetLabel);
        jr_tpop(jfm);
        GDSettingsDialog__uset_bounds(this, l_bounds);
        jr_tpop(jfm);
        GDSettingsDialog__uset_buttons(this, l_buttons);
        jr_tpop(jfm);
    return 0;
}
GDSettingsDialog__new_9 :: proc(p_pause: i64, p_freeze: i64, p_save: i64, p_closeOnEscape: i64, p_title: i64, p_storage: i64, p_resetLabel: i64, p_bounds: i64, p_buttons: i64) -> i64 {
    if GDSettingsDialog__sinit != 1 { GDSettingsDialog__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDSettingsDialog, jsize_GDSettingsDialog);
    GDSettingsDialog__init_9(this, p_pause, p_freeze, p_save, p_closeOnEscape, p_title, p_storage, p_resetLabel, p_bounds, p_buttons);
    if jexc != 0 { return 0; }
    return this;
}
GDSettingsDialog__m_add_4 :: proc(this: i64, p_state: i64, p_item: i64, p_caption: i64, p_category: i64) -> i64 {
    l_state: i64 = p_state;
    l_item: i64 = p_item;
    l_caption: i64 = p_caption;
    l_category: i64 = p_category;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_1 := jr_own(GDSettingsDialog__uget_rows(this)); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jiterator_1 := jr_own(jm_iterator_0(jiterable_1)); defer jr_ldrop(&jiterator_1); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_1), jfm) != 0 {
                l_row: i64 = jr_own(jm_next_0(jiterator_1)); defer jr_ldrop(&l_row); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_equals_1(jgetf_id(jgetf_item(l_row)), (jx(jgetf_id(l_item)) or_break jbody))) or_break jbody)), jfm) {
                { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        l_shared: i64 = jr_own(jm_register_3((jx(jgetf_dialogs(l_state)) or_break jbody), l_state, this, l_item)); defer jr_ldrop(&l_shared);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(GDSettingsDialog__uget_rows(this), (jx(Row__new_3(l_shared, l_caption, l_category)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_contains_1(GDSettingsDialog__uget_categories(this), l_category)) or_break jbody))), jfm) {
            jm_add_1(GDSettingsDialog__uget_categories(this), l_category);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDSettingsDialog__m_slider_9 :: proc(this: i64, p_state: i64, p_id: i64, p_label: i64, p_low: i64, p_high: i64, p_initial: i64, p_step: i64, p_suffix: i64, p_group: i64) -> i64 {
    l_state: i64 = p_state;
    l_id: i64 = p_id;
    l_label: i64 = p_label;
    l_low: i64 = p_low;
    l_high: i64 = p_high;
    l_initial: i64 = p_initial;
    l_step: i64 = p_step;
    l_suffix: i64 = p_suffix;
    l_group: i64 = p_group;
    jfm := jr_enter();
    jbody: {
        jm_add_4(this, l_state, (jx(Item__new_8(GDSettingsDialog__sget_SLIDER(), l_id, l_low, l_high, l_step, l_initial, jr_newArrayR(0), l_suffix)) or_break jbody), l_label, l_group);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSettingsDialog__m_toggle_5 :: proc(this: i64, p_state: i64, p_id: i64, p_label: i64, p_on: i64, p_group: i64) -> i64 {
    l_state: i64 = p_state;
    l_id: i64 = p_id;
    l_label: i64 = p_label;
    l_on: i64 = p_on;
    l_group: i64 = p_group;
    jfm := jr_enter();
    jbody: {
        jm_add_4(this, l_state, (jx(Item__new_8(GDSettingsDialog__sget_TOGGLE(), l_id, jd(0.0), jd(1.0), jd(1.0), jl2d((1 if jt(l_on) else 0)), jr_newArrayR(0), jr_str(""))) or_break jbody), l_label, l_group);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSettingsDialog__m_choice_6 :: proc(this: i64, p_state: i64, p_id: i64, p_label: i64, p_values: i64, p_initial: i64, p_group: i64) -> i64 {
    l_state: i64 = p_state;
    l_id: i64 = p_id;
    l_label: i64 = p_label;
    l_values: i64 = p_values;
    l_initial: i64 = p_initial;
    l_group: i64 = p_group;
    jfm := jr_enter();
    jbody: {
        l_options: i64 = jr_own(jm_split_1(l_values, jr_str(","))); defer jr_ldrop(&l_options);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_4(this, l_state, (jx(Item__new_8(GDSettingsDialog__sget_CHOICE(), l_id, jd(0.0), jl2d(ji((jx(jr_alen(l_options)) or_break jbody) - 1)), jd(1.0), jl2d(l_initial), l_options, jr_str(""))) or_break jbody), l_label, l_group);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSettingsDialog__m_describe_2 :: proc(this: i64, p_id: i64, p_text: i64) -> i64 {
    l_id: i64 = p_id;
    l_text: i64 = p_text;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_2 := jr_own(GDSettingsDialog__uget_rows(this)); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
            jiterator_2 := jr_own(jm_iterator_0(jiterable_2)); defer jr_ldrop(&jiterator_2); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_2), jfm) != 0 {
                l_row: i64 = jr_own(jm_next_0(jiterator_2)); defer jr_ldrop(&l_row); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_equals_1((jx(jgetf_id(jgetf_item(l_row))) or_break jbody), l_id)) or_break jbody)), jfm) {
                jsetf_description(l_row, l_text);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSettingsDialog__m_reset_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        jm_clear_0(GDSettingsDialog__uget_rows(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDSettingsDialog__uget_categories(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDSettingsDialog__uset_lastInput(this, (-1));
        jr_tpop(jfm);
        GDSettingsDialog__uset_closed(this, (-1));
        jr_tpop(jfm);
        GDSettingsDialog__uset_moved(this, (-1));
        jr_tpop(jfm);
        GDSettingsDialog__uset_changed(this, (-1));
        jr_tpop(jfm);
        GDSettingsDialog__uset_clicked(this, jr_str(""));
        jr_tpop(jfm);
        jm_setVisible_1(l_layer, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDSettingsDialog__m_open_2 :: proc(this: i64, p_state: i64, p_layer: i64) -> i64 {
    l_state: i64 = jr_own(p_state); defer jr_ldrop(&l_state);
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot((jx(jm_isVisible_0(l_layer)) or_break jbody))) && jt(GDSettingsDialog__uget_freeze(this)))), jfm) {
            GDSettingsDialog__uset_previousScale(this, (jx(jgetf_timeScale(l_state)) or_break jbody));
            jr_tpop(jfm);
            jsetf_timeScale(l_state, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jnot(GDSettingsDialog__uget_pause(this))), jfm) {
            jsetf_active((jx(jgetf_dialogs(l_state)) or_break jbody), GDSettingsDialog__uget_storage(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDSettingsDialog__uset_page(this, 0);
        jr_tpop(jfm);
        GDSettingsDialog__uset_selection(this, 0);
        jr_tpop(jfm);
        GDSettingsDialog__uset_first(this, 0);
        jr_tpop(jfm);
        GDSettingsDialog__uset_lastInput(this, (jx(jm_frameIndex_0(l_state)) or_break jbody));
        jr_tpop(jfm);
        GDSettingsDialog__uset_closed(this, (-1));
        jr_tpop(jfm);
        GDSettingsDialog__uset_clicked(this, jr_str(""));
        jr_tpop(jfm);
        jm_setVisible_1(l_layer, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSettingsDialog__m_close_2 :: proc(this: i64, p_state: i64, p_layer: i64) -> i64 {
    l_state: i64 = jr_own(p_state); defer jr_ldrop(&l_state);
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(GDSettingsDialog__uget_freeze(this)), jfm) {
            jsetf_timeScale(l_state, GDSettingsDialog__uget_previousScale(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDSettingsDialog__uset_closed(this, (jx(jm_frameIndex_0(l_state)) or_break jbody));
        jr_tpop(jfm);
        jm_setVisible_1(l_layer, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSettingsDialog__m_page_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDSettingsDialog__uget_page(this), jfm); }
    return 0;
}
GDSettingsDialog__m_rowCount_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_size_0(GDSettingsDialog__uget_rows(this)), jfm); }
    return 0;
}
GDSettingsDialog__m_wasClosed_1 :: proc(this: i64, p_frame: i64) -> i64 {
    l_frame: i64 = p_frame;
    jfm := jr_enter();
        { return jr_tv(jb(GDSettingsDialog__uget_closed(this) == l_frame), jfm); }
    return 0;
}
GDSettingsDialog__m_moved_1 :: proc(this: i64, p_frame: i64) -> i64 {
    l_frame: i64 = p_frame;
    jfm := jr_enter();
        { return jr_tv(jb(GDSettingsDialog__uget_moved(this) == l_frame), jfm); }
    return 0;
}
GDSettingsDialog__m_changed_1 :: proc(this: i64, p_frame: i64) -> i64 {
    l_frame: i64 = p_frame;
    jfm := jr_enter();
        { return jr_tv(jb(GDSettingsDialog__uget_changed(this) == l_frame), jfm); }
    return 0;
}
GDSettingsDialog__m_clicked_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jnot((jx(jm_isEmpty_0(l_name)) or_break jbody))) && jt(jm_equalsIgnoreCase_1(GDSettingsDialog__uget_clicked(this), l_name))), jfm); }
    }
    return 0;
}
GDSettingsDialog__m_count_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(GDSettingsDialog__uget_pause(this)), jfm) {
            { return jr_tv(jr_alen(GDSettingsDialog__uget_buttons(this)), jfm); }
        }
        if jr_tv(jt((jx(jm_isEmpty_0(GDSettingsDialog__uget_categories(this))) or_break jbody)), jfm) {
            { return 0; }
        }
        l_count: i64 = 0;
        l_category: i64 = jr_own(jm_get_1(GDSettingsDialog__uget_categories(this), GDSettingsDialog__uget_page(this))); defer jr_ldrop(&l_category);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_3 := jr_own(GDSettingsDialog__uget_rows(this)); defer jr_ldrop(&jiterable_3); jr_tpop(jfm);
            jiterator_3 := jr_own(jm_iterator_0(jiterable_3)); defer jr_ldrop(&jiterator_3); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_3), jfm) != 0 {
                l_row: i64 = jr_own(jm_next_0(jiterator_3)); defer jr_ldrop(&l_row); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_equals_1((jx(jgetf_category(l_row)) or_break jbody), l_category)) or_break jbody)), jfm) {
                l_count = ji(l_count + 1);
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(l_count, jfm); }
    }
    return 0;
}
GDSettingsDialog__m_row_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        l_category: i64 = jr_own(jm_get_1(GDSettingsDialog__uget_categories(this), GDSettingsDialog__uget_page(this))); defer jr_ldrop(&l_category);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_current: i64 = 0;
        if true {
            jiterable_4 := jr_own(GDSettingsDialog__uget_rows(this)); defer jr_ldrop(&jiterable_4); jr_tpop(jfm);
            jiterator_4 := jr_own(jm_iterator_0(jiterable_4)); defer jr_ldrop(&jiterator_4); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_4), jfm) != 0 {
                l_row: i64 = jr_own(jm_next_0(jiterator_4)); defer jr_ldrop(&l_row); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb(jt((jx(jm_equals_1((jx(jgetf_category(l_row)) or_break jbody), l_category)) or_break jbody)) && jt(jb(jr_postinc(&l_current) == l_index)))), jfm) {
                { return jr_ret(l_row, jfm); }
            }
            }
        }
        if jexc != 0 { return 0; }
        jthrow(IndexOutOfBoundsException__new_1(jr_concat(jr_str("Settings row "), jr_strOfLong(l_index))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSettingsDialog__m_capacity_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        if jr_tv(jt(GDSettingsDialog__uget_pause(this)), jfm) {
            { return jr_tv(jr_alen(GDSettingsDialog__uget_buttons(this)), jfm); }
        }
        { return jr_tv(jr_lmax(1, jidiv((ji(jr_aget(GDSettingsDialog__uget_bounds(this), 22) + jr_aget(GDSettingsDialog__uget_bounds(this), 2))), (ji(jr_aget(GDSettingsDialog__uget_bounds(this), 6) + jr_aget(GDSettingsDialog__uget_bounds(this), 2))))), jfm); }
    return 0;
}
GDSettingsDialog__m_top_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
        { return jr_tv(ji(jr_aget(GDSettingsDialog__uget_bounds(this), 4) + ji((ji(l_index - GDSettingsDialog__uget_first(this))) * (ji(jr_aget(GDSettingsDialog__uget_bounds(this), 6) + jr_aget(GDSettingsDialog__uget_bounds(this), 2))))), jfm); }
    return 0;
}
GDSettingsDialog__s_contains_4 :: proc(p_bounds: i64, p_offset: i64, p_x: i64, p_y: i64) -> i64 {
    if GDSettingsDialog__sinit != 1 { GDSettingsDialog__clinit(); if jexc != 0 { return 0; } }
    l_bounds: i64 = p_bounds;
    l_offset: i64 = p_offset;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        { return jr_tv(jb(jt(jb(jt(jb(jt(jb(l_x >= jr_aget(l_bounds, l_offset))) && jt(jb(l_y >= jr_aget(l_bounds, ji(l_offset + 1)))))) && jt(jb(l_x < ji(jr_aget(l_bounds, l_offset) + jr_aget(l_bounds, ji(l_offset + 2))))))) && jt(jb(l_y < ji(jr_aget(l_bounds, ji(l_offset + 1)) + jr_aget(l_bounds, ji(l_offset + 3)))))), jfm); }
    return 0;
}
GDSettingsDialog__m_adjust_3 :: proc(this: i64, p_state: i64, p_item: i64, p_desired: i64) -> i64 {
    l_state: i64 = p_state;
    l_item: i64 = p_item;
    l_desired: i64 = p_desired;
    jfm := jr_enter();
    jbody: {
        l_previous: i64 = jgetf_value(l_item);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_assign_1(l_item, l_desired);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jf(l_previous) != jf((jx(jgetf_value(l_item)) or_break jbody)))), jfm) {
            GDSettingsDialog__uset_changed(this, (jx(jm_frameIndex_0(l_state)) or_break jbody));
            jr_tpop(jfm);
            jm_write_3((jx(jgetf_dialogs(l_state)) or_break jbody), l_state, this, l_item);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDSettingsDialog__m_select_2 :: proc(this: i64, p_state: i64, p_index: i64) -> i64 {
    l_state: i64 = p_state;
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDSettingsDialog__uget_selection(this) != l_index)), jfm) {
            GDSettingsDialog__uset_moved(this, (jx(jm_frameIndex_0(l_state)) or_break jbody));
            jr_tpop(jfm);
        }
        GDSettingsDialog__uset_selection(this, l_index);
        jr_tpop(jfm);
        GDSettingsDialog__uset_first(this, jr_lmax(0, jr_lmin(GDSettingsDialog__uget_first(this), l_index)));
        jr_tpop(jfm);
        if jr_tv(jt(jb(l_index >= ji(GDSettingsDialog__uget_first(this) + (jx(jm_capacity_0(this)) or_break jbody)))), jfm) {
            GDSettingsDialog__uset_first(this, ji(ji(l_index - (jx(jm_capacity_0(this)) or_break jbody)) + 1));
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDSettingsDialog__m_input_2 :: proc(this: i64, p_state: i64, p_layer: i64) -> i64 {
    l_state: i64 = p_state;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        l_frame: i64 = jm_frameIndex_0(l_state);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(GDSettingsDialog__uget_lastInput(this) == l_frame)), jfm) {
            { return 0; }
        }
        GDSettingsDialog__uset_lastInput(this, l_frame);
        jr_tpop(jfm);
        GDSettingsDialog__uset_clicked(this, jr_str(""));
        jr_tpop(jfm);
        if jr_tv(jt(jnot((jx(jm_isVisible_0(l_layer)) or_break jbody))), jfm) {
            { return 0; }
        }
        l_px: i64 = jm_dialogCoordinate_2(l_state, l_layer, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_py: i64 = jm_dialogCoordinate_2(l_state, l_layer, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jb(jt(GDSettingsDialog__uget_closeOnEscape(this)) && jt((jx(jm_justPressed_1(l_state, jr_str("Escape"))) or_break jbody))))) || jt((jb(jt(jnot(GDSettingsDialog__uget_pause(this))) && jt((jx(GDSettingsDialog__s_contains_4(GDSettingsDialog__uget_bounds(this), 11, l_px, l_py)) or_break jbody))))))), jfm) {
            jm_close_2(this, l_state, l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        if jr_tv(jt(jnot(GDSettingsDialog__uget_pause(this))), jfm) {
            if jr_tv(jt((jx(GDSettingsDialog__s_contains_4(GDSettingsDialog__uget_bounds(this), 15, l_px, l_py)) or_break jbody)), jfm) {
                if true {
                    jiterable_5 := jr_own(GDSettingsDialog__uget_rows(this)); defer jr_ldrop(&jiterable_5); jr_tpop(jfm);
                    jiterator_5 := jr_own(jm_iterator_0(jiterable_5)); defer jr_ldrop(&jiterator_5); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_5), jfm) != 0 {
                        l_row: i64 = jr_own(jm_next_0(jiterator_5)); defer jr_ldrop(&l_row); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    jm_adjust_3(this, l_state, jgetf_item(l_row), (jx(jgetf_initial(jgetf_item(l_row))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
                { return 0; }
            }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb((jx(jm_size_0(GDSettingsDialog__uget_categories(this))) or_break jbody) > 1)) && jt(jb(l_py >= (jx(jr_aget(GDSettingsDialog__uget_bounds(this), 8)) or_break jbody))))) && jt(jb(l_py < ji(jr_aget(GDSettingsDialog__uget_bounds(this), 8) + (jx(jr_aget(GDSettingsDialog__uget_bounds(this), 10)) or_break jbody)))))) && jt(jb(l_px >= (jx(jr_aget(GDSettingsDialog__uget_bounds(this), 7)) or_break jbody))))), jfm) {
                l_requested: i64 = jidiv((ji(l_px - jr_aget(GDSettingsDialog__uget_bounds(this), 7))), (ji(jr_aget(GDSettingsDialog__uget_bounds(this), 9) + jr_aget(GDSettingsDialog__uget_bounds(this), 2))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(l_requested < (jx(jm_size_0(GDSettingsDialog__uget_categories(this))) or_break jbody))) && jt(jb(l_requested != GDSettingsDialog__uget_page(this))))), jfm) {
                    GDSettingsDialog__uset_page(this, l_requested);
                    jr_tpop(jfm);
                    GDSettingsDialog__uset_first(this, 0);
                    jr_tpop(jfm);
                    GDSettingsDialog__uset_selection(this, 0);
                    jr_tpop(jfm);
                    GDSettingsDialog__uset_moved(this, l_frame);
                    jr_tpop(jfm);
                }
                { return 0; }
            }
        }
        l_count: i64 = jm_count_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_count == 0)), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jt((jx(jm_justPressed_1(l_state, jr_str("Up"))) or_break jbody)) || jt((jx(jm_justPressed_1(l_state, jr_str("w"))) or_break jbody)))), jfm) {
            jm_select_2(this, l_state, (jx(jirem((ji(ji(GDSettingsDialog__uget_selection(this) + l_count) - 1)), l_count)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt((jx(jm_justPressed_1(l_state, jr_str("Down"))) or_break jbody)) || jt((jx(jm_justPressed_1(l_state, jr_str("s"))) or_break jbody)))), jfm) {
            jm_select_2(this, l_state, (jx(jirem((ji(GDSettingsDialog__uget_selection(this) + 1)), l_count)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_left: i64 = jr_aget(GDSettingsDialog__uget_bounds(this), 3);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_width: i64 = jr_aget(GDSettingsDialog__uget_bounds(this), 5);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_hit: i64 = 0;
        if jr_tv(jt(jb(jt(jb(l_px >= l_left)) && jt(jb(l_px < ji(l_left + l_width))))), jfm) {
            if true {
                l_i: i64 = GDSettingsDialog__uget_first(this); jr_tpop(jfm);
                jfirst_6 := true;
                for {
                    if !jfirst_6 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_6 = false;
                    if !jr_tv(jt(jb(l_i < jr_lmin(l_count, ji(GDSettingsDialog__uget_first(this) + (jx(jm_capacity_0(this)) or_break jbody))))), jfm) { break; }
                if jr_tv(jt(jb(jt(jb(l_py >= (jx(jm_top_1(this, l_i)) or_break jbody))) && jt(jb(l_py < ji(jm_top_1(this, l_i) + (jx(jr_aget(GDSettingsDialog__uget_bounds(this), 6)) or_break jbody)))))), jfm) {
                    jm_select_2(this, l_state, l_i);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_hit = 1;
                    jr_tpop(jfm);
                    { break; }
                }
                }
            }
        }
        l_confirm: i64 = jb(jt((jx(jm_justPressed_1(l_state, jr_str("Return"))) or_break jbody)) || jt(jm_justPressed_1(l_state, jr_str("Space"))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(GDSettingsDialog__uget_pause(this)), jfm) {
            if jr_tv(jt(jb(jt(l_hit) || jt(l_confirm))), jfm) {
                GDSettingsDialog__uset_clicked(this, (jx(jr_aget(GDSettingsDialog__uget_buttons(this), GDSettingsDialog__uget_selection(this))) or_break jbody));
                jr_tpop(jfm);
                jm_close_2(this, l_state, l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 0; }
        }
        l_previous: i64 = jb(jt((jx(jm_justPressed_1(l_state, jr_str("Left"))) or_break jbody)) || jt(jm_justPressed_1(l_state, jr_str("a"))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_next: i64 = jb(jt((jx(jm_justPressed_1(l_state, jr_str("Right"))) or_break jbody)) || jt(jm_justPressed_1(l_state, jr_str("d"))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jnot(l_hit)) && jt(jnot(l_previous)))) && jt(jnot(l_next)))) && jt(jnot(l_confirm)))), jfm) {
            { return 0; }
        }
        l_item: i64 = jr_own(jgetf_item(jm_row_1(this, GDSettingsDialog__uget_selection(this)))); defer jr_ldrop(&l_item);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jgetf_kind(l_item)) or_break jbody) == GDSettingsDialog__sget_TOGGLE())), jfm) {
            jm_adjust_3(this, l_state, l_item, jl2d((0 if jt(jb(jf((jx(jgetf_value(l_item)) or_break jbody)) >= jf(jd(0.5)))) else 1)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(jb((jx(jgetf_kind(l_item)) or_break jbody) == GDSettingsDialog__sget_CHOICE())), jfm) {
            l_step: i64 = ((-1) if jt(jb(jt(l_previous) || jt(jb(jt(l_hit) && jt(jb(l_px < ji(l_left + jidiv(ji(l_width * 3), 5)))))))) else 1);
            jr_tpop(jfm);
            l_size: i64 = jr_alen(jgetf_choices(l_item));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_size > 0)), jfm) {
                jm_adjust_3(this, l_state, l_item, (jx(jl2d(jirem((ji(ji(jr_d2i(jgetf_value(l_item)) + l_size) + l_step)), l_size))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else if jr_tv(jt(l_hit), jfm) {
            l_sliderLeft: i64 = ji(l_left + jidiv(l_width, 2));
            jr_tpop(jfm);
            l_fraction: i64 = jd(jf(jl2d((ji(l_px - l_sliderLeft)))) / jf(jl2d(jr_lmax(1, ji(jidiv(l_width, 2) - 100)))));
            jr_tpop(jfm);
            jm_adjust_3(this, l_state, l_item, jd(jf(jgetf_low(l_item)) + jf(jd(jf((jd(jf(jgetf_high(l_item)) - jf((jx(jgetf_low(l_item)) or_break jbody))))) * jf(jr_dmax(jd(0.0), jr_dmin(jd(1.0), l_fraction)))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(jnot(l_confirm)), jfm) {
            jm_adjust_3(this, l_state, l_item, jd(jf(jgetf_value(l_item)) + jf(((jd(-jf((jx(jgetf_step(l_item)) or_break jbody))) if jt(l_previous) else (jx(jgetf_step(l_item)) or_break jbody))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDSettingsDialog__s_box_6 :: proc(p_g: i64, p_left: i64, p_top: i64, p_w: i64, p_h: i64, p_color: i64) -> i64 {
    if GDSettingsDialog__sinit != 1 { GDSettingsDialog__clinit(); if jexc != 0 { return 0; } }
    l_g: i64 = p_g;
    l_left: i64 = p_left;
    l_top: i64 = p_top;
    l_w: i64 = p_w;
    l_h: i64 = p_h;
    l_color: i64 = p_color;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(l_w <= 0)) || jt(jb(l_h <= 0)))), jfm) {
            { return 0; }
        }
        jm_setColor_1(l_g, (ji(0xff000000) | l_color));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_w < 12)) || jt(jb(l_h < 12)))), jfm) {
            jm_fillRect_4(l_g, l_left, l_top, l_w, l_h);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        jm_fillRect_4(l_g, l_left, ji(l_top + 4), l_w, ji(l_h - 8));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_fillRect_4(l_g, ji(l_left + 1), ji(l_top + 2), ji(l_w - 2), 2);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_fillRect_4(l_g, ji(l_left + 1), ji(ji(l_top + l_h) - 4), ji(l_w - 2), 2);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_fillRect_4(l_g, ji(l_left + 2), ji(l_top + 1), ji(l_w - 4), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_fillRect_4(l_g, ji(l_left + 2), ji(ji(l_top + l_h) - 2), ji(l_w - 4), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_fillRect_4(l_g, ji(l_left + 4), l_top, ji(l_w - 8), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_fillRect_4(l_g, ji(l_left + 4), ji(ji(l_top + l_h) - 1), ji(l_w - 8), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDSettingsDialog__s_text_5 :: proc(p_g: i64, p_label: i64, p_left: i64, p_middle: i64, p_color: i64) -> i64 {
    if GDSettingsDialog__sinit != 1 { GDSettingsDialog__clinit(); if jexc != 0 { return 0; } }
    l_g: i64 = p_g;
    l_label: i64 = p_label;
    l_left: i64 = p_left;
    l_middle: i64 = p_middle;
    l_color: i64 = p_color;
    jfm := jr_enter();
    jbody: {
        jm_setColor_1(l_g, (ji(0xff000000) | l_color));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_drawString_4(l_g, l_label, l_left, ji(l_middle - jidiv((jx(jm_getHeight_0((jx(jm_getFont_0(l_g)) or_break jbody))) or_break jbody), 2)), (Graphics__sget_TOP() | Graphics__sget_LEFT()));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSettingsDialog__s_center_4 :: proc(p_g: i64, p_label: i64, p_x: i64, p_middle: i64) -> i64 {
    if GDSettingsDialog__sinit != 1 { GDSettingsDialog__clinit(); if jexc != 0 { return 0; } }
    l_g: i64 = p_g;
    l_label: i64 = p_label;
    l_x: i64 = p_x;
    l_middle: i64 = p_middle;
    jfm := jr_enter();
    jbody: {
        GDSettingsDialog__s_text_5(l_g, l_label, ji(l_x - jidiv((jx(jm_stringWidth_1((jx(jm_getFont_0(l_g)) or_break jbody), l_label)) or_break jbody), 2)), l_middle, 0xffffff);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSettingsDialog__m_paint_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        l_original: i64 = jr_own(jm_getFont_0(l_graphics)); defer jr_ldrop(&l_original);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_color: i64 = jm_getColor_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_width: i64 = jr_aget(GDSettingsDialog__uget_bounds(this), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = jr_aget(GDSettingsDialog__uget_bounds(this), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_accent: i64 = (0x9959ba if jt(GDSettingsDialog__uget_pause(this)) else 0x316eaf);
        jr_tpop(jfm);
        jfin_7: {
        jtry_7: {
            GDSettingsDialog__s_box_6(l_graphics, ji(l_x + 16), ji(l_y + 16), ji(l_width - 32), ji(l_height - 32), 0x172640);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            jm_setFont_1(l_graphics, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), 30)) or_break jtry_7));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            GDSettingsDialog__s_center_4(l_graphics, GDSettingsDialog__uget_title(this), ji(l_x + jidiv(l_width, 2)), ji(l_y + 58));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            jm_setFont_1(l_graphics, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), 22)) or_break jtry_7));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            if jr_tv(jt(jnot(GDSettingsDialog__uget_pause(this))), jfm) {
                GDSettingsDialog__s_box_6(l_graphics, ji(l_x + jr_aget(GDSettingsDialog__uget_bounds(this), 11)), ji(l_y + jr_aget(GDSettingsDialog__uget_bounds(this), 12)), jr_aget(GDSettingsDialog__uget_bounds(this), 13), (jx(jr_aget(GDSettingsDialog__uget_bounds(this), 14)) or_break jtry_7), 0x953a64);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                GDSettingsDialog__s_center_4(l_graphics, jr_str("X"), ji(ji(l_x + jr_aget(GDSettingsDialog__uget_bounds(this), 11)) + jidiv(jr_aget(GDSettingsDialog__uget_bounds(this), 13), 2)), ji(ji(l_y + jr_aget(GDSettingsDialog__uget_bounds(this), 12)) + jidiv((jx(jr_aget(GDSettingsDialog__uget_bounds(this), 14)) or_break jtry_7), 2)));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                if jr_tv(jt(jb((jx(jm_size_0(GDSettingsDialog__uget_categories(this))) or_break jtry_7) > 1)), jfm) {
                    if true {
                        l_i: i64 = 0; jr_tpop(jfm);
                        jfirst_9 := true;
                        for {
                            if !jfirst_9 {
                                l_i = ji(l_i + 1); jr_tpop(jfm);
                            }
                            jfirst_9 = false;
                            if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDSettingsDialog__uget_categories(this))) or_break jtry_7))), jfm) { break; }
                        l_left: i64 = ji(ji(l_x + jr_aget(GDSettingsDialog__uget_bounds(this), 7)) + ji(l_i * (ji(jr_aget(GDSettingsDialog__uget_bounds(this), 9) + jr_aget(GDSettingsDialog__uget_bounds(this), 2)))));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_7; }
                        GDSettingsDialog__s_box_6(l_graphics, l_left, ji(l_y + jr_aget(GDSettingsDialog__uget_bounds(this), 8)), jr_aget(GDSettingsDialog__uget_bounds(this), 9), (jx(jr_aget(GDSettingsDialog__uget_bounds(this), 10)) or_break jtry_7), (l_accent if jt(jb(l_i == GDSettingsDialog__uget_page(this))) else 0x324763));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_7; }
                        GDSettingsDialog__s_center_4(l_graphics, jm_get_1(GDSettingsDialog__uget_categories(this), l_i), ji(l_left + jidiv(jr_aget(GDSettingsDialog__uget_bounds(this), 9), 2)), ji(ji(l_y + jr_aget(GDSettingsDialog__uget_bounds(this), 8)) + jidiv((jx(jr_aget(GDSettingsDialog__uget_bounds(this), 10)) or_break jtry_7), 2)));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_7; }
                        }
                    }
                }
                GDSettingsDialog__s_box_6(l_graphics, ji(l_x + jr_aget(GDSettingsDialog__uget_bounds(this), 15)), ji(l_y + jr_aget(GDSettingsDialog__uget_bounds(this), 16)), jr_aget(GDSettingsDialog__uget_bounds(this), 17), (jx(jr_aget(GDSettingsDialog__uget_bounds(this), 18)) or_break jtry_7), 0x804666);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                GDSettingsDialog__s_center_4(l_graphics, GDSettingsDialog__uget_resetLabel(this), ji(ji(l_x + jr_aget(GDSettingsDialog__uget_bounds(this), 15)) + jidiv(jr_aget(GDSettingsDialog__uget_bounds(this), 17), 2)), ji(ji(l_y + jr_aget(GDSettingsDialog__uget_bounds(this), 16)) + jidiv((jx(jr_aget(GDSettingsDialog__uget_bounds(this), 18)) or_break jtry_7), 2)));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                if jr_tv(jt(jb(jt(jb(jt(jb((jx(jm_count_0(this)) or_break jtry_7) > 0)) && jt(jnot((jx(jm_isEmpty_0((jx(jgetf_description(jm_row_1(this, GDSettingsDialog__uget_selection(this)))) or_break jtry_7))) or_break jtry_7))))) && jt(jb(l_width > 700)))), jfm) {
                    jm_setFont_1(l_graphics, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_PLAIN(), 18)) or_break jtry_7));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_7; }
                    GDSettingsDialog__s_text_5(l_graphics, jgetf_description(jm_row_1(this, GDSettingsDialog__uget_selection(this))), ji(ji(ji(l_x + jr_aget(GDSettingsDialog__uget_bounds(this), 15)) + jr_aget(GDSettingsDialog__uget_bounds(this), 17)) + 14), ji(ji(l_y + jr_aget(GDSettingsDialog__uget_bounds(this), 16)) + jidiv((jx(jr_aget(GDSettingsDialog__uget_bounds(this), 18)) or_break jtry_7), 2)), 0xbbcde4);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_7; }
                    jm_setFont_1(l_graphics, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), 22)) or_break jtry_7));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_7; }
                }
            }
            l_left: i64 = ji(l_x + jr_aget(GDSettingsDialog__uget_bounds(this), 3));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            l_w: i64 = jr_aget(GDSettingsDialog__uget_bounds(this), 5);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            l_h: i64 = jr_aget(GDSettingsDialog__uget_bounds(this), 6);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            if true {
                l_i: i64 = GDSettingsDialog__uget_first(this); jr_tpop(jfm);
                jfirst_10 := true;
                for {
                    if !jfirst_10 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_10 = false;
                    if !jr_tv(jt(jb(l_i < jr_lmin((jx(jm_count_0(this)) or_break jtry_7), ji(GDSettingsDialog__uget_first(this) + (jx(jm_capacity_0(this)) or_break jtry_7))))), jfm) { break; }
                l_top: i64 = ji(l_y + jm_top_1(this, l_i));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                l_middle: i64 = ji(l_top + jidiv(l_h, 2));
                jr_tpop(jfm);
                GDSettingsDialog__s_box_6(l_graphics, l_left, l_top, l_w, l_h, (l_accent if jt(jb(l_i == GDSettingsDialog__uget_selection(this))) else 0x2a415e));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                if jr_tv(jt(GDSettingsDialog__uget_pause(this)), jfm) {
                    GDSettingsDialog__s_center_4(l_graphics, (jx(jr_aget(GDSettingsDialog__uget_buttons(this), l_i)) or_break jtry_7), ji(l_left + jidiv(l_w, 2)), l_middle);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_7; }
                } else {
                    l_row: i64 = jr_own(jm_row_1(this, l_i)); defer jr_ldrop(&l_row);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_7; }
                    l_item: i64 = jr_own(jgetf_item(l_row)); defer jr_ldrop(&l_item);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_7; }
                    GDSettingsDialog__s_text_5(l_graphics, (jx(jgetf_caption(l_row)) or_break jtry_7), ji(l_left + 16), l_middle, 0xffffff);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_7; }
                    if jr_tv(jt(jb((jx(jgetf_kind(l_item)) or_break jtry_7) == GDSettingsDialog__sget_SLIDER())), jfm) {
                        l_track: i64 = ji(l_left + jidiv(l_w, 2));
                        jr_tpop(jfm);
                        l_range: i64 = ji(jidiv(l_w, 2) - 100);
                        jr_tpop(jfm);
                        l_fill: i64 = ji(Math__s_round_1(jd(jf(jd(jf(jl2d(l_range)) * jf((jd(jf(jgetf_value(l_item)) - jf(jgetf_low(l_item))))))) / jf(jr_dmax(jd(0.000001), jd(jf(jgetf_high(l_item)) - jf(jgetf_low(l_item))))))));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_7; }
                        GDSettingsDialog__s_box_6(l_graphics, l_track, ji(l_middle - 4), l_range, 8, 0x101c2b);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_7; }
                        if jr_tv(jt(jb(l_fill > 0)), jfm) {
                            GDSettingsDialog__s_box_6(l_graphics, l_track, ji(l_middle - 4), l_fill, 8, 0x88d9ed);
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_7; }
                        }
                        jm_setColor_1(l_graphics, ji(0xffffffff));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_7; }
                        jm_fillArc_6(l_graphics, ji(ji(l_track + l_fill) - 8), ji(l_middle - 8), 16, 16, 0, 360);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_7; }
                        GDSettingsDialog__s_center_4(l_graphics, (jx(jm_label_0(l_item)) or_break jtry_7), ji(ji(l_left + l_w) - 51), l_middle);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_7; }
                    } else if jr_tv(jt(jb((jx(jgetf_kind(l_item)) or_break jtry_7) == GDSettingsDialog__sget_TOGGLE())), jfm) {
                        GDSettingsDialog__s_box_6(l_graphics, ji(ji(l_left + l_w) - 108), ji(l_top + 14), 90, ji(l_h - 28), (0x267958 if jt(jb(jf((jx(jgetf_value(l_item)) or_break jtry_7)) >= jf(jd(0.5)))) else 0x536079));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_7; }
                        GDSettingsDialog__s_center_4(l_graphics, (jx(jm_label_0(l_item)) or_break jtry_7), ji(ji(l_left + l_w) - 63), l_middle);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_7; }
                    } else {
                        GDSettingsDialog__s_center_4(l_graphics, jr_concat(jr_concat(jr_str("<  "), (jx(jm_label_0(l_item)) or_break jtry_7)), jr_str("  >")), ji(l_left + jidiv(ji(3 * l_w), 4)), l_middle);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_7; }
                    }
                }
                }
            }
        }
        }
        if true {
            jsave_7 := jr_excTake(); defer jr_ldrop(&jsave_7); jr_tpop(jfm);
            jm_setFont_1(l_graphics, l_original);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setColor_1(l_graphics, l_color);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_7; jsave_7 = 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}

// jclass Values extends Object
// jfield Values settings active client
// jref Values settings active client
// jouter Values GDSettingsDialog
// jprivate Values register_3
// jprivate Values write_3
Values__sinit: i64 = 0;
Values__clinit :: proc() -> i64 {
    if Values__sinit != 0 { return jr_classInitAgain(Values__sinit, "org.allbinary.game.canvas.GDSettingsDialog$Values"); }
    Values__sinit = 1;
    Object__clinit();
    if jexc != 0 { Values__sinit = 2; }
    return 0;
}
Values__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Values__uset_settings(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    Values__uset_active(this, jr_str(""));
    jr_tpop(jfm);
    return 0;
}
Values__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Values__initFields(this);
}
Values__new_0 :: proc() -> i64 {
    if Values__sinit != 1 { Values__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Values, jsize_Values);
    Values__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
Values__m_bind_1 :: proc(this: i64, p_client: i64) -> i64 {
    l_client: i64 = p_client;
    jfm := jr_enter();
            Values__uset_client(this, l_client);
            jr_tpop(jfm);
    return 0;
}
Values__m_clear_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
            jm_clear_0(Values__uget_settings(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            Values__uset_active(this, jr_str(""));
            jr_tpop(jfm);
    return 0;
}
Values__m_register_3 :: proc(this: i64, p_state: i64, p_dialog: i64, p_item: i64) -> i64 {
    l_state: i64 = p_state;
    l_dialog: i64 = p_dialog;
    l_item: i64 = p_item;
    jfm := jr_enter();
    jbody: {
            Values__uset_active(this, (jx(jgetf_storage(l_dialog)) or_break jbody));
            jr_tpop(jfm);
            l_key: i64 = jr_own(jr_concat(jr_concat(Values__uget_active(this), jr_str("/")), jgetf_id(l_item))); defer jr_ldrop(&l_key);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_containsKey_1(Values__uget_settings(this), l_key)) or_break jbody)), jfm) {
                { return jr_ret(jm_get_1(Values__uget_settings(this), l_key), jfm); }
            }
            if jr_tv(jt(jb(jt((jx(jgetf_save(l_dialog)) or_break jbody)) && jt(jnot((jx(jm_isEmpty_0(Values__uget_active(this))) or_break jbody))))), jfm) {
                l_record: i64 = jr_own(jm_load_3(l_state, Values__uget_active(this), Values__uget_client(this), 1)); defer jr_ldrop(&l_record);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_has_1(l_record, (jx(jgetf_id(l_item)) or_break jbody))) or_break jbody)), jfm) {
                    l_entry: i64 = jr_own(jm_get_1(l_record, (jx(jgetf_id(l_item)) or_break jbody))); defer jr_ldrop(&l_entry);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_number: i64 = jr_own((jm_get_1((l_entry), jr_str("value")) if jt(jb(jisa(jclass(l_entry), jcid_JSONObject))) else l_entry)); defer jr_ldrop(&l_number);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_assign_1(l_item, (jx(Double__s_parseDouble_1((jx(jm_toString_0(l_number)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
            jm_put_2(Values__uget_settings(this), l_key, l_item);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_ret(l_item, jfm); }
    }
    return 0;
}
Values__m_write_3 :: proc(this: i64, p_state: i64, p_dialog: i64, p_item: i64) -> i64 {
    l_state: i64 = p_state;
    l_dialog: i64 = p_dialog;
    l_item: i64 = p_item;
    jfm := jr_enter();
    jbody: {
            Values__uset_active(this, (jx(jgetf_storage(l_dialog)) or_break jbody));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt((jx(jgetf_save(l_dialog)) or_break jbody)) && jt(jnot((jx(jm_isEmpty_0(Values__uget_active(this))) or_break jbody))))), jfm) {
                jm_storeValue_5(l_state, Values__uget_active(this), jm_load_3(l_state, Values__uget_active(this), Values__uget_client(this), 0), jgetf_id(l_item), (jx(Double__s_valueOf_1(jgetf_value(l_item))) or_break jbody), Values__uget_client(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
    }
    return 0;
}
Values__m_number_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
    jbody: {
            l_key: i64 = jr_own(jr_concat(jr_concat(Values__uget_active(this), jr_str("/")), l_id)); defer jr_ldrop(&l_key);
            jr_tpop(jfm);
            { return jr_tv((jgetf_value(jm_get_1(Values__uget_settings(this), l_key)) if jt((jx(jm_containsKey_1(Values__uget_settings(this), l_key)) or_break jbody)) else jd(0.0)), jfm); }
    }
    return 0;
}
Values__m_label_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
    jbody: {
            l_key: i64 = jr_own(jr_concat(jr_concat(Values__uget_active(this), jr_str("/")), l_id)); defer jr_ldrop(&l_key);
            jr_tpop(jfm);
            { return jr_ret((jm_label_0((jx(jm_get_1(Values__uget_settings(this), l_key)) or_break jbody)) if jt((jx(jm_containsKey_1(Values__uget_settings(this), l_key)) or_break jbody)) else jr_str("")), jfm); }
    }
    return 0;
}

// jclass Item extends Object
// jfield Item kind id low high step initial choices suffix value
// jref Item id choices suffix
// jouter Item GDSettingsDialog
Item__sinit: i64 = 0;
Item__clinit :: proc() -> i64 {
    if Item__sinit != 0 { return jr_classInitAgain(Item__sinit, "org.allbinary.game.canvas.GDSettingsDialog$Item"); }
    Item__sinit = 1;
    Object__clinit();
    if jexc != 0 { Item__sinit = 2; }
    return 0;
}
Item__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Item__init_8 :: proc(this: i64, p_kind: i64, p_id: i64, p_low: i64, p_high: i64, p_step: i64, p_initial: i64, p_choices: i64, p_suffix: i64) -> i64 {
    l_kind: i64 = p_kind;
    l_id: i64 = p_id;
    l_low: i64 = p_low;
    l_high: i64 = p_high;
    l_step: i64 = p_step;
    l_initial: i64 = p_initial;
    l_choices: i64 = p_choices;
    l_suffix: i64 = p_suffix;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Item__initFields(this);
    jfm := jr_enter();
            Item__uset_kind(this, l_kind);
            jr_tpop(jfm);
            Item__uset_id(this, l_id);
            jr_tpop(jfm);
            Item__uset_low(this, l_low);
            jr_tpop(jfm);
            Item__uset_high(this, jr_dmax(l_low, l_high));
            jr_tpop(jfm);
            Item__uset_step(this, (l_step if jt(jb(jf(l_step) > jf(jd(0.0)))) else jd(1.0)));
            jr_tpop(jfm);
            Item__uset_initial(this, l_initial);
            jr_tpop(jfm);
            Item__uset_choices(this, l_choices);
            jr_tpop(jfm);
            Item__uset_suffix(this, l_suffix);
            jr_tpop(jfm);
            jm_assign_1(this, l_initial);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    return 0;
}
Item__new_8 :: proc(p_kind: i64, p_id: i64, p_low: i64, p_high: i64, p_step: i64, p_initial: i64, p_choices: i64, p_suffix: i64) -> i64 {
    if Item__sinit != 1 { Item__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Item, jsize_Item);
    Item__init_8(this, p_kind, p_id, p_low, p_high, p_step, p_initial, p_choices, p_suffix);
    if jexc != 0 { return 0; }
    return this;
}
Item__m_assign_1 :: proc(this: i64, p_requested: i64) -> i64 {
    l_requested: i64 = p_requested;
    jfm := jr_enter();
            l_snapped: i64 = jd(jf(Item__uget_low(this)) + jf(jd(jf(jl2d(Math__s_round_1(jd(jf((jd(jf(l_requested) - jf(Item__uget_low(this))))) / jf(Item__uget_step(this)))))) * jf(Item__uget_step(this)))));
            jr_tpop(jfm);
            Item__uset_value(this, jr_dmax(Item__uget_low(this), jr_dmin(Item__uget_high(this), jd(jf(jl2d(Math__s_round_1(jd(jf(l_snapped) * jf(jd(1000000.0)))))) / jf(jd(1000000.0))))));
            jr_tpop(jfm);
    return 0;
}
Item__m_label_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jb(Item__uget_kind(this) == GDSettingsDialog__sget_TOGGLE())), jfm) {
                { return jr_ret((jr_str("On") if jt(jb(jf(Item__uget_value(this)) >= jf(jd(0.5)))) else jr_str("Off")), jfm); }
            }
            if jr_tv(jt(jb(jt(jb(Item__uget_kind(this) == GDSettingsDialog__sget_CHOICE())) && jt(jb((jx(jr_alen(Item__uget_choices(this))) or_break jbody) > 0)))), jfm) {
                { return jr_ret(jm_trim_0((jx(jr_aget(Item__uget_choices(this), jr_d2i(Item__uget_value(this)))) or_break jbody)), jfm); }
            }
            { return jr_ret(jr_concat(((jr_strOfLong(jr_d2l(Item__uget_value(this))) if jt(jb(jf(Item__uget_value(this)) == jf(jl2d(jr_d2l(Item__uget_value(this)))))) else jr_strOfDouble(Item__uget_value(this)))), Item__uget_suffix(this)), jfm); }
    }
    return 0;
}

// jclass Row extends Object
// jfield Row item caption category description
// jref Row item caption category description
// jouter Row GDSettingsDialog
Row__sinit: i64 = 0;
Row__clinit :: proc() -> i64 {
    if Row__sinit != 0 { return jr_classInitAgain(Row__sinit, "org.allbinary.game.canvas.GDSettingsDialog$Row"); }
    Row__sinit = 1;
    Object__clinit();
    if jexc != 0 { Row__sinit = 2; }
    return 0;
}
Row__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Row__uset_description(this, jr_str(""));
    jr_tpop(jfm);
    return 0;
}
Row__init_3 :: proc(this: i64, p_item: i64, p_caption: i64, p_category: i64) -> i64 {
    l_item: i64 = p_item;
    l_caption: i64 = p_caption;
    l_category: i64 = p_category;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Row__initFields(this);
    jfm := jr_enter();
            Row__uset_item(this, l_item);
            jr_tpop(jfm);
            Row__uset_caption(this, l_caption);
            jr_tpop(jfm);
            Row__uset_category(this, l_category);
            jr_tpop(jfm);
    return 0;
}
Row__new_3 :: proc(p_item: i64, p_caption: i64, p_category: i64) -> i64 {
    if Row__sinit != 1 { Row__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Row, jsize_Row);
    Row__init_3(this, p_item, p_caption, p_category);
    if jexc != 0 { return 0; }
    return this;
}

