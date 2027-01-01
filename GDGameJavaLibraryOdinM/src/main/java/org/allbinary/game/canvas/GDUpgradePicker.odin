// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport javax.microedition.lcdui.Font
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.layer.GDGameLayer

// jclass GDUpgradePicker extends Object
// jfield GDUpgradePicker cards originalTitle originalSubtitle originalRerollText originalCount spacing pause darken escape lastFrame pickedFrame rerollFrame picked focused bounds opened previousScale title subtitle rerollText rerolls
// jref GDUpgradePicker cards originalTitle originalSubtitle originalRerollText picked bounds title subtitle rerollText
// jprivate GDUpgradePicker layout_2
GDUpgradePicker__sinit: i64 = 0;
GDUpgradePicker__sv_EMPTY: i64 = 0;
GDUpgradePicker__sget_EMPTY :: proc() -> i64 { if GDUpgradePicker__sinit != 1 { GDUpgradePicker__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDUpgradePicker__sv_EMPTY); }
GDUpgradePicker__sset_EMPTY :: proc(v: i64) -> i64 { if GDUpgradePicker__sinit != 1 { GDUpgradePicker__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDUpgradePicker__sv_EMPTY, v); return v; }
GDUpgradePicker__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDUpgradePicker__sv_EMPTY, GDUpgradePicker__new_8(jr_str(""), jr_str(""), jr_str(""), 0, 0, 0, 0, 0));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDUpgradePicker__clinit :: proc() -> i64 {
    if GDUpgradePicker__sinit != 0 { return jr_classInitAgain(GDUpgradePicker__sinit, "org.allbinary.game.canvas.GDUpgradePicker"); }
    GDUpgradePicker__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDUpgradePicker__sinit = 2; return 0; }
    GDUpgradePicker__sbody();
    if jexc != 0 { GDUpgradePicker__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDUpgradePicker__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDUpgradePicker__uset_cards(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDUpgradePicker__uset_lastFrame(this, (-1));
    jr_tpop(jfm);
    GDUpgradePicker__uset_pickedFrame(this, (-1));
    jr_tpop(jfm);
    GDUpgradePicker__uset_rerollFrame(this, (-1));
    jr_tpop(jfm);
    GDUpgradePicker__uset_picked(this, jr_str(""));
    jr_tpop(jfm);
    GDUpgradePicker__uset_bounds(this, jr_newArray(0));
    jr_tpop(jfm);
    GDUpgradePicker__uset_previousScale(this, jd(1.0));
    jr_tpop(jfm);
    return 0;
}
GDUpgradePicker__init_8 :: proc(this: i64, p_title: i64, p_subtitle: i64, p_rerollText: i64, p_rerolls: i64, p_spacing: i64, p_pause: i64, p_darken: i64, p_escape: i64) -> i64 {
    l_title: i64 = p_title;
    l_subtitle: i64 = p_subtitle;
    l_rerollText: i64 = p_rerollText;
    l_rerolls: i64 = p_rerolls;
    l_spacing: i64 = p_spacing;
    l_pause: i64 = p_pause;
    l_darken: i64 = p_darken;
    l_escape: i64 = p_escape;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDUpgradePicker__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
        GDUpgradePicker__uset_originalTitle(this, l_title);
        jr_tpop(jfm);
        GDUpgradePicker__uset_originalSubtitle(this, l_subtitle);
        jr_tpop(jfm);
        GDUpgradePicker__uset_originalRerollText(this, l_rerollText);
        jr_tpop(jfm);
        GDUpgradePicker__uset_originalCount(this, jr_lmax(0, l_rerolls));
        jr_tpop(jfm);
        GDUpgradePicker__uset_spacing(this, jr_lmax(0, l_spacing));
        jr_tpop(jfm);
        GDUpgradePicker__uset_pause(this, l_pause);
        jr_tpop(jfm);
        GDUpgradePicker__uset_darken(this, l_darken);
        jr_tpop(jfm);
        GDUpgradePicker__uset_escape(this, l_escape);
        jr_tpop(jfm);
        jm_reset_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDUpgradePicker__new_8 :: proc(p_title: i64, p_subtitle: i64, p_rerollText: i64, p_rerolls: i64, p_spacing: i64, p_pause: i64, p_darken: i64, p_escape: i64) -> i64 {
    if GDUpgradePicker__sinit != 1 { GDUpgradePicker__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDUpgradePicker, jsize_GDUpgradePicker);
    GDUpgradePicker__init_8(this, p_title, p_subtitle, p_rerollText, p_rerolls, p_spacing, p_pause, p_darken, p_escape);
    if jexc != 0 { return 0; }
    return this;
}
GDUpgradePicker__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDUpgradePicker__uset_title(this, GDUpgradePicker__uget_originalTitle(this));
        jr_tpop(jfm);
        GDUpgradePicker__uset_subtitle(this, GDUpgradePicker__uget_originalSubtitle(this));
        jr_tpop(jfm);
        GDUpgradePicker__uset_rerollText(this, GDUpgradePicker__uget_originalRerollText(this));
        jr_tpop(jfm);
        GDUpgradePicker__uset_rerolls(this, GDUpgradePicker__uget_originalCount(this));
        jr_tpop(jfm);
        GDUpgradePicker__uset_opened(this, 0);
        jr_tpop(jfm);
        GDUpgradePicker__uset_lastFrame(this, (-1));
        jr_tpop(jfm);
        GDUpgradePicker__uset_pickedFrame(this, (-1));
        jr_tpop(jfm);
        GDUpgradePicker__uset_rerollFrame(this, (-1));
        jr_tpop(jfm);
        GDUpgradePicker__uset_picked(this, jr_str(""));
        jr_tpop(jfm);
    return 0;
}
GDUpgradePicker__m_clear_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDUpgradePicker__uget_cards(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDUpgradePicker__uset_focused(this, 0);
        jr_tpop(jfm);
        GDUpgradePicker__uset_bounds(this, jr_newArray(0));
        jr_tpop(jfm);
    return 0;
}
GDUpgradePicker__m_add_7 :: proc(this: i64, p_id: i64, p_title: i64, p_description: i64, p_icon: i64, p_rarity: i64, p_badge: i64, p_stat: i64) -> i64 {
    l_id: i64 = p_id;
    l_title: i64 = p_title;
    l_description: i64 = p_description;
    l_icon: i64 = p_icon;
    l_rarity: i64 = p_rarity;
    l_badge: i64 = p_badge;
    l_stat: i64 = p_stat;
    jfm := jr_enter();
    jbody: {
        jm_add_1(GDUpgradePicker__uget_cards(this), (jx(Card__new_7(l_id, l_title, l_description, l_icon, l_rarity, l_badge, l_stat)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDUpgradePicker__m_count_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_size_0(GDUpgradePicker__uget_cards(this)), jfm); }
    return 0;
}
GDUpgradePicker__m_isOpen_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDUpgradePicker__uget_opened(this), jfm); }
    return 0;
}
GDUpgradePicker__m_rerolled_1 :: proc(this: i64, p_frame: i64) -> i64 {
    l_frame: i64 = p_frame;
    jfm := jr_enter();
        { return jr_tv(jb(GDUpgradePicker__uget_rerollFrame(this) == l_frame), jfm); }
    return 0;
}
GDUpgradePicker__m_wasPicked_1 :: proc(this: i64, p_frame: i64) -> i64 {
    l_frame: i64 = p_frame;
    jfm := jr_enter();
        { return jr_tv(jb(GDUpgradePicker__uget_pickedFrame(this) == l_frame), jfm); }
    return 0;
}
GDUpgradePicker__m_picked_2 :: proc(this: i64, p_frame: i64, p_id: i64) -> i64 {
    l_frame: i64 = p_frame;
    l_id: i64 = p_id;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt((jx(jm_wasPicked_1(this, l_frame)) or_break jbody)) && jt(jm_equals_1(GDUpgradePicker__uget_picked(this), l_id))), jfm); }
    }
    return 0;
}
GDUpgradePicker__m_open_1 :: proc(this: i64, p_state: i64) -> i64 {
    l_state: i64 = jr_own(p_state); defer jr_ldrop(&l_state);
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot(GDUpgradePicker__uget_opened(this))) && jt(GDUpgradePicker__uget_pause(this)))), jfm) {
            GDUpgradePicker__uset_previousScale(this, (jx(jgetf_timeScale(l_state)) or_break jbody));
            jr_tpop(jfm);
            jsetf_timeScale(l_state, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDUpgradePicker__uset_opened(this, 1);
        jr_tpop(jfm);
        GDUpgradePicker__uset_lastFrame(this, (jx(jm_frameIndex_0(l_state)) or_break jbody));
        jr_tpop(jfm);
        GDUpgradePicker__uset_focused(this, 0);
        jr_tpop(jfm);
    }
    return 0;
}
GDUpgradePicker__m_close_1 :: proc(this: i64, p_state: i64) -> i64 {
    l_state: i64 = jr_own(p_state); defer jr_ldrop(&l_state);
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(GDUpgradePicker__uget_opened(this)) && jt(GDUpgradePicker__uget_pause(this)))), jfm) {
            jsetf_timeScale(l_state, GDUpgradePicker__uget_previousScale(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDUpgradePicker__uset_opened(this, 0);
        jr_tpop(jfm);
    return 0;
}
GDUpgradePicker__m_layout_2 :: proc(this: i64, p_width: i64, p_height: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
    jbody: {
        l_count: i64 = jm_size_0(GDUpgradePicker__uget_cards(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_length: i64 = ji(2 + ji(4 * (ji(l_count + 1))));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(jt(jb((jx(jr_alen(GDUpgradePicker__uget_bounds(this))) or_break jbody) == l_length)) && jt(jb((jx(jr_aget(GDUpgradePicker__uget_bounds(this), 0)) or_break jbody) == l_width)))) && jt(jb((jx(jr_aget(GDUpgradePicker__uget_bounds(this), 1)) or_break jbody) == l_height)))), jfm) {
            { return 0; }
        }
        GDUpgradePicker__uset_bounds(this, (jx(jr_newArray(l_length)) or_break jbody));
        jr_tpop(jfm);
        jr_aset(GDUpgradePicker__uget_bounds(this), 0, l_width);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(GDUpgradePicker__uget_bounds(this), 1, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_gap: i64 = jr_lmin(GDUpgradePicker__uget_spacing(this), jidiv(l_width, (ji(3 * (ji(l_count + 1))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_cardWidth: i64 = jidiv((ji(l_width - ji((ji(l_count + 1)) * l_gap))), jr_lmax(1, l_count));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_i < l_count)), jfm) { break; }
            l_start: i64 = ji(2 + ji(4 * l_i));
            jr_tpop(jfm);
            jr_aset(GDUpgradePicker__uget_bounds(this), l_start, ji(l_gap + ji(l_i * (ji(l_cardWidth + l_gap)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(GDUpgradePicker__uget_bounds(this), ji(l_start + 1), jidiv(l_height, 5));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(GDUpgradePicker__uget_bounds(this), ji(l_start + 2), l_cardWidth);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(GDUpgradePicker__uget_bounds(this), ji(l_start + 3), jidiv(ji(l_height * 3), 5));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jr_aset(GDUpgradePicker__uget_bounds(this), ji(l_length - 4), jidiv(l_width, 3));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(GDUpgradePicker__uget_bounds(this), ji(l_length - 3), jidiv(ji(l_height * 5), 6));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(GDUpgradePicker__uget_bounds(this), ji(l_length - 2), jidiv(l_width, 3));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(GDUpgradePicker__uget_bounds(this), ji(l_length - 1), jidiv(l_height, 8));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDUpgradePicker__m_input_2 :: proc(this: i64, p_state: i64, p_layer: i64) -> i64 {
    l_state: i64 = p_state;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        l_frame: i64 = jm_frameIndex_0(l_state);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jnot(GDUpgradePicker__uget_opened(this))) || jt(jb(GDUpgradePicker__uget_lastFrame(this) == l_frame)))) || jt((jx(jm_isEmpty_0(GDUpgradePicker__uget_cards(this))) or_break jbody)))) || jt(jnot((jx(jm_isVisible_0(l_layer)) or_break jbody))))), jfm) {
            { return 0; }
        }
        GDUpgradePicker__uset_lastFrame(this, l_frame);
        jr_tpop(jfm);
        jm_layout_2(this, jgetf_width(jgetf_gdObject(l_layer)), (jx(jgetf_height(jgetf_gdObject(l_layer))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_hit: i64 = jm_titleHit_2(l_state, l_layer, GDUpgradePicker__uget_bounds(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_count: i64 = jm_size_0(GDUpgradePicker__uget_cards(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(GDUpgradePicker__uget_escape(this)) && jt((jx(jm_justPressed_1(l_state, jr_str("Escape"))) or_break jbody)))), jfm) {
            jm_close_1(this, l_state);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        l_selection: i64 = l_hit;
        if jr_tv(jt(jb(l_selection < 0)), jfm) {
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_i < jr_lmin(4, l_count))), jfm) { break; }
                if jr_tv(jt((jx(jm_justPressed_1(l_state, jr_concat(jr_str("Num"), jr_strOfLong((ji(l_i + 1)))))) or_break jbody)), jfm) {
                    l_selection = l_i;
                    jr_tpop(jfm);
                    { break; }
                }
                }
            }
        }
        if jr_tv(jt(jb(jt(jb(GDUpgradePicker__uget_rerolls(this) > 0)) && jt((jb(jt(jb(l_hit == l_count)) || jt((jb(jt(jb(l_selection < 0)) && jt((jx(jm_justPressed_1(l_state, jr_str("r"))) or_break jbody)))))))))), jfm) {
            GDUpgradePicker__uset_rerolls(this, ji(GDUpgradePicker__uget_rerolls(this) - 1));
            jr_tpop(jfm);
            GDUpgradePicker__uset_rerollFrame(this, l_frame);
            jr_tpop(jfm);
            { return 0; }
        }
        if jr_tv(jt(jb(l_selection < 0)), jfm) {
            if jr_tv(jt(jb(jt((jx(jm_justPressed_1(l_state, jr_str("Right"))) or_break jbody)) || jt((jx(jm_justPressed_1(l_state, jr_str("d"))) or_break jbody)))), jfm) {
                GDUpgradePicker__uset_focused(this, (jx(jirem((ji(GDUpgradePicker__uget_focused(this) + 1)), l_count)) or_break jbody));
                jr_tpop(jfm);
            } else if jr_tv(jt(jb(jt((jx(jm_justPressed_1(l_state, jr_str("Left"))) or_break jbody)) || jt((jx(jm_justPressed_1(l_state, jr_str("a"))) or_break jbody)))), jfm) {
                GDUpgradePicker__uset_focused(this, (jx(jirem((ji(ji(GDUpgradePicker__uget_focused(this) + l_count) - 1)), l_count)) or_break jbody));
                jr_tpop(jfm);
            }
            if jr_tv(jt(jb(jt((jx(jm_justPressed_1(l_state, jr_str("Space"))) or_break jbody)) || jt((jx(jm_justPressed_1(l_state, jr_str("Return"))) or_break jbody)))), jfm) {
                l_selection = GDUpgradePicker__uget_focused(this);
                jr_tpop(jfm);
            }
        }
        if jr_tv(jt(jb(jt(jb(l_selection >= 0)) && jt(jb(l_selection < l_count)))), jfm) {
            GDUpgradePicker__uset_picked(this, (jx(jgetf_id(jm_get_1(GDUpgradePicker__uget_cards(this), l_selection))) or_break jbody));
            jr_tpop(jfm);
            GDUpgradePicker__uset_pickedFrame(this, l_frame);
            jr_tpop(jfm);
            jm_close_1(this, l_state);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDUpgradePicker__s_description_5 :: proc(p_graphics: i64, p_text: i64, p_center: i64, p_y: i64, p_width: i64) -> i64 {
    if GDUpgradePicker__sinit != 1 { GDUpgradePicker__clinit(); if jexc != 0 { return 0; } }
    l_graphics: i64 = p_graphics;
    l_text: i64 = p_text;
    l_center: i64 = p_center;
    l_y: i64 = p_y;
    l_width: i64 = p_width;
    jfm := jr_enter();
    jbody: {
        l_font: i64 = jr_own(jm_getFont_0(l_graphics)); defer jr_ldrop(&l_font);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_start: i64 = 0;
        if true {
            l_row: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_row = ji(l_row + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(jt(jb(l_row < 3)) && jt(jb(l_start < (jx(jm_length_0(l_text)) or_break jbody))))), jfm) { break; }
            l_end: i64 = jm_length_0(l_text);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            for jr_tv(jt(jb(jt(jb(l_end > ji(l_start + 1))) && jt(jb((jx(jm_stringWidth_1(l_font, (jx(jm_substring_2(l_text, l_start, l_end)) or_break jbody))) or_break jbody) > l_width)))), jfm) {
                l_end = ji(l_end - 1);
            }
            if jr_tv(jt(jb(l_end < (jx(jm_length_0(l_text)) or_break jbody))), jfm) {
                l_space: i64 = String__m_lastIndexOfChar_2(l_text, 32, l_end);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_space > l_start)), jfm) {
                    l_end = l_space;
                    jr_tpop(jfm);
                }
            }
            GDSettingsDialog__s_center_4(l_graphics, (jx(jm_substring_2(l_text, l_start, l_end)) or_break jbody), l_center, ji(l_y + ji(l_row * (jx(jm_getHeight_0(l_font)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_start = l_end;
            jr_tpop(jfm);
            for jr_tv(jt(jb(jt(jb(l_start < (jx(jm_length_0(l_text)) or_break jbody))) && jt(jb((jx(jm_charAt_1(l_text, l_start)) or_break jbody) == 32)))), jfm) {
                l_start = ji(l_start + 1);
            }
            }
        }
    }
    return 0;
}
GDUpgradePicker__m_paint_5 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_width: i64, p_height: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(jt(jnot(GDUpgradePicker__uget_opened(this))) || jt(jb(l_width <= 0)))) || jt(jb(l_height <= 0)))), jfm) {
            { return 0; }
        }
        jm_layout_2(this, l_width, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_font: i64 = jr_own(jm_getFont_0(l_graphics)); defer jr_ldrop(&l_font);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_color: i64 = jm_getColor_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jfin_6: {
        jtry_6: {
            if jr_tv(jt(GDUpgradePicker__uget_darken(this)), jfm) {
                GDSettingsDialog__s_box_6(l_graphics, l_x, l_y, l_width, l_height, 0x141a30);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
            }
            jm_setFont_1(l_graphics, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), jr_lmax(12, jidiv(l_height, 16)))) or_break jtry_6));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            GDSettingsDialog__s_center_4(l_graphics, GDUpgradePicker__uget_title(this), ji(l_x + jidiv(l_width, 2)), ji(l_y + jidiv(l_height, 15)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            l_regular: i64 = jr_own(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_PLAIN(), jr_lmax(10, jidiv(l_height, 30)))); defer jr_ldrop(&l_regular);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            jm_setFont_1(l_graphics, l_regular);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            GDSettingsDialog__s_center_4(l_graphics, GDUpgradePicker__uget_subtitle(this), ji(l_x + jidiv(l_width, 2)), ji(l_y + jidiv(l_height, 7)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_8 := true;
                for {
                    if !jfirst_8 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_8 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDUpgradePicker__uget_cards(this))) or_break jtry_6))), jfm) { break; }
                l_card: i64 = jr_own(jm_get_1(GDUpgradePicker__uget_cards(this), l_i)); defer jr_ldrop(&l_card);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                l_offset: i64 = ji(2 + ji(4 * l_i));
                jr_tpop(jfm);
                l_left: i64 = ji(l_x + jr_aget(GDUpgradePicker__uget_bounds(this), l_offset));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                l_top: i64 = ji(l_y + jr_aget(GDUpgradePicker__uget_bounds(this), ji(l_offset + 1)));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                l_w: i64 = jr_aget(GDUpgradePicker__uget_bounds(this), ji(l_offset + 2));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                l_h: i64 = jr_aget(GDUpgradePicker__uget_bounds(this), ji(l_offset + 3));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                l_center: i64 = ji(l_left + jidiv(l_w, 2));
                jr_tpop(jfm);
                GDSettingsDialog__s_box_6(l_graphics, l_left, l_top, l_w, l_h, (0xffffff if jt(jb(l_i == GDUpgradePicker__uget_focused(this))) else (jx(jm_color_0(l_card)) or_break jtry_6)));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                GDSettingsDialog__s_box_6(l_graphics, ji(l_left + 4), ji(l_top + 4), ji(l_w - 8), ji(l_h - 8), (0x394575 if jt(jb(l_i == GDUpgradePicker__uget_focused(this))) else 0x283253));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                GDSettingsDialog__s_text_5(l_graphics, jr_concat(jr_concat(jr_strOfLong((ji(l_i + 1))), jr_str("  ")), (jx(jgetf_rarity(l_card)) or_break jtry_6)), ji(l_left + 14), ji(l_top + jidiv(l_h, 10)), (jx(jm_color_0(l_card)) or_break jtry_6));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                GDSettingsDialog__s_center_4(l_graphics, (jx(jgetf_badge(l_card)) or_break jtry_6), l_center, ji(l_top + jidiv(l_h, 4)));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                jm_setFont_1(l_graphics, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), jr_lmax(11, jr_lmin(jidiv(l_w, 10), jidiv(l_h, 13))))) or_break jtry_6));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                GDSettingsDialog__s_center_4(l_graphics, (jx(jgetf_title(l_card)) or_break jtry_6), l_center, ji(l_top + jidiv(ji(l_h * 2), 5)));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                jm_setFont_1(l_graphics, l_regular);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                GDUpgradePicker__s_description_5(l_graphics, (jx(jgetf_description(l_card)) or_break jtry_6), l_center, ji(l_top + jidiv(ji(l_h * 11), 20)), ji(l_w - 26));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                GDSettingsDialog__s_center_4(l_graphics, (jx(jgetf_stat(l_card)) or_break jtry_6), l_center, ji(l_top + jidiv(ji(l_h * 7), 8)));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                }
            }
            l_button: i64 = ji(jr_alen(GDUpgradePicker__uget_bounds(this)) - 4);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            GDSettingsDialog__s_box_6(l_graphics, ji(l_x + jr_aget(GDUpgradePicker__uget_bounds(this), l_button)), ji(l_y + jr_aget(GDUpgradePicker__uget_bounds(this), ji(l_button + 1))), jr_aget(GDUpgradePicker__uget_bounds(this), ji(l_button + 2)), (jx(jr_aget(GDUpgradePicker__uget_bounds(this), ji(l_button + 3))) or_break jtry_6), (0x395d90 if jt(jb(GDUpgradePicker__uget_rerolls(this) > 0)) else 0x3e4353));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            GDSettingsDialog__s_center_4(l_graphics, jr_concat(jr_concat(jr_concat(GDUpgradePicker__uget_rerollText(this), jr_str(" (")), jr_strOfLong(GDUpgradePicker__uget_rerolls(this))), jr_str(")")), ji(l_x + jidiv(l_width, 2)), ji(ji(l_y + jr_aget(GDUpgradePicker__uget_bounds(this), ji(l_button + 1))) + jidiv((jx(jr_aget(GDUpgradePicker__uget_bounds(this), ji(l_button + 3))) or_break jtry_6), 2)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
        }
        }
        if true {
            jsave_6 := jr_excTake(); defer jr_ldrop(&jsave_6); jr_tpop(jfm);
            jm_setFont_1(l_graphics, l_font);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setColor_1(l_graphics, l_color);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_6; jsave_6 = 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}

