// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport java.util.ArrayList
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image

// jclass GDAbilityBar extends Object
// jfield GDAbilityBar slots icons startX startY stepX stepY size width height stride pixels useKeys time
// jref GDAbilityBar slots icons pixels
// jprivate GDAbilityBar slot_1
// jprivate GDAbilityBar at_2
// jprivate GDAbilityBar draw_5
// jprivate GDAbilityBar label_5
GDAbilityBar__sinit: i64 = 0;
GDAbilityBar__sv_EMPTY: i64 = 0;
GDAbilityBar__sget_EMPTY :: proc() -> i64 { if GDAbilityBar__sinit != 1 { GDAbilityBar__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDAbilityBar__sv_EMPTY); }
GDAbilityBar__sset_EMPTY :: proc(v: i64) -> i64 { if GDAbilityBar__sinit != 1 { GDAbilityBar__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDAbilityBar__sv_EMPTY, v); return v; }
GDAbilityBar__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDAbilityBar__sv_EMPTY, GDAbilityBar__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDAbilityBar__clinit :: proc() -> i64 {
    if GDAbilityBar__sinit != 0 { return jr_classInitAgain(GDAbilityBar__sinit, "org.allbinary.game.layer.GDAbilityBar"); }
    GDAbilityBar__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDAbilityBar__sinit = 2; return 0; }
    GDAbilityBar__sbody();
    if jexc != 0 { GDAbilityBar__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDAbilityBar__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDAbilityBar__uset_slots(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDAbilityBar__uset_icons(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDAbilityBar__uset_pixels(this, jr_newArray(0));
    jr_tpop(jfm);
    return 0;
}
GDAbilityBar__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDAbilityBar__initFields(this);
    if jexc != 0 { return 0; }
    return 0;
}
GDAbilityBar__new_0 :: proc() -> i64 {
    if GDAbilityBar__sinit != 1 { GDAbilityBar__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDAbilityBar, jsize_GDAbilityBar);
    GDAbilityBar__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDAbilityBar__init_10 :: proc(this: i64, p_atlas: i64, p_names: i64, p_width: i64, p_height: i64, p_x: i64, p_y: i64, p_size: i64, p_spacing: i64, p_vertical: i64, p_keys: i64) -> i64 {
    l_atlas: i64 = p_atlas;
    l_names: i64 = p_names;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_size: i64 = p_size;
    l_spacing: i64 = p_spacing;
    l_vertical: i64 = p_vertical;
    l_keys: i64 = p_keys;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDAbilityBar__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        GDAbilityBar__uset_width(this, l_width);
        jr_tpop(jfm);
        GDAbilityBar__uset_height(this, l_height);
        jr_tpop(jfm);
        GDAbilityBar__uset_startX(this, l_x);
        jr_tpop(jfm);
        GDAbilityBar__uset_startY(this, l_y);
        jr_tpop(jfm);
        GDAbilityBar__uset_size(this, l_size);
        jr_tpop(jfm);
        GDAbilityBar__uset_stepX(this, (0 if jt(l_vertical) else ji(l_size + l_spacing)));
        jr_tpop(jfm);
        GDAbilityBar__uset_stepY(this, (ji(l_size + l_spacing) if jt(l_vertical) else 0));
        jr_tpop(jfm);
        GDAbilityBar__uset_useKeys(this, l_keys);
        jr_tpop(jfm);
        if true {
            jiterable_1 := jr_own((jx(jm_split_1(l_names, jr_str(","))) or_break jbody)); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jindex_1: i64 = 0;
            for jindex_1 < jr_alen(jiterable_1) {
                l_icon: i64 = jr_own(jr_aget(jiterable_1, jindex_1)); defer jr_ldrop(&l_icon); jr_tpop(jfm);
                jindex_1 += 1;
            jm_add_1(GDAbilityBar__uget_icons(this), l_icon);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        l_image: i64 = jr_own(GDWorldImage__s_load_1(l_atlas)); defer jr_ldrop(&l_image);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDAbilityBar__uset_stride(this, (jx(jm_getWidth_0(l_image)) or_break jbody));
        jr_tpop(jfm);
        GDAbilityBar__uset_pixels(this, (jx(jr_newArray(ji(GDAbilityBar__uget_stride(this) * jm_getHeight_0(l_image)))) or_break jbody));
        jr_tpop(jfm);
        jm_getRGB_7(l_image, GDAbilityBar__uget_pixels(this), 0, GDAbilityBar__uget_stride(this), 0, 0, GDAbilityBar__uget_stride(this), (jx(jm_getHeight_0(l_image)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDAbilityBar__new_10 :: proc(p_atlas: i64, p_names: i64, p_width: i64, p_height: i64, p_x: i64, p_y: i64, p_size: i64, p_spacing: i64, p_vertical: i64, p_keys: i64) -> i64 {
    if GDAbilityBar__sinit != 1 { GDAbilityBar__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDAbilityBar, jsize_GDAbilityBar);
    GDAbilityBar__init_10(this, p_atlas, p_names, p_width, p_height, p_x, p_y, p_size, p_spacing, p_vertical, p_keys);
    if jexc != 0 { return 0; }
    return this;
}
GDAbilityBar__m_slot_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_2 := jr_own(GDAbilityBar__uget_slots(this)); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
            jiterator_2 := jr_own(jm_iterator_0(jiterable_2)); defer jr_ldrop(&jiterator_2); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_2), jfm) != 0 {
                l_slot: i64 = jr_own(jm_next_0(jiterator_2)); defer jr_ldrop(&l_slot); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_equals_1((jx(jgetf_id(l_slot)) or_break jbody), l_id)) or_break jbody)), jfm) {
                { return jr_ret(l_slot, jfm); }
            }
            }
        }
        if jexc != 0 { return 0; }
        jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Unknown ability "), l_id)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDAbilityBar__m_add_6 :: proc(this: i64, p_id: i64, p_name: i64, p_icon: i64, p_key: i64, p_seconds: i64, p_maximum: i64) -> i64 {
    l_id: i64 = p_id;
    l_name: i64 = p_name;
    l_icon: i64 = p_icon;
    l_key: i64 = p_key;
    l_seconds: i64 = p_seconds;
    l_maximum: i64 = p_maximum;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(this == GDAbilityBar__sget_EMPTY())), jfm) {
            jthrow(IllegalStateException__new_1(jr_str("Uninitialized ability bar")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_found: i64 = 0;
        if true {
            jiterable_3 := jr_own(GDAbilityBar__uget_slots(this)); defer jr_ldrop(&jiterable_3); jr_tpop(jfm);
            jiterator_3 := jr_own(jm_iterator_0(jiterable_3)); defer jr_ldrop(&jiterator_3); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_3), jfm) != 0 {
                l_existing: i64 = jr_own(jm_next_0(jiterator_3)); defer jr_ldrop(&l_existing); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_equals_1((jx(jgetf_id(l_existing)) or_break jbody), l_id)) or_break jbody)), jfm) {
                l_found = 1;
                jr_tpop(jfm);
                { break; }
            }
            }
        }
        if jexc != 0 { return 0; }
        l_slot: i64 = jr_own((jm_slot_1(this, l_id) if jt(l_found) else Slot__new_0())); defer jr_ldrop(&l_slot);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_id(l_slot, l_id);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_name(l_slot, l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_key(l_slot, l_key);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_icon(l_slot, (jx(jm_indexOf_1(GDAbilityBar__uget_icons(this), l_icon)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jgetf_icon(l_slot)) or_break jbody) < 0)), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Missing ability icon "), l_icon)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_interval(l_slot, jr_lmax(0, Math__s_round_1(jd(jf(l_seconds) * jf(jd(1000.0))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_maximum(l_slot, jr_lmax(0, l_maximum));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(l_slot);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot(l_found)), jfm) {
            jm_add_1(GDAbilityBar__uget_slots(this), l_slot);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDAbilityBar__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        if true {
            jiterable_4 := jr_own(GDAbilityBar__uget_slots(this)); defer jr_ldrop(&jiterable_4); jr_tpop(jfm);
            jiterator_4 := jr_own(jm_iterator_0(jiterable_4)); defer jr_ldrop(&jiterator_4); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_4), jfm) != 0 {
                l_item: i64 = jr_own(jm_next_0(jiterator_4)); defer jr_ldrop(&l_item); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_reset_0(l_item);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDAbilityBar__m_lock_2 :: proc(this: i64, p_id: i64, p_locked: i64) -> i64 {
    l_id: i64 = jr_own(p_id); defer jr_ldrop(&l_id);
    l_locked: i64 = p_locked;
    jfm := jr_enter();
    jbody: {
        jsetf_locked((jx(jm_slot_1(this, l_id)) or_break jbody), l_locked);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDAbilityBar__m_highlight_2 :: proc(this: i64, p_id: i64, p_active: i64) -> i64 {
    l_id: i64 = jr_own(p_id); defer jr_ldrop(&l_id);
    l_active: i64 = p_active;
    jfm := jr_enter();
    jbody: {
        jsetf_highlighted((jx(jm_slot_1(this, l_id)) or_break jbody), l_active);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDAbilityBar__m_triggered_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
        { return jr_tv(jgetf_triggered(jm_slot_1(this, l_id)), jfm); }
    return 0;
}
GDAbilityBar__m_locked_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
        { return jr_tv(jgetf_locked(jm_slot_1(this, l_id)), jfm); }
    return 0;
}
GDAbilityBar__m_charges_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
        { return jr_tv(jgetf_charges(jm_slot_1(this, l_id)), jfm); }
    return 0;
}
GDAbilityBar__m_count_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_size_0(GDAbilityBar__uget_slots(this)), jfm); }
    return 0;
}
GDAbilityBar__m_key_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
        { return jr_ret(jgetf_key(jm_get_1(GDAbilityBar__uget_slots(this), l_index)), jfm); }
    return 0;
}
GDAbilityBar__m_keys_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDAbilityBar__uget_useKeys(this), jfm); }
    return 0;
}
GDAbilityBar__m_remaining_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
        { return jr_tv(jr_lmax(0, jlsub(jgetf_deadline(jm_slot_1(this, l_id)), GDAbilityBar__uget_time(this))), jfm); }
    return 0;
}
GDAbilityBar__m_begin_1 :: proc(this: i64, p_now: i64) -> i64 {
    l_now: i64 = p_now;
    jfm := jr_enter();
        GDAbilityBar__uset_time(this, l_now);
        jr_tpop(jfm);
        if true {
            jiterable_5 := jr_own(GDAbilityBar__uget_slots(this)); defer jr_ldrop(&jiterable_5); jr_tpop(jfm);
            jiterator_5 := jr_own(jm_iterator_0(jiterable_5)); defer jr_ldrop(&jiterator_5); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_5), jfm) != 0 {
                l_item: i64 = jr_own(jm_next_0(jiterator_5)); defer jr_ldrop(&l_item); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_advance_1(l_item, l_now);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDAbilityBar__m_input_3 :: proc(this: i64, p_index: i64, p_held: i64, p_pressed: i64) -> i64 {
    l_index: i64 = p_index;
    l_held: i64 = p_held;
    l_pressed: i64 = p_pressed;
    jfm := jr_enter();
    jbody: {
        l_slot: i64 = jr_own(jm_get_1(GDAbilityBar__uget_slots(this), l_index)); defer jr_ldrop(&l_slot);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(l_pressed) || jt((jb(jt(l_held) && jt(jnot((jx(jgetf_held(l_slot)) or_break jbody)))))))), jfm) {
            jm_trigger_1(l_slot, GDAbilityBar__uget_time(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_held(l_slot, l_held);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDAbilityBar__m_at_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_6 := true;
            for {
                if !jfirst_6 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_6 = false;
                if !jr_tv(jt(jb(l_index < (jx(jm_size_0(GDAbilityBar__uget_slots(this))) or_break jbody))), jfm) { break; }
            l_dx: i64 = ji(ji(l_x - GDAbilityBar__uget_startX(this)) - ji(l_index * GDAbilityBar__uget_stepX(this)));
            jr_tpop(jfm);
            l_dy: i64 = ji(ji(l_y - GDAbilityBar__uget_startY(this)) - ji(l_index * GDAbilityBar__uget_stepY(this)));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_dx >= 0)) && jt(jb(l_dx < GDAbilityBar__uget_size(this))))) && jt(jb(l_dy >= 0)))) && jt(jb(l_dy < GDAbilityBar__uget_size(this))))), jfm) {
                { return jr_tv(l_index, jfm); }
            }
            }
        }
        { return (-1); }
    }
    return 0;
}
GDAbilityBar__m_click_4 :: proc(this: i64, p_x1: i64, p_y1: i64, p_x2: i64, p_y2: i64) -> i64 {
    l_x1: i64 = p_x1;
    l_y1: i64 = p_y1;
    l_x2: i64 = p_x2;
    l_y2: i64 = p_y2;
    jfm := jr_enter();
    jbody: {
        l_index: i64 = jm_at_2(this, l_x1, l_y1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_index >= 0)) && jt(jb(l_index == (jx(jm_at_2(this, l_x2, l_y2)) or_break jbody))))), jfm) {
            jm_trigger_1((jx(jm_get_1(GDAbilityBar__uget_slots(this), l_index)) or_break jbody), GDAbilityBar__uget_time(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDAbilityBar__m_draw_5 :: proc(this: i64, p_graphics: i64, p_index: i64, p_x: i64, p_y: i64, p_rows: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_index: i64 = p_index;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_rows: i64 = p_rows;
    jfm := jr_enter();
        l_start: i64 = ji(GDAbilityBar__uget_size(this) - l_rows);
        jr_tpop(jfm);
        if jr_tv(jt(jb(l_rows > 0)), jfm) {
            l_offset: i64 = ji(ji((ji(ji(GDAbilityBar__uget_height(this) + ji(jidiv(l_index, 4) * GDAbilityBar__uget_size(this))) + l_start)) * GDAbilityBar__uget_stride(this)) + ji(jirem(l_index, 4) * GDAbilityBar__uget_size(this)));
            jr_tpop(jfm);
            jm_drawRGB_8(l_graphics, GDAbilityBar__uget_pixels(this), l_offset, GDAbilityBar__uget_stride(this), l_x, ji(l_y + l_start), GDAbilityBar__uget_size(this), l_rows, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDAbilityBar__m_label_5 :: proc(this: i64, p_graphics: i64, p_value: i64, p_kind: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_value: i64 = p_value;
    l_kind: i64 = p_kind;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_first: i64 = ji(GDAbilityBar__uget_height(this) + ji(GDAbilityBar__uget_size(this) * (jidiv((ji(jm_size_0(GDAbilityBar__uget_icons(this)) + 6)), 4))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_7 := true;
            for {
                if !jfirst_7 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_7 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_length_0(l_value)) or_break jbody))), jfm) { break; }
            l_glyph: i64 = String__m_indexOfChar_1(jr_str("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"), (jx(Character__s_toUpperCase_1((jx(jm_charAt_1(l_value, l_i)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_glyph < 0)), jfm) {
                { continue; }
            }
            l_offset: i64 = ji(ji((ji(l_first + ji((ji(l_kind + jidiv(l_glyph, 10))) * 30))) * GDAbilityBar__uget_stride(this)) + ji(jirem(l_glyph, 10) * 28));
            jr_tpop(jfm);
            jm_drawRGB_8(l_graphics, GDAbilityBar__uget_pixels(this), l_offset, GDAbilityBar__uget_stride(this), ji(l_x + ji(l_i * 16)), l_y, 28, 30, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDAbilityBar__m_paint_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        jm_drawRGB_8(l_graphics, GDAbilityBar__uget_pixels(this), 0, GDAbilityBar__uget_stride(this), l_x, l_y, GDAbilityBar__uget_width(this), GDAbilityBar__uget_height(this), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_8 := true;
            for {
                if !jfirst_8 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_8 = false;
                if !jr_tv(jt(jb(l_index < (jx(jm_size_0(GDAbilityBar__uget_slots(this))) or_break jbody))), jfm) { break; }
            l_slot: i64 = jr_own(jm_get_1(GDAbilityBar__uget_slots(this), l_index)); defer jr_ldrop(&l_slot);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_left: i64 = ji(ji(l_x + GDAbilityBar__uget_startX(this)) + ji(l_index * GDAbilityBar__uget_stepX(this)));
            jr_tpop(jfm);
            l_top: i64 = ji(ji(l_y + GDAbilityBar__uget_startY(this)) + ji(l_index * GDAbilityBar__uget_stepY(this)));
            jr_tpop(jfm);
            jm_draw_5(this, l_graphics, (jx(jgetf_icon(l_slot)) or_break jbody), l_left, l_top, GDAbilityBar__uget_size(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jgetf_highlighted(l_slot)) or_break jbody)), jfm) {
                jm_draw_5(this, l_graphics, ji((jx(jm_size_0(GDAbilityBar__uget_icons(this))) or_break jbody) + 1), l_left, l_top, GDAbilityBar__uget_size(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt((jx(jgetf_locked(l_slot)) or_break jbody)), jfm) {
                jm_draw_5(this, l_graphics, (jx(jm_size_0(GDAbilityBar__uget_icons(this))) or_break jbody), l_left, l_top, GDAbilityBar__uget_size(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_remaining: i64 = jr_lmax(0, jlsub(jgetf_deadline(l_slot), GDAbilityBar__uget_time(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(l_remaining > 0)) && jt(jb((jx(jgetf_interval(l_slot)) or_break jbody) > 0)))), jfm) {
                jm_draw_5(this, l_graphics, ji(jm_size_0(GDAbilityBar__uget_icons(this)) + 2), l_left, l_top, ji(jr_lmin(GDAbilityBar__uget_size(this), (jx(jldiv(jlmul(l_remaining, GDAbilityBar__uget_size(this)), jgetf_interval(l_slot))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_label_5(this, l_graphics, (jx(jr_strOfLong(jldiv((jladd(l_remaining, 999)), 1000))) or_break jbody), 5, ji(ji(l_left + jidiv(GDAbilityBar__uget_size(this), 2)) - 14), ji(ji(l_top + jidiv(GDAbilityBar__uget_size(this), 2)) - 12));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(GDAbilityBar__uget_useKeys(this)), jfm) {
                jm_label_5(this, l_graphics, (jx(jgetf_key(l_slot)) or_break jbody), 0, l_left, ji(l_top - 3));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb((jx(jgetf_maximum(l_slot)) or_break jbody) > 0)), jfm) {
                jm_label_5(this, l_graphics, (jx(jr_strOfLong((jx(jgetf_charges(l_slot)) or_break jbody))) or_break jbody), 4, ji(ji(l_left + GDAbilityBar__uget_size(this)) - 29), ji(ji(l_top + GDAbilityBar__uget_size(this)) - 31));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    }
    return 0;
}

// jclass Slot extends Object
// jfield Slot id name key icon interval deadline maximum charges locked highlighted triggered held
// jref Slot id name key
// jouter Slot GDAbilityBar
Slot__sinit: i64 = 0;
Slot__clinit :: proc() -> i64 {
    if Slot__sinit != 0 { return jr_classInitAgain(Slot__sinit, "org.allbinary.game.layer.GDAbilityBar$Slot"); }
    Slot__sinit = 1;
    Object__clinit();
    if jexc != 0 { Slot__sinit = 2; }
    return 0;
}
Slot__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Slot__uset_id(this, jr_str(""));
    jr_tpop(jfm);
    Slot__uset_name(this, jr_str(""));
    jr_tpop(jfm);
    Slot__uset_key(this, jr_str(""));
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
Slot__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
            Slot__uset_deadline(this, 0);
            jr_tpop(jfm);
            Slot__uset_charges(this, Slot__uget_maximum(this));
            jr_tpop(jfm);
    return 0;
}
Slot__m_advance_1 :: proc(this: i64, p_now: i64) -> i64 {
    l_now: i64 = p_now;
    jfm := jr_enter();
            Slot__uset_triggered(this, 0);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(jb(Slot__uget_deadline(this) == 0)) || jt(jb(Slot__uget_deadline(this) > l_now)))), jfm) {
                { return 0; }
            }
            if jr_tv(jt(jb(jt(jb(Slot__uget_maximum(this) > 0)) && jt(jb(Slot__uget_charges(this) < Slot__uget_maximum(this))))), jfm) {
                Slot__uset_charges(this, ji(Slot__uget_charges(this) + 1));
                jr_tpop(jfm);
            }
            Slot__uset_deadline(this, (jladd(l_now, Slot__uget_interval(this)) if jt(jb(Slot__uget_charges(this) < Slot__uget_maximum(this))) else 0));
            jr_tpop(jfm);
    return 0;
}
Slot__m_trigger_1 :: proc(this: i64, p_now: i64) -> i64 {
    l_now: i64 = p_now;
    jfm := jr_enter();
            if jr_tv(jt(jb(jt(jb(jt(Slot__uget_locked(this)) || jt(Slot__uget_triggered(this)))) || jt(((jb(Slot__uget_deadline(this) > l_now) if jt(jb(Slot__uget_maximum(this) == 0)) else jb(Slot__uget_charges(this) == 0)))))), jfm) {
                { return 0; }
            }
            if jr_tv(jt(jb(Slot__uget_maximum(this) > 0)), jfm) {
                Slot__uset_charges(this, ji(Slot__uget_charges(this) - 1));
                jr_tpop(jfm);
            }
            if jr_tv(jt(jb(jt(jb(Slot__uget_interval(this) > 0)) && jt(jb(Slot__uget_deadline(this) == 0)))), jfm) {
                Slot__uset_deadline(this, jladd(l_now, Slot__uget_interval(this)));
                jr_tpop(jfm);
            }
            Slot__uset_triggered(this, 1);
            jr_tpop(jfm);
    return 0;
}

