// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport java.util.HashMap
// jimport javax.microedition.lcdui.Font
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDWorldImage
// jimport org.json.me.JSONObject

// jclass GDShopDialog extends Object
// jfield GDShopDialog items groups byId equipped balances icons bounds title counter autoEquip page offset amount last closed bought failure
// jref GDShopDialog items groups byId equipped balances icons bounds title bought failure
// jprivate GDShopDialog spendTokens_1
// jprivate GDShopDialog current_1
// jprivate GDShopDialog columns_0
// jprivate GDShopDialog rowHeight_0
// jprivate GDShopDialog capacity_0
// jprivate GDShopDialog left_1
// jprivate GDShopDialog top_1
// jprivate GDShopDialog visibleCount_0
// jprivate GDShopDialog glyph_5
// jprivate GDShopDialog paintRow_4
GDShopDialog__sinit: i64 = 0;
GDShopDialog__sv_EMPTY: i64 = 0;
GDShopDialog__sget_EMPTY :: proc() -> i64 { if GDShopDialog__sinit != 1 { GDShopDialog__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDShopDialog__sv_EMPTY); }
GDShopDialog__sset_EMPTY :: proc(v: i64) -> i64 { if GDShopDialog__sinit != 1 { GDShopDialog__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDShopDialog__sv_EMPTY, v); return v; }
GDShopDialog__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDShopDialog__sv_EMPTY, GDShopDialog__new_4(jr_str(""), 0, 0, jr_newArray(0)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDShopDialog__clinit :: proc() -> i64 {
    if GDShopDialog__sinit != 0 { return jr_classInitAgain(GDShopDialog__sinit, "org.allbinary.game.canvas.GDShopDialog"); }
    GDShopDialog__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDShopDialog__sinit = 2; return 0; }
    GDShopDialog__sbody();
    if jexc != 0 { GDShopDialog__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDShopDialog__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDShopDialog__uset_items(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDShopDialog__uset_groups(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDShopDialog__uset_byId(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDShopDialog__uset_equipped(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDShopDialog__uset_balances(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDShopDialog__uset_icons(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDShopDialog__uset_last(this, (-1));
    jr_tpop(jfm);
    GDShopDialog__uset_closed(this, (-1));
    jr_tpop(jfm);
    GDShopDialog__uset_bought(this, jr_str(""));
    jr_tpop(jfm);
    GDShopDialog__uset_failure(this, jr_str(""));
    jr_tpop(jfm);
    return 0;
}
GDShopDialog__init_4 :: proc(this: i64, p_title: i64, p_counter: i64, p_autoEquip: i64, p_bounds: i64) -> i64 {
    l_title: i64 = p_title;
    l_counter: i64 = p_counter;
    l_autoEquip: i64 = p_autoEquip;
    l_bounds: i64 = p_bounds;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDShopDialog__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
        GDShopDialog__uset_title(this, l_title);
        jr_tpop(jfm);
        GDShopDialog__uset_counter(this, l_counter);
        jr_tpop(jfm);
        GDShopDialog__uset_autoEquip(this, l_autoEquip);
        jr_tpop(jfm);
        GDShopDialog__uset_bounds(this, l_bounds);
        jr_tpop(jfm);
    return 0;
}
GDShopDialog__new_4 :: proc(p_title: i64, p_counter: i64, p_autoEquip: i64, p_bounds: i64) -> i64 {
    if GDShopDialog__sinit != 1 { GDShopDialog__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDShopDialog, jsize_GDShopDialog);
    GDShopDialog__init_4(this, p_title, p_counter, p_autoEquip, p_bounds);
    if jexc != 0 { return 0; }
    return this;
}
GDShopDialog__m_icon_2 :: proc(this: i64, p_key: i64, p_texture: i64) -> i64 {
    l_key: i64 = p_key;
    l_texture: i64 = p_texture;
    jfm := jr_enter();
        jm_put_2(GDShopDialog__uget_icons(this), l_key, l_texture);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDShopDialog__m_money_1 :: proc(this: i64, p_currency: i64) -> i64 {
    l_currency: i64 = p_currency;
    jfm := jr_enter();
        { return jr_tv(jm_intValue_0(jm_getOrDefault_2(GDShopDialog__uget_balances(this), l_currency, Integer__s_valueOf_1(0))), jfm); }
    return 0;
}
GDShopDialog__m_amount_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDShopDialog__uget_amount(this), jfm); }
    return 0;
}
GDShopDialog__m_count_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_size_0(GDShopDialog__uget_items(this)), jfm); }
    return 0;
}
GDShopDialog__m_level_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
    jbody: {
        { return jr_tv((jgetf_level(jm_get_1(GDShopDialog__uget_byId(this), l_id)) if jt((jx(jm_containsKey_1(GDShopDialog__uget_byId(this), l_id)) or_break jbody)) else 0), jfm); }
    }
    return 0;
}
GDShopDialog__m_image_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
    jbody: {
        { return jr_ret((jgetf_icon(jm_get_1(GDShopDialog__uget_byId(this), l_id)) if jt((jx(jm_containsKey_1(GDShopDialog__uget_byId(this), l_id)) or_break jbody)) else jr_str("")), jfm); }
    }
    return 0;
}
GDShopDialog__m_equipped_1 :: proc(this: i64, p_group: i64) -> i64 {
    l_group: i64 = p_group;
    jfm := jr_enter();
        { return jr_ret(jm_getOrDefault_2(GDShopDialog__uget_equipped(this), l_group, jr_str("")), jfm); }
    return 0;
}
GDShopDialog__m_failure_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDShopDialog__uget_failure(this), jfm); }
    return 0;
}
GDShopDialog__m_bought_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDShopDialog__uget_bought(this), jfm); }
    return 0;
}
GDShopDialog__m_closed_1 :: proc(this: i64, p_frame: i64) -> i64 {
    l_frame: i64 = p_frame;
    jfm := jr_enter();
        { return jr_tv(jb(GDShopDialog__uget_closed(this) == l_frame), jfm); }
    return 0;
}
GDShopDialog__m_known_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
        { return jr_tv(jm_containsKey_1(GDShopDialog__uget_byId(this), l_id), jfm); }
    return 0;
}
GDShopDialog__m_item_1 :: proc(this: i64, p_id: i64) -> i64 {
    l_id: i64 = p_id;
    jfm := jr_enter();
        { return jr_ret(jm_get_1(GDShopDialog__uget_byId(this), l_id), jfm); }
    return 0;
}
GDShopDialog__m_money_2 :: proc(this: i64, p_currency: i64, p_total: i64) -> i64 {
    l_currency: i64 = p_currency;
    l_total: i64 = p_total;
    jfm := jr_enter();
        jm_put_2(GDShopDialog__uget_balances(this), l_currency, Integer__s_valueOf_1(jr_lmax(0, l_total)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDShopDialog__m_amount_1 :: proc(this: i64, p_total: i64) -> i64 {
    l_total: i64 = p_total;
    jfm := jr_enter();
        GDShopDialog__uset_amount(this, jr_lmax(0, l_total));
        jr_tpop(jfm);
    return 0;
}
GDShopDialog__m_reset_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        jm_clear_0(GDShopDialog__uget_items(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDShopDialog__uget_groups(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDShopDialog__uget_byId(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDShopDialog__uget_equipped(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDShopDialog__uget_balances(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDShopDialog__uset_amount(this, 0);
        jr_tpop(jfm);
        GDShopDialog__uset_closed(this, (-1));
        jr_tpop(jfm);
        GDShopDialog__uset_last(this, (-1));
        jr_tpop(jfm);
        GDShopDialog__uset_bought(this, jr_str(""));
        jr_tpop(jfm);
        GDShopDialog__uset_failure(this, jr_str(""));
        jr_tpop(jfm);
        jm_setVisible_1(l_layer, GDShopDialog__uget_counter(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDShopDialog__m_add_6 :: proc(this: i64, p_id: i64, p_title: i64, p_description: i64, p_price: i64, p_icon: i64, p_category: i64) -> i64 {
    l_id: i64 = p_id;
    l_title: i64 = p_title;
    l_description: i64 = p_description;
    l_price: i64 = p_price;
    l_icon: i64 = p_icon;
    l_category: i64 = p_category;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt((jx(jm_isEmpty_0(l_id)) or_break jbody)) || jt((jx(jm_containsKey_1(GDShopDialog__uget_byId(this), l_id)) or_break jbody)))), jfm) {
            { return 0; }
        }
        l_item: i64 = jr_own(Item__new_6(l_id, l_title, l_description, l_price, l_icon, l_category)); defer jr_ldrop(&l_item);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(GDShopDialog__uget_items(this), l_item);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDShopDialog__uget_byId(this), l_id, l_item);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_contains_1(GDShopDialog__uget_groups(this), l_category)) or_break jbody))), jfm) {
            jm_add_1(GDShopDialog__uget_groups(this), l_category);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDShopDialog__m_equip_1 :: proc(this: i64, p_item: i64) -> i64 {
    l_item: i64 = p_item;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt((jx(jgetf_equip(l_item)) or_break jbody)) && jt(jb((jx(jgetf_level(l_item)) or_break jbody) > 0)))), jfm) {
            jm_put_2(GDShopDialog__uget_equipped(this), jgetf_category(l_item), (jx(jgetf_id(l_item)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDShopDialog__m_save_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_data: i64 = jr_own(JSONObject__new_0()); defer jr_ldrop(&l_data);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_1 := jr_own(GDShopDialog__uget_items(this)); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jiterator_1 := jr_own(jm_iterator_0(jiterable_1)); defer jr_ldrop(&jiterator_1); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_1), jfm) != 0 {
                l_item: i64 = jr_own(jm_next_0(jiterator_1)); defer jr_ldrop(&l_item); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb((jx(jgetf_level(l_item)) or_break jbody) <= 0)), jfm) {
                { continue; }
            }
            l_state: i64 = jr_own(JSONObject__new_0()); defer jr_ldrop(&l_state);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_d_2(l_state, jr_str("level"), (jx(jgetf_level(l_item)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_b_2(l_state, jr_str("equipped"), (jx(jm_equals_1(jgetf_id(l_item), (jx(jm_equipped_1(this, (jx(jgetf_category(l_item)) or_break jbody))) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_g_2(l_data, (jx(jgetf_id(l_item)) or_break jbody), l_state);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_ret(jm_toString_0(l_data), jfm); }
    }
    return 0;
}
GDShopDialog__m_load_1 :: proc(this: i64, p_saved: i64) -> i64 {
    l_saved: i64 = p_saved;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isEmpty_0(l_saved)) or_break jbody)), jfm) {
            { return 0; }
        }
        l_data: i64 = jr_own(JSONObject__new_c_1(l_saved)); defer jr_ldrop(&l_data);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_2 := jr_own(GDShopDialog__uget_items(this)); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
            jiterator_2 := jr_own(jm_iterator_0(jiterable_2)); defer jr_ldrop(&jiterator_2); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_2), jfm) != 0 {
                l_item: i64 = jr_own(jm_next_0(jiterator_2)); defer jr_ldrop(&l_item); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jnot((jx(jm_has_1(l_data, (jx(jgetf_id(l_item)) or_break jbody))) or_break jbody))), jfm) {
                { continue; }
            }
            l_fields: i64 = jr_own(jm_getJSONObject_1(l_data, (jx(jgetf_id(l_item)) or_break jbody))); defer jr_ldrop(&l_fields);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_level(l_item, jr_lmax(0, (jx(jm_getInt_1(l_fields, jr_str("level"))) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_getBoolean_1(l_fields, jr_str("equipped"))) or_break jbody)), jfm) {
                jm_equip_1(this, l_item);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDShopDialog__m_open_2 :: proc(this: i64, p_layer: i64, p_frame: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_frame: i64 = p_frame;
    jfm := jr_enter();
        GDShopDialog__uset_page(this, 0);
        jr_tpop(jfm);
        GDShopDialog__uset_offset(this, 0);
        jr_tpop(jfm);
        GDShopDialog__uset_bought(this, jr_str(""));
        jr_tpop(jfm);
        GDShopDialog__uset_failure(this, jr_str(""));
        jr_tpop(jfm);
        GDShopDialog__uset_last(this, l_frame);
        jr_tpop(jfm);
        GDShopDialog__uset_closed(this, (-1));
        jr_tpop(jfm);
        jm_setVisible_1(l_layer, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDShopDialog__m_spendTokens_1 :: proc(this: i64, p_item: i64) -> i64 {
    l_item: i64 = jr_own(p_item); defer jr_ldrop(&l_item);
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jgetf_locked(l_item)) or_break jbody)), jfm) {
            GDShopDialog__uset_failure(this, jr_str("Locked"));
            jr_tpop(jfm);
            { return 0; }
        }
        if jr_tv(jt((jx(jm_maxed_0(l_item)) or_break jbody)), jfm) {
            if jr_tv(jt((jx(jgetf_equip(l_item)) or_break jbody)), jfm) {
                jm_equip_1(this, l_item);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                GDShopDialog__uset_failure(this, jr_str("MaxLevel"));
                jr_tpop(jfm);
            }
            { return 0; }
        }
        l_funds: i64 = jm_money_1(this, (jx(jgetf_currency(l_item)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_price: i64 = jm_price_0(l_item);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_funds < l_price)), jfm) {
            GDShopDialog__uset_failure(this, jr_str("NotEnoughMoney"));
            jr_tpop(jfm);
            { return 0; }
        }
        jm_money_2(this, (jx(jgetf_currency(l_item)) or_break jbody), ji(l_funds - l_price));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_level(l_item, ji(jgetf_level(l_item) + 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(GDShopDialog__uget_autoEquip(this)), jfm) {
            jm_equip_1(this, l_item);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDShopDialog__uset_bought(this, (jx(jgetf_id(l_item)) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDShopDialog__m_current_1 :: proc(this: i64, p_item: i64) -> i64 {
    l_item: i64 = p_item;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt((jx(jm_isEmpty_0(GDShopDialog__uget_groups(this))) or_break jbody)) || jt(jm_equals_1(jm_get_1(GDShopDialog__uget_groups(this), GDShopDialog__uget_page(this)), (jx(jgetf_category(l_item)) or_break jbody)))), jfm); }
    }
    return 0;
}
GDShopDialog__m_columns_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jr_lmax(1, jr_aget(GDShopDialog__uget_bounds(this), 2)), jfm); }
    return 0;
}
GDShopDialog__m_rowHeight_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv((jr_lmin(jr_aget(GDShopDialog__uget_bounds(this), 8), jidiv((ji(jr_aget(GDShopDialog__uget_bounds(this), 20) - jr_aget(GDShopDialog__uget_bounds(this), 3))), 2)) if jt(jb(jm_columns_0(this) > 1)) else jr_aget(GDShopDialog__uget_bounds(this), 8)), jfm); }
    return 0;
}
GDShopDialog__m_capacity_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji(jm_columns_0(this) * jr_lmax(1, jidiv((ji(jr_aget(GDShopDialog__uget_bounds(this), 20) + (jx(jr_aget(GDShopDialog__uget_bounds(this), 3)) or_break jbody))), (ji(jm_rowHeight_0(this) + jr_aget(GDShopDialog__uget_bounds(this), 3)))))), jfm); }
    }
    return 0;
}
GDShopDialog__m_left_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jr_aget(GDShopDialog__uget_bounds(this), 5)) or_break jbody) + ji(jirem(l_index, jm_columns_0(this)) * (ji(jr_aget(GDShopDialog__uget_bounds(this), 7) + jr_aget(GDShopDialog__uget_bounds(this), 4))))), jfm); }
    }
    return 0;
}
GDShopDialog__m_top_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jr_aget(GDShopDialog__uget_bounds(this), 6)) or_break jbody) + ji((jx(jidiv(l_index, jm_columns_0(this))) or_break jbody) * (ji(jm_rowHeight_0(this) + jr_aget(GDShopDialog__uget_bounds(this), 3))))), jfm); }
    }
    return 0;
}
GDShopDialog__m_visibleCount_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_size: i64 = 0;
        if true {
            jiterable_3 := jr_own(GDShopDialog__uget_items(this)); defer jr_ldrop(&jiterable_3); jr_tpop(jfm);
            jiterator_3 := jr_own(jm_iterator_0(jiterable_3)); defer jr_ldrop(&jiterator_3); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_3), jfm) != 0 {
                l_item: i64 = jr_own(jm_next_0(jiterator_3)); defer jr_ldrop(&l_item); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_current_1(this, l_item)) or_break jbody)), jfm) {
                l_size = ji(l_size + 1);
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(l_size, jfm); }
    }
    return 0;
}
GDShopDialog__m_input_2 :: proc(this: i64, p_state: i64, p_layer: i64) -> i64 {
    l_state: i64 = p_state;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(GDShopDialog__uget_counter(this)) || jt(jb(GDShopDialog__uget_last(this) == (jx(jm_frameIndex_0(l_state)) or_break jbody))))), jfm) {
            { return 0; }
        }
        GDShopDialog__uset_last(this, (jx(jm_frameIndex_0(l_state)) or_break jbody));
        jr_tpop(jfm);
        GDShopDialog__uset_bought(this, jr_str(""));
        jr_tpop(jfm);
        GDShopDialog__uset_failure(this, jr_str(""));
        jr_tpop(jfm);
        if jr_tv(jt(jnot((jx(jm_isVisible_0(l_layer)) or_break jbody))), jfm) {
            { return 0; }
        }
        l_x: i64 = jm_dialogCoordinate_2(l_state, l_layer, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = jm_dialogCoordinate_2(l_state, l_layer, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jm_justPressed_1(l_state, jr_str("Escape"))) or_break jbody)) || jt((jb(jt(jb(jt(jb(jt(jb(l_x >= (jx(jr_aget(GDShopDialog__uget_bounds(this), 13)) or_break jbody))) && jt(jb(l_x < ji(jr_aget(GDShopDialog__uget_bounds(this), 13) + (jx(jr_aget(GDShopDialog__uget_bounds(this), 15)) or_break jbody)))))) && jt(jb(l_y >= (jx(jr_aget(GDShopDialog__uget_bounds(this), 14)) or_break jbody))))) && jt(jb(l_y < ji(jr_aget(GDShopDialog__uget_bounds(this), 14) + (jx(jr_aget(GDShopDialog__uget_bounds(this), 16)) or_break jbody))))))))), jfm) {
            GDShopDialog__uset_closed(this, GDShopDialog__uget_last(this));
            jr_tpop(jfm);
            jm_setVisible_1(l_layer, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb((jx(jm_size_0(GDShopDialog__uget_groups(this))) or_break jbody) > 1)) && jt(jb(l_x >= (jx(jr_aget(GDShopDialog__uget_bounds(this), 9)) or_break jbody))))) && jt(jb(l_y >= (jx(jr_aget(GDShopDialog__uget_bounds(this), 10)) or_break jbody))))) && jt(jb(l_y < ji(jr_aget(GDShopDialog__uget_bounds(this), 10) + (jx(jr_aget(GDShopDialog__uget_bounds(this), 12)) or_break jbody)))))), jfm) {
            l_tab: i64 = jidiv((ji(l_x - jr_aget(GDShopDialog__uget_bounds(this), 9))), (ji(jr_aget(GDShopDialog__uget_bounds(this), 11) + jr_aget(GDShopDialog__uget_bounds(this), 4))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_tab < (jx(jm_size_0(GDShopDialog__uget_groups(this))) or_break jbody))), jfm) {
                GDShopDialog__uset_page(this, l_tab);
                jr_tpop(jfm);
                GDShopDialog__uset_offset(this, 0);
                jr_tpop(jfm);
            }
            { return 0; }
        }
        l_size: i64 = jm_visibleCount_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_size > (jx(jm_capacity_0(this)) or_break jbody))), jfm) {
            l_edge: i64 = jb(jt(jb(jt(jb(l_x >= ji(jr_aget(GDShopDialog__uget_bounds(this), 0) - 66))) && jt(jb(l_x < jr_aget(GDShopDialog__uget_bounds(this), 0))))) && jt(jb(l_y >= jr_aget(GDShopDialog__uget_bounds(this), 6))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt((jx(jm_justPressed_1(l_state, jr_str("Up"))) or_break jbody)) || jt((jb(jt(l_edge) && jt(jb(l_y < jidiv((jx(jr_aget(GDShopDialog__uget_bounds(this), 1)) or_break jbody), 2)))))))), jfm) {
                GDShopDialog__uset_offset(this, jr_lmax(0, ji(GDShopDialog__uget_offset(this) - (jx(jm_columns_0(this)) or_break jbody))));
                jr_tpop(jfm);
                { return 0; }
            }
            if jr_tv(jt(jb(jt((jx(jm_justPressed_1(l_state, jr_str("Down"))) or_break jbody)) || jt(l_edge))), jfm) {
                if jr_tv(jt(jb(ji(GDShopDialog__uget_offset(this) + (jx(jm_capacity_0(this)) or_break jbody)) < l_size)), jfm) {
                    GDShopDialog__uset_offset(this, ji(GDShopDialog__uget_offset(this) + (jx(jm_columns_0(this)) or_break jbody)));
                    jr_tpop(jfm);
                }
                { return 0; }
            }
        }
        if jr_tv(jt(jb(jt(jb(l_x < 0)) || jt(jb(l_y < 0)))), jfm) {
            { return 0; }
        }
        l_available: i64 = 0;
        if true {
            jiterable_4 := jr_own(GDShopDialog__uget_items(this)); defer jr_ldrop(&jiterable_4); jr_tpop(jfm);
            jiterator_4 := jr_own(jm_iterator_0(jiterable_4)); defer jr_ldrop(&jiterator_4); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_4), jfm) != 0 {
                l_item: i64 = jr_own(jm_next_0(jiterator_4)); defer jr_ldrop(&l_item); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jnot((jx(jm_current_1(this, l_item)) or_break jbody))), jfm) {
                { continue; }
            }
            l_index: i64 = ji(jr_postinc(&l_available) - GDShopDialog__uget_offset(this));
            jr_tpop(jfm);
            if jr_tv(jt(jb(l_index < 0)), jfm) {
                { continue; }
            }
            if jr_tv(jt(jb(l_index >= (jx(jm_capacity_0(this)) or_break jbody))), jfm) {
                { break; }
            }
            l_left: i64 = jm_left_1(this, l_index);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_top: i64 = jm_top_1(this, l_index);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_x >= l_left)) && jt(jb(l_x < ji(l_left + (jx(jr_aget(GDShopDialog__uget_bounds(this), 7)) or_break jbody)))))) && jt(jb(l_y >= l_top)))) && jt(jb(l_y < ji(l_top + (jx(jm_rowHeight_0(this)) or_break jbody)))))), jfm) {
                jm_spendTokens_1(this, l_item);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDShopDialog__m_glyph_5 :: proc(this: i64, p_g: i64, p_key: i64, p_x: i64, p_y: i64, p_size: i64) -> i64 {
    l_g: i64 = p_g;
    l_key: i64 = p_key;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_size: i64 = p_size;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_containsKey_1(GDShopDialog__uget_icons(this), l_key)) or_break jbody)), jfm) {
            jm_draw_6((jx(jr_aget(jm_get_1(GDShopDialog__uget_icons(this), l_key), 0)) or_break jbody), l_g, l_x, l_y, 0, l_size, l_size);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDShopDialog__m_paintRow_4 :: proc(this: i64, p_g: i64, p_item: i64, p_left: i64, p_top: i64) -> i64 {
    l_g: i64 = p_g;
    l_item: i64 = p_item;
    l_left: i64 = p_left;
    l_top: i64 = p_top;
    jfm := jr_enter();
    jbody: {
        l_w: i64 = jr_aget(GDShopDialog__uget_bounds(this), 7);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_h: i64 = jm_rowHeight_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDSettingsDialog__s_box_6(l_g, l_left, l_top, l_w, l_h, (0x503b54 if jt((jx(jgetf_locked(l_item)) or_break jbody)) else 0x283f5e));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_state: i64 = jr_own((jgetf_lockReason(l_item) if jt((jx(jgetf_locked(l_item)) or_break jbody)) else (((jr_str("Equipped") if jt(jm_equals_1(jgetf_id(l_item), (jx(jm_equipped_1(this, (jx(jgetf_category(l_item)) or_break jbody))) or_break jbody))) else (jr_str("Equip") if jt(jgetf_equip(l_item)) else jr_str("Owned")))) if jt((jx(jm_maxed_0(l_item)) or_break jbody)) else jr_concat(jr_concat(jr_strOfLong(jm_price_0(l_item)), jr_str(" ")), jgetf_currency(l_item))))); defer jr_ldrop(&l_state);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jm_columns_0(this)) or_break jbody) == 1)), jfm) {
            jm_glyph_5(this, l_g, (jx(jgetf_icon(l_item)) or_break jbody), ji(l_left + 14), ji(l_top + jidiv((ji(l_h - 54)), 2)), 54);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDSettingsDialog__s_text_5(l_g, jr_concat(jgetf_title(l_item), ((jr_concat(jr_concat(jr_concat(jr_str("   "), jr_strOfLong(jgetf_level(l_item))), jr_str("/")), jr_strOfLong((jx(jgetf_max(l_item)) or_break jbody))) if jt(jb((jx(jgetf_max(l_item)) or_break jbody) > 1)) else jr_str("")))), ji(l_left + 86), ji(l_top + jidiv(l_h, 3)), 0xffffff);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDSettingsDialog__s_text_5(l_g, (jx(jgetf_description(l_item)) or_break jbody), ji(l_left + 86), ji(l_top + jidiv(ji(2 * l_h), 3)), 0x99c4ef);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDSettingsDialog__s_box_6(l_g, ji(ji(l_left + l_w) - 177), ji(l_top + 16), 158, ji(l_h - 32), (0x7e4863 if jt((jx(jgetf_locked(l_item)) or_break jbody)) else 0x1b7260));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDSettingsDialog__s_center_4(l_g, l_state, ji(ji(l_left + l_w) - 98), ji(l_top + jidiv(l_h, 2)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            l_center: i64 = ji(l_left + jidiv(l_w, 2));
            jr_tpop(jfm);
            jm_glyph_5(this, l_g, (jx(jgetf_icon(l_item)) or_break jbody), ji(l_center - 40), ji(l_top + 22), 80);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDSettingsDialog__s_center_4(l_g, (jx(jgetf_title(l_item)) or_break jbody), l_center, ji(l_top + 122));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDSettingsDialog__s_box_6(l_g, ji(l_left + 8), ji(ji(l_top + l_h) - 63), ji(l_w - 16), 50, 0x1b7260);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDSettingsDialog__s_center_4(l_g, l_state, l_center, ji(ji(l_top + l_h) - 38));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDShopDialog__s_paintNotice_4 :: proc(p_g: i64, p_x: i64, p_y: i64, p_message: i64) -> i64 {
    if GDShopDialog__sinit != 1 { GDShopDialog__clinit(); if jexc != 0 { return 0; } }
    l_g: i64 = p_g;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_message: i64 = p_message;
    jfm := jr_enter();
        l_font: i64 = jr_own(jm_getFont_0(l_g)); defer jr_ldrop(&l_font);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_color: i64 = jm_getColor_0(l_g);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jfin_5: {
        jtry_5: {
            jm_setFont_1(l_g, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), 26)) or_break jtry_5));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_5; }
            l_w: i64 = ji(jm_stringWidth_1((jx(jm_getFont_0(l_g)) or_break jtry_5), l_message) + 22);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_5; }
            GDSettingsDialog__s_box_6(l_g, ji(l_x - jidiv(l_w, 2)), ji(l_y - 20), l_w, 40, 0x18354e);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_5; }
            GDSettingsDialog__s_center_4(l_g, l_message, l_x, l_y);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_5; }
        }
        }
        if true {
            jsave_5 := jr_excTake(); defer jr_ldrop(&jsave_5); jr_tpop(jfm);
            jm_setFont_1(l_g, l_font);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setColor_1(l_g, l_color);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_5; jsave_5 = 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDShopDialog__m_paint_3 :: proc(this: i64, p_g: i64, p_x: i64, p_y: i64) -> i64 {
    l_g: i64 = p_g;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        l_original: i64 = jr_own(jm_getFont_0(l_g)); defer jr_ldrop(&l_original);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_color: i64 = jm_getColor_0(l_g);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_width: i64 = jr_aget(GDShopDialog__uget_bounds(this), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = jr_aget(GDShopDialog__uget_bounds(this), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jgo_7: i64 = 0;
        jret_7: i64 = 0;
        jfin_7: {
        jtry_7: {
            jm_setFont_1(l_g, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), 22)) or_break jtry_7));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            if jr_tv(jt(GDShopDialog__uget_counter(this)), jfm) {
                GDSettingsDialog__s_box_6(l_g, ji(l_x + 5), ji(l_y + 5), ji(l_width - 10), ji(l_height - 10), 0x162944);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                jm_glyph_5(this, l_g, GDShopDialog__uget_title(this), ji(l_x + 13), ji(l_y + 7), 32);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                GDSettingsDialog__s_text_5(l_g, (jx(jr_strOfLong(GDShopDialog__uget_amount(this))) or_break jtry_7), ji(l_x + 51), ji(l_y + jidiv(l_height, 2)), 0xffffff);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                { jret_7 = 0; jgo_7 = 1; break jfin_7; }
            }
            GDSettingsDialog__s_box_6(l_g, ji(l_x + 15), ji(l_y + 15), ji(l_width - 30), ji(l_height - 30), 0x18263a);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            jm_setFont_1(l_g, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), 30)) or_break jtry_7));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            GDSettingsDialog__s_text_5(l_g, GDShopDialog__uget_title(this), ji(l_x + (jx(jr_aget(GDShopDialog__uget_bounds(this), 5)) or_break jtry_7)), ji(l_y + 64), 0xffffff);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            jm_setFont_1(l_g, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), 22)) or_break jtry_7));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            GDSettingsDialog__s_text_5(l_g, jr_concat(jr_concat(jr_concat(jr_str("Coins "), jr_strOfLong((jx(jm_money_1(this, jr_str("Coins"))) or_break jtry_7))), jr_str("     Gems ")), jr_strOfLong((jx(jm_money_1(this, jr_str("Gems"))) or_break jtry_7))), ji(l_x + jidiv(l_width, 2)), ji(l_y + 64), 0xfadb77);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            GDSettingsDialog__s_box_6(l_g, ji(l_x + jr_aget(GDShopDialog__uget_bounds(this), 13)), ji(l_y + jr_aget(GDShopDialog__uget_bounds(this), 14)), jr_aget(GDShopDialog__uget_bounds(this), 15), (jx(jr_aget(GDShopDialog__uget_bounds(this), 16)) or_break jtry_7), 0x9b4564);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            GDSettingsDialog__s_center_4(l_g, jr_str("X"), ji(ji(l_x + jr_aget(GDShopDialog__uget_bounds(this), 13)) + jidiv(jr_aget(GDShopDialog__uget_bounds(this), 15), 2)), ji(ji(l_y + jr_aget(GDShopDialog__uget_bounds(this), 14)) + jidiv((jx(jr_aget(GDShopDialog__uget_bounds(this), 16)) or_break jtry_7), 2)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            if jr_tv(jt(jb((jx(jm_size_0(GDShopDialog__uget_groups(this))) or_break jtry_7) > 1)), jfm) {
                if true {
                    l_i: i64 = 0; jr_tpop(jfm);
                    jfirst_9 := true;
                    for {
                        if !jfirst_9 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_9 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDShopDialog__uget_groups(this))) or_break jtry_7))), jfm) { break; }
                    l_tab: i64 = ji(ji(l_x + jr_aget(GDShopDialog__uget_bounds(this), 9)) + ji(l_i * (ji(jr_aget(GDShopDialog__uget_bounds(this), 11) + jr_aget(GDShopDialog__uget_bounds(this), 4)))));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_7; }
                    GDSettingsDialog__s_box_6(l_g, l_tab, ji(l_y + jr_aget(GDShopDialog__uget_bounds(this), 10)), jr_aget(GDShopDialog__uget_bounds(this), 11), (jx(jr_aget(GDShopDialog__uget_bounds(this), 12)) or_break jtry_7), (0x3574aa if jt(jb(GDShopDialog__uget_page(this) == l_i)) else 0x324763));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_7; }
                    GDSettingsDialog__s_center_4(l_g, jm_get_1(GDShopDialog__uget_groups(this), l_i), ji(l_tab + jidiv(jr_aget(GDShopDialog__uget_bounds(this), 11), 2)), ji(ji(l_y + jr_aget(GDShopDialog__uget_bounds(this), 10)) + jidiv((jx(jr_aget(GDShopDialog__uget_bounds(this), 12)) or_break jtry_7), 2)));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_7; }
                    }
                }
            }
            l_available: i64 = 0;
            if true {
                jiterable_10 := jr_own(GDShopDialog__uget_items(this)); defer jr_ldrop(&jiterable_10); jr_tpop(jfm);
                jiterator_10 := jr_own(jm_iterator_0(jiterable_10)); defer jr_ldrop(&jiterator_10); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_10), jfm) != 0 {
                    l_item: i64 = jr_own(jm_next_0(jiterator_10)); defer jr_ldrop(&l_item); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jnot((jx(jm_current_1(this, l_item)) or_break jtry_7))), jfm) {
                    { continue; }
                }
                l_index: i64 = ji(jr_postinc(&l_available) - GDShopDialog__uget_offset(this));
                jr_tpop(jfm);
                if jr_tv(jt(jb(l_index < 0)), jfm) {
                    { continue; }
                }
                if jr_tv(jt(jb(l_index >= (jx(jm_capacity_0(this)) or_break jtry_7))), jfm) {
                    { break; }
                }
                jm_paintRow_4(this, l_g, l_item, ji(l_x + (jx(jm_left_1(this, l_index)) or_break jtry_7)), ji(l_y + (jx(jm_top_1(this, l_index)) or_break jtry_7)));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                }
            }
            if jexc != 0 { break jtry_7; }
            l_count: i64 = jm_visibleCount_0(this);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            if jr_tv(jt(jb(l_count > (jx(jm_capacity_0(this)) or_break jtry_7))), jfm) {
                l_edge: i64 = ji(ji(l_x + l_width) - 61);
                jr_tpop(jfm);
                GDSettingsDialog__s_box_6(l_g, l_edge, ji(l_y + (jx(jr_aget(GDShopDialog__uget_bounds(this), 6)) or_break jtry_7)), 39, 50, 0x316eaf);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                GDSettingsDialog__s_center_4(l_g, jr_str("^"), ji(l_edge + 20), ji(ji(l_y + (jx(jr_aget(GDShopDialog__uget_bounds(this), 6)) or_break jtry_7)) + 25));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                GDSettingsDialog__s_box_6(l_g, l_edge, ji(ji(l_y + l_height) - 89), 39, 50, 0x316eaf);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                GDSettingsDialog__s_center_4(l_g, jr_str("v"), ji(l_edge + 20), ji(ji(l_y + l_height) - 64));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                GDSettingsDialog__s_text_5(l_g, jr_concat(jr_concat(jr_concat(jr_concat(jr_strOfLong((ji(GDShopDialog__uget_offset(this) + 1))), jr_str(" - ")), jr_strOfLong(jr_lmin(l_count, ji(GDShopDialog__uget_offset(this) + jm_capacity_0(this))))), jr_str(" / ")), jr_strOfLong(l_count)), ji(l_x + (jx(jr_aget(GDShopDialog__uget_bounds(this), 5)) or_break jtry_7)), ji(l_y + 139), 0xb5deff);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
            }
        }
        }
        if true {
            jsave_7 := jr_excTake(); defer jr_ldrop(&jsave_7); jr_tpop(jfm);
            jm_setFont_1(l_g, l_original);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setColor_1(l_g, l_color);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_7; jsave_7 = 0; }
        }
        if jexc != 0 { return 0; }
        if jgo_7 == 1 { return jret_7; }
    return 0;
}

