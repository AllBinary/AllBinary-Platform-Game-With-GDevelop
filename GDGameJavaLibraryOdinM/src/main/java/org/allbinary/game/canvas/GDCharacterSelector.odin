// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport javax.microedition.lcdui.Font
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDWorldImage

// jclass GDCharacterSelector extends Object
// jfield GDCharacterSelector cards labels bounds animations focused selected lockedChoice selectedFrame lockedFrame inputFrame
// jref GDCharacterSelector cards labels bounds animations selected lockedChoice
// jprivate GDCharacterSelector find_1
// jprivate GDCharacterSelector add_2
// jprivate GDCharacterSelector confirm_2
// jprivate GDCharacterSelector input_2
GDCharacterSelector__sinit: i64 = 0;
GDCharacterSelector__sv_EMPTY: i64 = 0;
GDCharacterSelector__sget_EMPTY :: proc() -> i64 { if GDCharacterSelector__sinit != 1 { GDCharacterSelector__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDCharacterSelector__sv_EMPTY); }
GDCharacterSelector__sset_EMPTY :: proc(v: i64) -> i64 { if GDCharacterSelector__sinit != 1 { GDCharacterSelector__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDCharacterSelector__sv_EMPTY, v); return v; }
GDCharacterSelector__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDCharacterSelector__sv_EMPTY, GDCharacterSelector__new_3(jr_newArrayR(0), jr_newArray(0), jr_newArrayR(0)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDCharacterSelector__clinit :: proc() -> i64 {
    if GDCharacterSelector__sinit != 0 { return jr_classInitAgain(GDCharacterSelector__sinit, "org.allbinary.game.canvas.GDCharacterSelector"); }
    GDCharacterSelector__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDCharacterSelector__sinit = 2; return 0; }
    GDCharacterSelector__sbody();
    if jexc != 0 { GDCharacterSelector__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDCharacterSelector__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDCharacterSelector__uset_cards(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDCharacterSelector__uset_selected(this, jr_str(""));
    jr_tpop(jfm);
    GDCharacterSelector__uset_lockedChoice(this, jr_str(""));
    jr_tpop(jfm);
    GDCharacterSelector__uset_selectedFrame(this, (-1));
    jr_tpop(jfm);
    GDCharacterSelector__uset_lockedFrame(this, (-1));
    jr_tpop(jfm);
    GDCharacterSelector__uset_inputFrame(this, (-1));
    jr_tpop(jfm);
    return 0;
}
GDCharacterSelector__init_3 :: proc(this: i64, p_labels: i64, p_bounds: i64, p_animations: i64) -> i64 {
    l_labels: i64 = p_labels;
    l_bounds: i64 = p_bounds;
    l_animations: i64 = p_animations;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDCharacterSelector__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
        GDCharacterSelector__uset_labels(this, l_labels);
        jr_tpop(jfm);
        GDCharacterSelector__uset_bounds(this, l_bounds);
        jr_tpop(jfm);
        GDCharacterSelector__uset_animations(this, l_animations);
        jr_tpop(jfm);
    return 0;
}
GDCharacterSelector__new_3 :: proc(p_labels: i64, p_bounds: i64, p_animations: i64) -> i64 {
    if GDCharacterSelector__sinit != 1 { GDCharacterSelector__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDCharacterSelector, jsize_GDCharacterSelector);
    GDCharacterSelector__init_3(this, p_labels, p_bounds, p_animations);
    if jexc != 0 { return 0; }
    return this;
}
GDCharacterSelector__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDCharacterSelector__uget_cards(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDCharacterSelector__uset_focused(this, 0);
        jr_tpop(jfm);
        GDCharacterSelector__uset_selected(this, jr_str(""));
        jr_tpop(jfm);
        GDCharacterSelector__uset_lockedChoice(this, jr_str(""));
        jr_tpop(jfm);
        GDCharacterSelector__uset_selectedFrame(this, (-1));
        jr_tpop(jfm);
        GDCharacterSelector__uset_lockedFrame(this, (-1));
        jr_tpop(jfm);
        GDCharacterSelector__uset_inputFrame(this, (-1));
        jr_tpop(jfm);
    return 0;
}
GDCharacterSelector__m_find_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
    jbody: {
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_index < (jx(jm_size_0(GDCharacterSelector__uget_cards(this))) or_break jbody))), jfm) { break; }
            if jr_tv(jt((jx(jm_equals_1(l_id, (jx(jgetf_id(jm_get_1(GDCharacterSelector__uget_cards(this), l_index))) or_break jbody))) or_break jbody)), jfm) {
                { return jr_tv(l_index, jfm); }
            }
            }
        }
        { return (-1); }
    }
    return 0;
}
GDCharacterSelector__m_add_2 :: proc(this: i64, p_state: i64, p_card: i64) -> i64 {
    l_state: i64 = p_state;
    l_card: i64 = jr_own(p_card); defer jr_ldrop(&l_card);
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_2 := jr_own(GDCharacterSelector__uget_animations(this)); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
            jindex_2: i64 = 0;
            for jindex_2 < jr_alen(jiterable_2) {
                l_frames: i64 = jr_own(jr_aget(jiterable_2, jindex_2)); defer jr_ldrop(&l_frames); jr_tpop(jfm);
                jindex_2 += 1;
            if jr_tv(jt(jb(jt(jb((jx(jr_alen(l_frames)) or_break jbody) > 1)) && jt((jx(jm_equals_1(jr_aget(l_frames, 0), (jx(jgetf_animation(l_card)) or_break jbody))) or_break jbody)))), jfm) {
                jsetf_images(l_card, (jx(jr_newArrayR(ji(jr_alen(l_frames) - 1))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    l_i: i64 = 1; jr_tpop(jfm);
                    jfirst_3 := true;
                    for {
                        if !jfirst_3 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_3 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_frames)) or_break jbody))), jfm) { break; }
                    jr_aset(jgetf_images(l_card), ji(l_i - 1), (jx(jr_aget(jm_worldImage_1(l_state, (jx(jr_aget(l_frames, l_i)) or_break jbody)), 0)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                { break; }
            }
            }
        }
        if jexc != 0 { return 0; }
        l_index: i64 = jm_find_1(this, (jx(jgetf_id(l_card)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_index < 0)), jfm) {
            jm_add_1(GDCharacterSelector__uget_cards(this), l_card);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_set_2(GDCharacterSelector__uget_cards(this), l_index, l_card);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDCharacterSelector__m_confirm_2 :: proc(this: i64, p_card: i64, p_frame: i64) -> i64 {
    l_card: i64 = p_card;
    l_frame: i64 = p_frame;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jgetf_locked(l_card)) or_break jbody)), jfm) {
            GDCharacterSelector__uset_lockedChoice(this, (jx(jgetf_id(l_card)) or_break jbody));
            jr_tpop(jfm);
            GDCharacterSelector__uset_lockedFrame(this, l_frame);
            jr_tpop(jfm);
        } else {
            GDCharacterSelector__uset_selected(this, (jx(jgetf_id(l_card)) or_break jbody));
            jr_tpop(jfm);
            GDCharacterSelector__uset_selectedFrame(this, l_frame);
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDCharacterSelector__m_input_2 :: proc(this: i64, p_state: i64, p_layer: i64) -> i64 {
    l_state: i64 = p_state;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        l_frame: i64 = jm_frameIndex_0(l_state);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(GDCharacterSelector__uget_inputFrame(this) == l_frame)) || jt((jx(jm_isEmpty_0(GDCharacterSelector__uget_cards(this))) or_break jbody)))) || jt(jnot((jx(jm_isVisible_0(l_layer)) or_break jbody))))), jfm) {
            { return 0; }
        }
        GDCharacterSelector__uset_inputFrame(this, l_frame);
        jr_tpop(jfm);
        l_hit: i64 = jm_titleHit_2(l_state, l_layer, GDCharacterSelector__uget_bounds(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(l_hit == 0)) || jt((jx(jm_justPressed_1(l_state, jr_str("Left"))) or_break jbody)))) || jt((jx(jm_justPressed_1(l_state, jr_str("a"))) or_break jbody)))), jfm) {
            GDCharacterSelector__uset_focused(this, (jx(jirem((ji(ji(GDCharacterSelector__uget_focused(this) + (jx(jm_size_0(GDCharacterSelector__uget_cards(this))) or_break jbody)) - 1)), jm_size_0(GDCharacterSelector__uget_cards(this)))) or_break jbody));
            jr_tpop(jfm);
        } else if jr_tv(jt(jb(jt(jb(jt(jb(l_hit == 1)) || jt((jx(jm_justPressed_1(l_state, jr_str("Right"))) or_break jbody)))) || jt((jx(jm_justPressed_1(l_state, jr_str("d"))) or_break jbody)))), jfm) {
            GDCharacterSelector__uset_focused(this, (jx(jirem((ji(GDCharacterSelector__uget_focused(this) + 1)), jm_size_0(GDCharacterSelector__uget_cards(this)))) or_break jbody));
            jr_tpop(jfm);
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_hit == 2)) || jt((jx(jm_justPressed_1(l_state, jr_str("Return"))) or_break jbody)))) || jt((jx(jm_justPressed_1(l_state, jr_str("Space"))) or_break jbody)))) || jt((jx(jm_justPressed_1(l_state, jr_str("NumpadReturn"))) or_break jbody)))), jfm) {
            jm_confirm_2(this, (jx(jm_get_1(GDCharacterSelector__uget_cards(this), GDCharacterSelector__uget_focused(this))) or_break jbody), l_frame);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDCharacterSelector__m_process_3 :: proc(this: i64, p_data: i64, p_layer: i64, p_operation: i64) -> i64 {
    l_data: i64 = p_data;
    l_layer: i64 = p_layer;
    l_operation: i64 = p_operation;
    jfm := jr_enter();
    jbody: {
        l_frame: i64 = jm_frameIndex_0((jx(jgetf_state(l_data)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("WasItemSelected"), l_operation)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("WasLockedItemChosen"), l_operation)) or_break jbody)))), jfm) {
            jm_input_2(this, (jx(jgetf_state(l_data)) or_break jbody), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv((jb(GDCharacterSelector__uget_selectedFrame(this) == l_frame) if jt(jm_equals_1(jr_str("WasItemSelected"), l_operation)) else jb(GDCharacterSelector__uget_lockedFrame(this) == l_frame)), jfm); }
        }
        l_id: i64 = jr_own(jm_text_1(l_data, (jx(jm_p_1(l_data, 1)) or_break jbody))); defer jr_ldrop(&l_id);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_equals_1(jr_str("AddItem"), l_operation)) or_break jbody)), jfm) {
            jm_add_2(this, (jx(jgetf_state(l_data)) or_break jbody), (jx(Card__new_4(l_id, (jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 2)) or_break jbody))) or_break jbody), (jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 3)) or_break jbody))) or_break jbody), (jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 4)) or_break jbody))) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        l_index: i64 = jm_find_1(this, l_id);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_index < 0)), jfm) {
            { return 0; }
        }
        l_card: i64 = jr_own(jm_get_1(GDCharacterSelector__uget_cards(this), l_index)); defer jr_ldrop(&l_card);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsw_4: {
            jswitch_4 := jr_own(l_operation); defer jr_ldrop(&jswitch_4); jr_tpop(jfm);
            if jr_seq(jswitch_4, jr_str("SetItemStats")) {
                if true {
                    l_i: i64 = 0; jr_tpop(jfm);
                    jfirst_5 := true;
                    for {
                        if !jfirst_5 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_5 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jr_alen(jgetf_stats(l_card))) or_break jbody))), jfm) { break; }
                    jr_aset((jx(jgetf_stats(l_card)) or_break jbody), l_i, jr_lmax(0, jr_lmin(100, ji(Math__s_round_1((jx(jm_n_1(l_data, ji(l_i + 2))) or_break jbody))))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                { break jsw_4; }
            } else if jr_seq(jswitch_4, jr_str("LockItem")) {
                jsetf_locked(l_card, jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), (jx(jm_p_1(l_data, 2)) or_break jbody))) or_break jbody)) || jt((jx(jm_equalsIgnoreCase_1(jr_str("true"), (jx(jm_p_1(l_data, 2)) or_break jbody))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_price(l_card, jr_d2i((jx(jm_n_1(l_data, 3)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_4; }
            } else if jr_seq(jswitch_4, jr_str("SelectItem")) {
                GDCharacterSelector__uset_selected(this, l_id);
                jr_tpop(jfm);
                GDCharacterSelector__uset_focused(this, l_index);
                jr_tpop(jfm);
                { break jsw_4; }
            } else if jr_seq(jswitch_4, jr_str("FocusItem")) {
                GDCharacterSelector__uset_focused(this, l_index);
                jr_tpop(jfm);
                { break jsw_4; }
            } else if jr_seq(jswitch_4, jr_str("ChooseItem")) {
                jm_confirm_2(this, l_card, l_frame);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_4; }
            } else if jr_seq(jswitch_4, jr_str("IsItemLocked")) {
                { return jr_tv(jgetf_locked(l_card), jfm); }
            } else {
                { return 0; }
            }
        }
        { return 1; }
    }
    return 0;
}
GDCharacterSelector__m_selected_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDCharacterSelector__uget_selected(this), jfm); }
    return 0;
}
GDCharacterSelector__m_lockedChoice_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDCharacterSelector__uget_lockedChoice(this), jfm); }
    return 0;
}
GDCharacterSelector__m_focused_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_ret((jr_str("") if jt((jx(jm_isEmpty_0(GDCharacterSelector__uget_cards(this))) or_break jbody)) else jgetf_id(jm_get_1(GDCharacterSelector__uget_cards(this), GDCharacterSelector__uget_focused(this)))), jfm); }
    }
    return 0;
}
GDCharacterSelector__s_button_6 :: proc(p_g: i64, p_bounds: i64, p_index: i64, p_x: i64, p_y: i64, p_label: i64) -> i64 {
    if GDCharacterSelector__sinit != 1 { GDCharacterSelector__clinit(); if jexc != 0 { return 0; } }
    l_g: i64 = p_g;
    l_bounds: i64 = p_bounds;
    l_index: i64 = p_index;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_label: i64 = p_label;
    jfm := jr_enter();
        l_start: i64 = ji(2 + ji(l_index * 4));
        jr_tpop(jfm);
        l_left: i64 = ji(l_x + jr_aget(l_bounds, l_start));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_top: i64 = ji(l_y + jr_aget(l_bounds, ji(l_start + 1)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_width: i64 = jr_aget(l_bounds, ji(l_start + 2));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = jr_aget(l_bounds, ji(l_start + 3));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDSettingsDialog__s_box_6(l_g, l_left, l_top, l_width, l_height, 0x3967a0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDSettingsDialog__s_center_4(l_g, l_label, ji(l_left + jidiv(l_width, 2)), ji(l_top + jidiv(l_height, 2)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDCharacterSelector__m_paint_3 :: proc(this: i64, p_g: i64, p_x: i64, p_y: i64) -> i64 {
    l_g: i64 = p_g;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isEmpty_0(GDCharacterSelector__uget_cards(this))) or_break jbody)), jfm) {
            { return 0; }
        }
        l_original: i64 = jr_own(jm_getFont_0(l_g)); defer jr_ldrop(&l_original);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_color: i64 = jm_getColor_0(l_g);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jfin_6: {
        jtry_6: {
            l_center: i64 = ji(l_x + jidiv(jr_aget(GDCharacterSelector__uget_bounds(this), 0), 2));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            GDSettingsDialog__s_box_6(l_g, l_x, l_y, jr_aget(GDCharacterSelector__uget_bounds(this), 0), (jx(jr_aget(GDCharacterSelector__uget_bounds(this), 1)) or_break jtry_6), 0x14263e);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            jm_setFont_1(l_g, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), 32)) or_break jtry_6));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            GDSettingsDialog__s_center_4(l_g, (jx(jr_aget(GDCharacterSelector__uget_labels(this), 0)) or_break jtry_6), l_center, ji(l_y + 66));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            if true {
                l_delta: i64 = (-1); jr_tpop(jfm);
                jfirst_8 := true;
                for {
                    if !jfirst_8 {
                        l_delta = ji(l_delta + 1); jr_tpop(jfm);
                    }
                    jfirst_8 = false;
                    if !jr_tv(jt(jb(l_delta <= 1)), jfm) { break; }
                if jr_tv(jt(jb(jr_iabs(l_delta) >= (jx(jm_size_0(GDCharacterSelector__uget_cards(this))) or_break jtry_6))), jfm) {
                    { continue; }
                }
                l_card: i64 = jr_own(jm_get_1(GDCharacterSelector__uget_cards(this), Math__s_floorMod_2(ji(GDCharacterSelector__uget_focused(this) + l_delta), (jx(jm_size_0(GDCharacterSelector__uget_cards(this))) or_break jtry_6)))); defer jr_ldrop(&l_card);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                l_mid: i64 = ji(l_center + ji(l_delta * 258));
                jr_tpop(jfm);
                l_top: i64 = ji(ji(l_y + 128) + ji(28 * jr_iabs(l_delta)));
                jr_tpop(jfm);
                l_width: i64 = (268 if jt(jb(l_delta == 0)) else 190);
                jr_tpop(jfm);
                l_height: i64 = (362 if jt(jb(l_delta == 0)) else 304);
                jr_tpop(jfm);
                GDSettingsDialog__s_box_6(l_g, ji(ji(l_mid - jidiv(l_width, 2)) - 3), ji(l_top - 3), ji(l_width + 6), ji(l_height + 6), (0xe9c064 if jt(jb(l_delta == 0)) else 0x344869));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                GDSettingsDialog__s_box_6(l_g, ji(l_mid - jidiv(l_width, 2)), l_top, l_width, l_height, 0x223957);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                if jr_tv(jt(jb((jx(jr_alen(jgetf_images(l_card))) or_break jtry_6) > 0)), jfm) {
                    l_image: i64 = jr_own(jr_aget(jgetf_images(l_card), ji((jlrem((jldiv(System__s_currentTimeMillis_0(), 120)), jr_alen(jgetf_images(l_card))))))); defer jr_ldrop(&l_image);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                    l_size: i64 = (128 if jt(jb(l_delta == 0)) else 92);
                    jr_tpop(jfm);
                    l_imageWidth: i64 = jm_getWidth_0((jx(jm_getSource_0(l_image)) or_break jtry_6));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                    l_imageHeight: i64 = jm_getHeight_0((jx(jm_getSource_0(l_image)) or_break jtry_6));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                    l_largest: i64 = jr_lmax(1, jr_lmax(l_imageWidth, l_imageHeight));
                    jr_tpop(jfm);
                    l_w: i64 = jidiv(ji(l_imageWidth * l_size), l_largest);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                    l_h: i64 = jidiv(ji(l_imageHeight * l_size), l_largest);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                    jm_draw_6(l_image, l_g, ji(l_mid - jidiv(l_w, 2)), ji(ji(l_top + 20) + jidiv((ji(l_size - l_h)), 2)), 0, l_w, l_h);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                }
                jm_setFont_1(l_g, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), 21)) or_break jtry_6));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                GDSettingsDialog__s_center_4(l_g, (jx(jgetf_name(l_card)) or_break jtry_6), l_mid, ji(ji(l_top + l_height) - 176));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                jm_setFont_1(l_g, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_PLAIN(), 15)) or_break jtry_6));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                GDSettingsDialog__s_center_4(l_g, (jx(jgetf_description(l_card)) or_break jtry_6), l_mid, ji(ji(l_top + l_height) - 148));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                if true {
                    l_i: i64 = 0; jr_tpop(jfm);
                    jfirst_9 := true;
                    for {
                        if !jfirst_9 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_9 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jr_alen(jgetf_stats(l_card))) or_break jtry_6))), jfm) { break; }
                    l_row: i64 = ji(ji(ji(l_top + l_height) - 112) + ji(27 * l_i));
                    jr_tpop(jfm);
                    l_start: i64 = ji(ji(l_mid - jidiv(l_width, 2)) + 82);
                    jr_tpop(jfm);
                    GDSettingsDialog__s_center_4(l_g, (jx(jr_aget(GDCharacterSelector__uget_labels(this), ji(l_i + 1))) or_break jtry_6), ji(ji(l_mid - jidiv(l_width, 2)) + 44), l_row);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                    GDSettingsDialog__s_box_6(l_g, l_start, ji(l_row - 5), ji(l_width - 100), 10, 0x14263e);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                    GDSettingsDialog__s_box_6(l_g, l_start, ji(l_row - 5), jidiv(ji((ji(l_width - 100)) * (jx(jr_aget(jgetf_stats(l_card), l_i)) or_break jtry_6)), 100), 10, 0x50d6bc);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                    }
                }
                if jr_tv(jt(jb(jt((jx(jgetf_locked(l_card)) or_break jtry_6)) || jt((jx(jm_equals_1(GDCharacterSelector__uget_selected(this), (jx(jgetf_id(l_card)) or_break jtry_6))) or_break jtry_6)))), jfm) {
                    GDSettingsDialog__s_center_4(l_g, (jr_concat(jr_concat(jr_aget(GDCharacterSelector__uget_labels(this), 6), jr_str(" ")), jr_strOfLong((jx(jgetf_price(l_card)) or_break jtry_6))) if jt(jgetf_locked(l_card)) else (jx(jr_aget(GDCharacterSelector__uget_labels(this), 5)) or_break jtry_6)), l_mid, ji(ji(l_top + l_height) - 24));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                }
                }
            }
            jm_setFont_1(l_g, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), 23)) or_break jtry_6));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            GDCharacterSelector__s_button_6(l_g, GDCharacterSelector__uget_bounds(this), 0, l_x, l_y, jr_str("<"));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            GDCharacterSelector__s_button_6(l_g, GDCharacterSelector__uget_bounds(this), 1, l_x, l_y, jr_str(">"));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            GDCharacterSelector__s_button_6(l_g, GDCharacterSelector__uget_bounds(this), 2, l_x, l_y, ((jx(jr_aget(GDCharacterSelector__uget_labels(this), 6)) or_break jtry_6) if jt(jgetf_locked(jm_get_1(GDCharacterSelector__uget_cards(this), GDCharacterSelector__uget_focused(this)))) else (jx(jr_aget(GDCharacterSelector__uget_labels(this), 4)) or_break jtry_6)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
        }
        }
        if true {
            jsave_6 := jr_excTake(); defer jr_ldrop(&jsave_6); jr_tpop(jfm);
            jm_setFont_1(l_g, l_original);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setColor_1(l_g, l_color);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_6; jsave_6 = 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass Card extends Object
// jfield Card id name description animation stats images locked price
// jref Card id name description animation stats images
// jouter Card GDCharacterSelector
Card__sinit: i64 = 0;
Card__clinit :: proc() -> i64 {
    if Card__sinit != 0 { return jr_classInitAgain(Card__sinit, "org.allbinary.game.canvas.GDCharacterSelector$Card"); }
    Card__sinit = 1;
    Object__clinit();
    if jexc != 0 { Card__sinit = 2; }
    return 0;
}
Card__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Card__uset_stats(this, jr_newArray(3));
    jr_tpop(jfm);
    Card__uset_images(this, jr_newArrayR(0));
    jr_tpop(jfm);
    return 0;
}
Card__init_4 :: proc(this: i64, p_id: i64, p_name: i64, p_description: i64, p_animation: i64) -> i64 {
    l_id: i64 = p_id;
    l_name: i64 = p_name;
    l_description: i64 = p_description;
    l_animation: i64 = p_animation;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Card__initFields(this);
    jfm := jr_enter();
            Card__uset_id(this, l_id);
            jr_tpop(jfm);
            Card__uset_name(this, l_name);
            jr_tpop(jfm);
            Card__uset_description(this, l_description);
            jr_tpop(jfm);
            Card__uset_animation(this, l_animation);
            jr_tpop(jfm);
    return 0;
}
Card__new_4 :: proc(p_id: i64, p_name: i64, p_description: i64, p_animation: i64) -> i64 {
    if Card__sinit != 1 { Card__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Card, jsize_Card);
    Card__init_4(this, p_id, p_name, p_description, p_animation);
    if jexc != 0 { return 0; }
    return this;
}

