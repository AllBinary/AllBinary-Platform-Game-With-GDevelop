// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image

// jclass GDLevelSelector extends Object
// jfield GDLevelSelector positions total slots atlas showStars stars unlocked chosen page
// jref GDLevelSelector positions atlas stars
// jprivate GDLevelSelector region_6
GDLevelSelector__sinit: i64 = 0;
GDLevelSelector__sv_NONE: i64 = 0;
GDLevelSelector__sget_NONE :: proc() -> i64 { if GDLevelSelector__sinit != 1 { GDLevelSelector__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDLevelSelector__sv_NONE); }
GDLevelSelector__sset_NONE :: proc(v: i64) -> i64 { if GDLevelSelector__sinit != 1 { GDLevelSelector__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDLevelSelector__sv_NONE, v); return v; }
GDLevelSelector__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDLevelSelector__sv_NONE, GDLevelSelector__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDLevelSelector__clinit :: proc() -> i64 {
    if GDLevelSelector__sinit != 0 { return jr_classInitAgain(GDLevelSelector__sinit, "org.allbinary.game.layer.GDLevelSelector"); }
    GDLevelSelector__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDLevelSelector__sinit = 2; return 0; }
    GDLevelSelector__sbody();
    if jexc != 0 { GDLevelSelector__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDLevelSelector__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDLevelSelector__uset_stars(this, jr_newArrayR(0));
    jr_tpop(jfm);
    return 0;
}
GDLevelSelector__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDLevelSelector__initFields(this);
    jfm := jr_enter();
        GDLevelSelector__uset_positions(this, jr_newArray(0));
        jr_tpop(jfm);
        GDLevelSelector__uset_total(this, 0);
        jr_tpop(jfm);
        GDLevelSelector__uset_slots(this, 0);
        jr_tpop(jfm);
        GDLevelSelector__uset_atlas(this, jr_newArrayR(0));
        jr_tpop(jfm);
        GDLevelSelector__uset_showStars(this, 0);
        jr_tpop(jfm);
    return 0;
}
GDLevelSelector__new_0 :: proc() -> i64 {
    if GDLevelSelector__sinit != 1 { GDLevelSelector__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDLevelSelector, jsize_GDLevelSelector);
    GDLevelSelector__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDLevelSelector__init_5 :: proc(this: i64, p_resource: i64, p_count: i64, p_available: i64, p_showStars: i64, p_positions: i64) -> i64 {
    l_resource: i64 = p_resource;
    l_count: i64 = p_count;
    l_available: i64 = p_available;
    l_showStars: i64 = p_showStars;
    l_positions: i64 = p_positions;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDLevelSelector__initFields(this);
    jfm := jr_enter();
    jbody: {
        GDLevelSelector__uset_positions(this, l_positions);
        jr_tpop(jfm);
        GDLevelSelector__uset_total(this, l_count);
        jr_tpop(jfm);
        GDLevelSelector__uset_unlocked(this, l_available);
        jr_tpop(jfm);
        GDLevelSelector__uset_slots(this, ji(jidiv((jx(jr_alen(l_positions)) or_break jbody), 2) - 3));
        jr_tpop(jfm);
        GDLevelSelector__uset_showStars(this, l_showStars);
        jr_tpop(jfm);
        GDLevelSelector__uset_atlas(this, jr_arrayOfR([]i64{(jx(GDWorldImage__s_load_1(l_resource)) or_break jbody)}));
        jr_tpop(jfm);
    }
    return 0;
}
GDLevelSelector__new_5 :: proc(p_resource: i64, p_count: i64, p_available: i64, p_showStars: i64, p_positions: i64) -> i64 {
    if GDLevelSelector__sinit != 1 { GDLevelSelector__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDLevelSelector, jsize_GDLevelSelector);
    GDLevelSelector__init_5(this, p_resource, p_count, p_available, p_showStars, p_positions);
    if jexc != 0 { return 0; }
    return this;
}
GDLevelSelector__m_setStars_1 :: proc(this: i64, p_values: i64) -> i64 {
    l_values: i64 = p_values;
    jfm := jr_enter();
        GDLevelSelector__uset_stars(this, l_values);
        jr_tpop(jfm);
    return 0;
}
GDLevelSelector__m_goToLevel_1 :: proc(this: i64, p_level: i64) -> i64 {
    l_level: i64 = p_level;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDLevelSelector__uget_slots(this) > 0)), jfm) {
            GDLevelSelector__uset_page(this, (jx(jidiv(jr_lmax(0, ji(jr_lmin(l_level, GDLevelSelector__uget_total(this)) - 1)), GDLevelSelector__uget_slots(this))) or_break jbody));
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDLevelSelector__m_click_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_i < ji(GDLevelSelector__uget_slots(this) + 2))), jfm) { break; }
            l_dx: i64 = ji(l_x - jr_aget(GDLevelSelector__uget_positions(this), ji(l_i * 2)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_dy: i64 = ji(l_y - jr_aget(GDLevelSelector__uget_positions(this), ji(ji(l_i * 2) + 1)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_size: i64 = (96 if jt(jb(l_i < GDLevelSelector__uget_slots(this))) else 64);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_dx < 0)) || jt(jb(l_dy < 0)))) || jt(jb(l_dx >= l_size)))) || jt(jb(l_dy >= l_size)))), jfm) {
                { continue; }
            }
            if jr_tv(jt(jb(l_i == GDLevelSelector__uget_slots(this))), jfm) {
                GDLevelSelector__uset_page(this, jr_lmax(0, ji(GDLevelSelector__uget_page(this) - 1)));
                jr_tpop(jfm);
            } else if jr_tv(jt(jb(l_i > GDLevelSelector__uget_slots(this))), jfm) {
                if jr_tv(jt(jb(ji((ji(GDLevelSelector__uget_page(this) + 1)) * GDLevelSelector__uget_slots(this)) < GDLevelSelector__uget_total(this))), jfm) {
                    GDLevelSelector__uset_page(this, ji(GDLevelSelector__uget_page(this) + 1));
                    jr_tpop(jfm);
                }
            } else {
                l_level: i64 = ji(ji(ji(GDLevelSelector__uget_page(this) * GDLevelSelector__uget_slots(this)) + l_i) + 1);
                jr_tpop(jfm);
                if jr_tv(jt(jb(jt(jb(l_level <= GDLevelSelector__uget_unlocked(this))) && jt(jb(l_level <= GDLevelSelector__uget_total(this))))), jfm) {
                    GDLevelSelector__uset_chosen(this, l_level);
                    jr_tpop(jfm);
                }
            }
            { return 0; }
            }
        }
    return 0;
}
GDLevelSelector__m_region_6 :: proc(this: i64, p_graphics: i64, p_index: i64, p_width: i64, p_height: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_index: i64 = p_index;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        jm_drawRegion_9(l_graphics, (jx(jr_aget(GDLevelSelector__uget_atlas(this), 0)) or_break jbody), ji(jirem(l_index, 10) * 96), ji(jidiv(l_index, 10) * 96), l_width, l_height, 0, l_x, l_y, (Graphics__sget_TOP() | Graphics__sget_LEFT()));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDLevelSelector__m_paint_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_i < GDLevelSelector__uget_slots(this))), jfm) { break; }
            l_level: i64 = ji(ji(ji(GDLevelSelector__uget_page(this) * GDLevelSelector__uget_slots(this)) + l_i) + 1);
            jr_tpop(jfm);
            if jr_tv(jt(jb(l_level > GDLevelSelector__uget_total(this))), jfm) {
                { break; }
            }
            l_left: i64 = ji(l_x + jr_aget(GDLevelSelector__uget_positions(this), ji(2 * l_i)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_top: i64 = ji(l_y + jr_aget(GDLevelSelector__uget_positions(this), ji(ji(2 * l_i) + 1)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_region_6(this, l_graphics, (l_level if jt(jb(l_level <= GDLevelSelector__uget_unlocked(this))) else 0), 96, 96, l_left, l_top);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(GDLevelSelector__uget_showStars(this)), jfm) {
                l_score: i64 = (jm_intValue_0(((jx(jr_aget(GDLevelSelector__uget_stars(this), ji(l_level - 1))) or_break jbody))) if jt(jb(jt(jb(l_level <= jr_alen(GDLevelSelector__uget_stars(this)))) && jt(jb(jisa(jclass(jr_aget(GDLevelSelector__uget_stars(this), ji(l_level - 1))), jcid_Number))))) else 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_region_6(this, l_graphics, ji(ji(GDLevelSelector__uget_total(this) + 1) + jr_lmax(0, jr_lmin(3, l_score))), 91, 35, ji(l_left + 2), ji(l_top + 98));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jr_tv(jt(jb(GDLevelSelector__uget_total(this) > GDLevelSelector__uget_slots(this))), jfm) {
            jm_region_6(this, l_graphics, ji(ji(GDLevelSelector__uget_total(this) + 7) + GDLevelSelector__uget_page(this)), 96, 40, ji(l_x + jr_aget(GDLevelSelector__uget_positions(this), ji(jr_alen(GDLevelSelector__uget_positions(this)) - 2))), ji(l_y + (jx(jr_aget(GDLevelSelector__uget_positions(this), ji(jr_alen(GDLevelSelector__uget_positions(this)) - 1))) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_3 := true;
                for {
                    if !jfirst_3 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_3 = false;
                    if !jr_tv(jt(jb(l_i < 2)), jfm) { break; }
                l_offset: i64 = ji(2 * (ji(GDLevelSelector__uget_slots(this) + l_i)));
                jr_tpop(jfm);
                jm_region_6(this, l_graphics, ji(ji(GDLevelSelector__uget_total(this) + 5) + l_i), 64, 64, ji(l_x + jr_aget(GDLevelSelector__uget_positions(this), l_offset)), ji(l_y + (jx(jr_aget(GDLevelSelector__uget_positions(this), ji(l_offset + 1))) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
        }
    }
    return 0;
}