// jclass Item extends Object
// jfield Item id title description icon category base currency lockReason multiplier level max equip locked
// jref Item id title description icon category currency lockReason
// jouter Item GDShopDialog
Item__sinit: i64 = 0;
Item__clinit :: proc() -> i64 {
    if Item__sinit != 0 { return jr_classInitAgain(Item__sinit, "org.allbinary.game.canvas.GDShopDialog$Item"); }
    Item__sinit = 1;
    Object__clinit();
    if jexc != 0 { Item__sinit = 2; }
    return 0;
}
Item__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Item__uset_currency(this, jr_str("Coins"));
    jr_tpop(jfm);
    Item__uset_lockReason(this, jr_str(""));
    jr_tpop(jfm);
    Item__uset_multiplier(this, jd(1.0));
    jr_tpop(jfm);
    Item__uset_max(this, 1);
    jr_tpop(jfm);
    return 0;
}
Item__init_6 :: proc(this: i64, p_id: i64, p_title: i64, p_description: i64, p_price: i64, p_icon: i64, p_category: i64) -> i64 {
    l_id: i64 = p_id;
    l_title: i64 = p_title;
    l_description: i64 = p_description;
    l_price: i64 = p_price;
    l_icon: i64 = p_icon;
    l_category: i64 = p_category;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Item__initFields(this);
    jfm := jr_enter();
            Item__uset_id(this, l_id);
            jr_tpop(jfm);
            Item__uset_title(this, l_title);
            jr_tpop(jfm);
            Item__uset_description(this, l_description);
            jr_tpop(jfm);
            Item__uset_base(this, jr_lmax(0, l_price));
            jr_tpop(jfm);
            Item__uset_icon(this, l_icon);
            jr_tpop(jfm);
            Item__uset_category(this, l_category);
            jr_tpop(jfm);
    return 0;
}
Item__new_6 :: proc(p_id: i64, p_title: i64, p_description: i64, p_price: i64, p_icon: i64, p_category: i64) -> i64 {
    if Item__sinit != 1 { Item__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Item, jsize_Item);
    Item__init_6(this, p_id, p_title, p_description, p_price, p_icon, p_category);
    if jexc != 0 { return 0; }
    return this;
}
Item__m_price_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
            { return jr_tv(ji(jr_lmin(Integer__sget_MAX_VALUE(), Math__s_round_1(jd(jf(jl2d(Item__uget_base(this))) * jf(Math__s_pow_2(Item__uget_multiplier(this), jl2d(Item__uget_level(this)))))))), jfm); }
    return 0;
}
Item__m_maxed_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
            { return jr_tv(jb(jt(jb(Item__uget_max(this) > 0)) && jt(jb(Item__uget_level(this) >= Item__uget_max(this)))), jfm); }
    return 0;
}

