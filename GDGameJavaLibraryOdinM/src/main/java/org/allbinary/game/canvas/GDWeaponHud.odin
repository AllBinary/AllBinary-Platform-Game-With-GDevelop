// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.layer.GDGameLayer

// jclass GDWeaponHud extends Object
// jfield GDWeaponHud slots hotkeys width height bounds selected changedFrame lastInput flashUntil flashColor remaining duration
// jref GDWeaponHud slots bounds
GDWeaponHud__sinit: i64 = 0;
GDWeaponHud__sv_EMPTY: i64 = 0;
GDWeaponHud__sget_EMPTY :: proc() -> i64 { if GDWeaponHud__sinit != 1 { GDWeaponHud__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDWeaponHud__sv_EMPTY); }
GDWeaponHud__sset_EMPTY :: proc(v: i64) -> i64 { if GDWeaponHud__sinit != 1 { GDWeaponHud__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDWeaponHud__sv_EMPTY, v); return v; }
GDWeaponHud__sv_PANEL: i64 = 0;
GDWeaponHud__sget_PANEL :: proc() -> i64 { return 0x142231; }
GDWeaponHud__sset_PANEL :: proc(v: i64) -> i64 { if GDWeaponHud__sinit != 1 { GDWeaponHud__clinit(); if jexc != 0 { return 0; } } GDWeaponHud__sv_PANEL = v; return v; }
GDWeaponHud__sv_TEXT: i64 = 0;
GDWeaponHud__sget_TEXT :: proc() -> i64 { return 0xf3f6ff; }
GDWeaponHud__sset_TEXT :: proc(v: i64) -> i64 { if GDWeaponHud__sinit != 1 { GDWeaponHud__clinit(); if jexc != 0 { return 0; } } GDWeaponHud__sv_TEXT = v; return v; }
GDWeaponHud__sv_ACTIVE: i64 = 0;
GDWeaponHud__sget_ACTIVE :: proc() -> i64 { return 0x52dcff; }
GDWeaponHud__sset_ACTIVE :: proc(v: i64) -> i64 { if GDWeaponHud__sinit != 1 { GDWeaponHud__clinit(); if jexc != 0 { return 0; } } GDWeaponHud__sv_ACTIVE = v; return v; }
GDWeaponHud__sv_LOW: i64 = 0;
GDWeaponHud__sget_LOW :: proc() -> i64 { return 0xff9455; }
GDWeaponHud__sset_LOW :: proc(v: i64) -> i64 { if GDWeaponHud__sinit != 1 { GDWeaponHud__clinit(); if jexc != 0 { return 0; } } GDWeaponHud__sv_LOW = v; return v; }
GDWeaponHud__sv_DISABLED: i64 = 0;
GDWeaponHud__sget_DISABLED :: proc() -> i64 { return 0x405063; }
GDWeaponHud__sset_DISABLED :: proc(v: i64) -> i64 { if GDWeaponHud__sinit != 1 { GDWeaponHud__clinit(); if jexc != 0 { return 0; } } GDWeaponHud__sv_DISABLED = v; return v; }
GDWeaponHud__sv_FLASH_MILLIS: i64 = 0;
GDWeaponHud__sget_FLASH_MILLIS :: proc() -> i64 { return 120; }
GDWeaponHud__sset_FLASH_MILLIS :: proc(v: i64) -> i64 { if GDWeaponHud__sinit != 1 { GDWeaponHud__clinit(); if jexc != 0 { return 0; } } GDWeaponHud__sv_FLASH_MILLIS = v; return v; }
GDWeaponHud__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDWeaponHud__sv_EMPTY, GDWeaponHud__new_3(0, 0, 0));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWeaponHud__sv_PANEL = 0x142231;
    jr_tpop(jfm);
    GDWeaponHud__sv_TEXT = 0xf3f6ff;
    jr_tpop(jfm);
    GDWeaponHud__sv_ACTIVE = 0x52dcff;
    jr_tpop(jfm);
    GDWeaponHud__sv_LOW = 0xff9455;
    jr_tpop(jfm);
    GDWeaponHud__sv_DISABLED = 0x405063;
    jr_tpop(jfm);
    GDWeaponHud__sv_FLASH_MILLIS = 120;
    jr_tpop(jfm);
    return 0;
}
GDWeaponHud__clinit :: proc() -> i64 {
    if GDWeaponHud__sinit != 0 { return jr_classInitAgain(GDWeaponHud__sinit, "org.allbinary.game.canvas.GDWeaponHud"); }
    GDWeaponHud__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDWeaponHud__sinit = 2; return 0; }
    GDWeaponHud__sbody();
    if jexc != 0 { GDWeaponHud__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDWeaponHud__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDWeaponHud__uset_slots(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWeaponHud__uset_bounds(this, jr_newArray(2));
    jr_tpop(jfm);
    GDWeaponHud__uset_changedFrame(this, (-1));
    jr_tpop(jfm);
    GDWeaponHud__uset_lastInput(this, (-1));
    jr_tpop(jfm);
    return 0;
}
GDWeaponHud__init_3 :: proc(this: i64, p_width: i64, p_height: i64, p_hotkeys: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_hotkeys: i64 = p_hotkeys;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDWeaponHud__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
        GDWeaponHud__uset_width(this, l_width);
        jr_tpop(jfm);
        GDWeaponHud__uset_height(this, l_height);
        jr_tpop(jfm);
        GDWeaponHud__uset_hotkeys(this, l_hotkeys);
        jr_tpop(jfm);
    return 0;
}
GDWeaponHud__new_3 :: proc(p_width: i64, p_height: i64, p_hotkeys: i64) -> i64 {
    if GDWeaponHud__sinit != 1 { GDWeaponHud__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDWeaponHud, jsize_GDWeaponHud);
    GDWeaponHud__init_3(this, p_width, p_height, p_hotkeys);
    if jexc != 0 { return 0; }
    return this;
}
GDWeaponHud__m_setSlot_6 :: proc(this: i64, p_index: i64, p_name: i64, p_magazine: i64, p_capacity: i64, p_reserve: i64, p_locked: i64) -> i64 {
    l_index: i64 = p_index;
    l_name: i64 = p_name;
    l_magazine: i64 = p_magazine;
    l_capacity: i64 = p_capacity;
    l_reserve: i64 = p_reserve;
    l_locked: i64 = p_locked;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(l_index < 1)) || jt(jb(l_index > 64)))), jfm) {
            { return 0; }
        }
        for jr_tv(jt(jb((jx(jm_size_0(GDWeaponHud__uget_slots(this))) or_break jbody) < l_index)), jfm) {
            jm_add_1(GDWeaponHud__uget_slots(this), (jx(Slot__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_slot: i64 = jr_own(jm_get_1(GDWeaponHud__uget_slots(this), ji(l_index - 1))); defer jr_ldrop(&l_slot);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_name(l_slot, l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_locked(l_slot, l_locked);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDWeaponHud__s_ammo_4(l_slot, l_magazine, l_capacity, l_reserve);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(GDWeaponHud__uget_selected(this) == 0)) && jt(jnot(l_locked)))), jfm) {
            GDWeaponHud__uset_selected(this, l_index);
            jr_tpop(jfm);
        }
        GDWeaponHud__uset_bounds(this, (jx(jr_newArray(ji(2 + ji(jm_size_0(GDWeaponHud__uget_slots(this)) * 4)))) or_break jbody));
        jr_tpop(jfm);
        l_step: i64 = jidiv(GDWeaponHud__uget_width(this), jm_size_0(GDWeaponHud__uget_slots(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDWeaponHud__uget_slots(this))) or_break jbody))), jfm) { break; }
            l_at: i64 = ji(2 + ji(4 * l_i));
            jr_tpop(jfm);
            jr_aset(GDWeaponHud__uget_bounds(this), l_at, ji(l_step * l_i));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(GDWeaponHud__uget_bounds(this), ji(l_at + 1), jidiv(ji(GDWeaponHud__uget_height(this) * 2), 3));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(GDWeaponHud__uget_bounds(this), ji(l_at + 2), ji(l_step - 2));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(GDWeaponHud__uget_bounds(this), ji(l_at + 3), jidiv(GDWeaponHud__uget_height(this), 3));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDWeaponHud__s_ammo_4 :: proc(p_slot: i64, p_magazine: i64, p_capacity: i64, p_reserve: i64) -> i64 {
    if GDWeaponHud__sinit != 1 { GDWeaponHud__clinit(); if jexc != 0 { return 0; } }
    l_slot: i64 = jr_own(p_slot); defer jr_ldrop(&l_slot);
    l_magazine: i64 = p_magazine;
    l_capacity: i64 = p_capacity;
    l_reserve: i64 = p_reserve;
    jfm := jr_enter();
    jbody: {
        jsetf_capacity(l_slot, jr_lmax(1, l_capacity));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_magazine(l_slot, jr_lmin((jx(jgetf_capacity(l_slot)) or_break jbody), l_magazine));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_reserve(l_slot, l_reserve);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDWeaponHud__m_select_2 :: proc(this: i64, p_index: i64, p_frame: i64) -> i64 {
    l_index: i64 = p_index;
    l_frame: i64 = p_frame;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_index < 1)) || jt(jb(l_index > (jx(jm_size_0(GDWeaponHud__uget_slots(this))) or_break jbody))))) || jt(jb(GDWeaponHud__uget_selected(this) == l_index)))) || jt((jx(jgetf_locked(jm_get_1(GDWeaponHud__uget_slots(this), ji(l_index - 1)))) or_break jbody)))), jfm) {
            { return 0; }
        }
        GDWeaponHud__uset_selected(this, l_index);
        jr_tpop(jfm);
        GDWeaponHud__uset_changedFrame(this, l_frame);
        jr_tpop(jfm);
    }
    return 0;
}
GDWeaponHud__m_selected_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDWeaponHud__uget_selected(this), jfm); }
    return 0;
}
GDWeaponHud__m_changed_2 :: proc(this: i64, p_state: i64, p_layer: i64) -> i64 {
    l_state: i64 = p_state;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        l_frame: i64 = jm_frameIndex_0(l_state);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(GDWeaponHud__uget_lastInput(this) != l_frame)) && jt((jx(jm_layerVisible_1(l_state, (jx(jgetf_gdLayerName(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody)))), jfm) {
            GDWeaponHud__uset_lastInput(this, l_frame);
            jr_tpop(jfm);
            l_hit: i64 = jm_titleHit_2(l_state, l_layer, GDWeaponHud__uget_bounds(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_hit >= 0)), jfm) {
                jm_select_2(this, ji(l_hit + 1), l_frame);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(GDWeaponHud__uget_hotkeys(this)), jfm) {
                if jr_tv(jt(jb(jt((jx(jm_justPressed_1(l_state, jr_str("q"))) or_break jbody)) && jt(jnot((jx(jm_isEmpty_0(GDWeaponHud__uget_slots(this))) or_break jbody))))), jfm) {
                    jm_select_2(this, ji((jx(jirem(GDWeaponHud__uget_selected(this), jm_size_0(GDWeaponHud__uget_slots(this)))) or_break jbody) + 1), l_frame);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if true {
                    l_i: i64 = 1; jr_tpop(jfm);
                    jfirst_3 := true;
                    for {
                        if !jfirst_3 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_3 = false;
                        if !jr_tv(jt(jb(l_i <= (jx(jm_size_0(GDWeaponHud__uget_slots(this))) or_break jbody))), jfm) { break; }
                    if jr_tv(jt((jx(jm_justPressed_1(l_state, jr_concat(jr_str("Num"), jr_strOfLong(l_i)))) or_break jbody)), jfm) {
                        jm_select_2(this, l_i, l_frame);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    }
                }
            }
        }
        { return jr_tv(jb(GDWeaponHud__uget_changedFrame(this) == l_frame), jfm); }
    }
    return 0;
}
GDWeaponHud__m_ammo_3 :: proc(this: i64, p_magazine: i64, p_capacity: i64, p_reserve: i64) -> i64 {
    l_magazine: i64 = p_magazine;
    l_capacity: i64 = p_capacity;
    l_reserve: i64 = p_reserve;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDWeaponHud__uget_selected(this) > 0)), jfm) {
            GDWeaponHud__s_ammo_4((jx(jm_get_1(GDWeaponHud__uget_slots(this), ji(GDWeaponHud__uget_selected(this) - 1))) or_break jbody), l_magazine, l_capacity, l_reserve);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDWeaponHud__m_reload_2 :: proc(this: i64, p_remaining: i64, p_duration: i64) -> i64 {
    l_remaining: i64 = p_remaining;
    l_duration: i64 = p_duration;
    jfm := jr_enter();
        GDWeaponHud__uset_remaining(this, jr_dmax(jd(0.0), l_remaining));
        jr_tpop(jfm);
        GDWeaponHud__uset_duration(this, jr_dmax(jd(0.0), l_duration));
        jr_tpop(jfm);
    return 0;
}
GDWeaponHud__m_flash_2 :: proc(this: i64, p_now: i64, p_empty: i64) -> i64 {
    l_now: i64 = p_now;
    l_empty: i64 = p_empty;
    jfm := jr_enter();
        GDWeaponHud__uset_flashUntil(this, jladd(l_now, GDWeaponHud__sget_FLASH_MILLIS()));
        jr_tpop(jfm);
        GDWeaponHud__uset_flashColor(this, (GDWeaponHud__sget_LOW() if jt(l_empty) else GDWeaponHud__sget_TEXT()));
        jr_tpop(jfm);
    return 0;
}
GDWeaponHud__m_paint_4 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_now: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_now: i64 = p_now;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDWeaponHud__uget_selected(this) == 0)), jfm) {
            { return 0; }
        }
        l_slot: i64 = jr_own(jm_get_1(GDWeaponHud__uget_slots(this), ji(GDWeaponHud__uget_selected(this) - 1))); defer jr_ldrop(&l_slot);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_color: i64 = jm_getColor_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_accent: i64 = (GDWeaponHud__uget_flashColor(this) if jt(jb(l_now < GDWeaponHud__uget_flashUntil(this))) else (GDWeaponHud__sget_LOW() if jt(jb(jt(jb(jgetf_magazine(l_slot) >= 0)) && jt(jb(ji(jgetf_magazine(l_slot) * 4) <= jgetf_capacity(l_slot))))) else GDWeaponHud__sget_ACTIVE()));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDSettingsDialog__s_box_6(l_graphics, l_x, l_y, GDWeaponHud__uget_width(this), GDWeaponHud__uget_height(this), GDWeaponHud__sget_PANEL());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_label: i64 = jr_own((jr_str("Unlimited") if jt(jb(jgetf_magazine(l_slot) < 0)) else jr_concat(jr_concat(jr_strOfLong(jgetf_magazine(l_slot)), jr_str(" / ")), jr_strOf(((jr_str("Unlimited") if jt(jb((jx(jgetf_reserve(l_slot)) or_break jbody) < 0)) else (jx(Integer__s_valueOf_1(jgetf_reserve(l_slot))) or_break jbody))))))); defer jr_ldrop(&l_label);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDSettingsDialog__s_text_5(l_graphics, (jx(jgetf_name(l_slot)) or_break jbody), ji(l_x + 8), ji(l_y + jidiv(GDWeaponHud__uget_height(this), 6)), GDWeaponHud__sget_TEXT());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDSettingsDialog__s_text_5(l_graphics, l_label, ji(l_x + 8), ji(l_y + jidiv(ji(GDWeaponHud__uget_height(this) * 2), 5)), l_accent);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_fill: i64 = (jr_dmax(jd(0.0), jd(jf(jd(1.0)) - jf(jd(jf(GDWeaponHud__uget_remaining(this)) / jf(GDWeaponHud__uget_duration(this)))))) if jt(jb(jt(jb(jf(GDWeaponHud__uget_remaining(this)) > jf(jd(0.0)))) && jt(jb(jf(GDWeaponHud__uget_duration(this)) > jf(jd(0.0)))))) else (jd(1.0) if jt(jb(jgetf_magazine(l_slot) < 0)) else jd(jf(jl2d(jgetf_magazine(l_slot))) / jf(jl2d(jgetf_capacity(l_slot))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setColor_1(l_graphics, (ji(0xff000000) | l_accent));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_fillRect_4(l_graphics, ji(l_x + 8), ji(l_y + jidiv(ji(GDWeaponHud__uget_height(this) * 11), 20)), jr_d2i((jd(jf(jl2d((ji(GDWeaponHud__uget_width(this) - 16)))) * jf(l_fill)))), 4);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDWeaponHud__uget_slots(this))) or_break jbody))), jfm) { break; }
            l_at: i64 = ji(2 + ji(4 * l_i));
            jr_tpop(jfm);
            l_left: i64 = ji(l_x + jr_aget(GDWeaponHud__uget_bounds(this), l_at));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_top: i64 = ji(l_y + jr_aget(GDWeaponHud__uget_bounds(this), ji(l_at + 1)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_w: i64 = jr_aget(GDWeaponHud__uget_bounds(this), ji(l_at + 2));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_h: i64 = jr_aget(GDWeaponHud__uget_bounds(this), ji(l_at + 3));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDSettingsDialog__s_box_6(l_graphics, l_left, l_top, l_w, l_h, (l_accent if jt(jb(GDWeaponHud__uget_selected(this) == ji(l_i + 1))) else GDWeaponHud__sget_DISABLED()));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDSettingsDialog__s_text_5(l_graphics, (jr_str("-") if jt((jx(jgetf_locked(jm_get_1(GDWeaponHud__uget_slots(this), l_i))) or_break jbody)) else (jx(jr_strOfLong(ji(l_i + 1))) or_break jbody)), ji(ji(l_left + jidiv(l_w, 2)) - 4), ji(l_top + jidiv(l_h, 2)), (GDWeaponHud__sget_PANEL() if jt(jb(GDWeaponHud__uget_selected(this) == ji(l_i + 1))) else GDWeaponHud__sget_TEXT()));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_setColor_1(l_graphics, l_color);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass Slot extends Object
// jfield Slot name magazine capacity reserve locked
// jref Slot name
// jouter Slot GDWeaponHud
Slot__sinit: i64 = 0;
Slot__clinit :: proc() -> i64 {
    if Slot__sinit != 0 { return jr_classInitAgain(Slot__sinit, "org.allbinary.game.canvas.GDWeaponHud$Slot"); }
    Slot__sinit = 1;
    Object__clinit();
    if jexc != 0 { Slot__sinit = 2; }
    return 0;
}
Slot__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Slot__uset_name(this, jr_str(""));
    jr_tpop(jfm);
    return 0;
}
Slot__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Slot__initFields(this);
}
Slot__new_0 :: proc() -> i64 {
    if Slot__sinit != 1 { Slot__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Slot, jsize_Slot);
    Slot__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