// jclass Card extends Object
// jfield Card id title description icon rarity badge stat
// jref Card id title description icon rarity badge stat
// jouter Card GDUpgradePicker
Card__sinit: i64 = 0;
Card__clinit :: proc() -> i64 {
    if Card__sinit != 0 { return jr_classInitAgain(Card__sinit, "org.allbinary.game.canvas.GDUpgradePicker$Card"); }
    Card__sinit = 1;
    Object__clinit();
    if jexc != 0 { Card__sinit = 2; }
    return 0;
}
Card__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Card__init_7 :: proc(this: i64, p_id: i64, p_title: i64, p_description: i64, p_icon: i64, p_rarity: i64, p_badge: i64, p_stat: i64) -> i64 {
    l_id: i64 = p_id;
    l_title: i64 = p_title;
    l_description: i64 = p_description;
    l_icon: i64 = p_icon;
    l_rarity: i64 = p_rarity;
    l_badge: i64 = p_badge;
    l_stat: i64 = p_stat;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Card__initFields(this);
    jfm := jr_enter();
            Card__uset_id(this, l_id);
            jr_tpop(jfm);
            Card__uset_title(this, l_title);
            jr_tpop(jfm);
            Card__uset_description(this, l_description);
            jr_tpop(jfm);
            Card__uset_icon(this, l_icon);
            jr_tpop(jfm);
            Card__uset_rarity(this, l_rarity);
            jr_tpop(jfm);
            Card__uset_badge(this, l_badge);
            jr_tpop(jfm);
            Card__uset_stat(this, l_stat);
            jr_tpop(jfm);
    return 0;
}
Card__new_7 :: proc(p_id: i64, p_title: i64, p_description: i64, p_icon: i64, p_rarity: i64, p_badge: i64, p_stat: i64) -> i64 {
    if Card__sinit != 1 { Card__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Card, jsize_Card);
    Card__init_7(this, p_id, p_title, p_description, p_icon, p_rarity, p_badge, p_stat);
    if jexc != 0 { return 0; }
    return this;
}
Card__m_color_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Legendary"), Card__uget_rarity(this))) or_break jbody)), jfm) {
                { return 0xffbd42; }
            }
            if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Epic"), Card__uget_rarity(this))) or_break jbody)), jfm) {
                { return 0xc48aff; }
            }
            if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Rare"), Card__uget_rarity(this))) or_break jbody)), jfm) {
                { return 0x61c9ff; }
            }
            { return 0x7be3b2; }
    }
    return 0;
}

