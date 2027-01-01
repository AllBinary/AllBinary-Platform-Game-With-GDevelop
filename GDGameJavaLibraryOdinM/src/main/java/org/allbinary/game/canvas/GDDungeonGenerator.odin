// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport java.util.HashMap
// jimport java.util.Random
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject

// jclass GDDungeonGenerator extends Object
// jfield GDDungeonGenerator random width height tiles rooms steps restarts
// jref GDDungeonGenerator random tiles rooms
// jprivate GDDungeonGenerator range_2
// jprivate GDDungeonGenerator free_4
// jprivate GDDungeonGenerator join_3
GDDungeonGenerator__sinit: i64 = 0;
GDDungeonGenerator__sv_CORRIDOR: i64 = 0;
GDDungeonGenerator__sget_CORRIDOR :: proc() -> i64 { return (-1); }
GDDungeonGenerator__sset_CORRIDOR :: proc(v: i64) -> i64 { if GDDungeonGenerator__sinit != 1 { GDDungeonGenerator__clinit(); if jexc != 0 { return 0; } } GDDungeonGenerator__sv_CORRIDOR = v; return v; }
GDDungeonGenerator__sv_FLOOR: i64 = 0;
GDDungeonGenerator__sget_FLOOR :: proc() -> i64 { return (-2); }
GDDungeonGenerator__sset_FLOOR :: proc(v: i64) -> i64 { if GDDungeonGenerator__sinit != 1 { GDDungeonGenerator__clinit(); if jexc != 0 { return 0; } } GDDungeonGenerator__sv_FLOOR = v; return v; }
GDDungeonGenerator__sv_MAX_CELLS: i64 = 0;
GDDungeonGenerator__sget_MAX_CELLS :: proc() -> i64 { return 65536; }
GDDungeonGenerator__sset_MAX_CELLS :: proc(v: i64) -> i64 { if GDDungeonGenerator__sinit != 1 { GDDungeonGenerator__clinit(); if jexc != 0 { return 0; } } GDDungeonGenerator__sv_MAX_CELLS = v; return v; }
GDDungeonGenerator__clinit :: proc() -> i64 {
    if GDDungeonGenerator__sinit != 0 { return jr_classInitAgain(GDDungeonGenerator__sinit, "org.allbinary.game.canvas.GDDungeonGenerator"); }
    GDDungeonGenerator__sinit = 1;
    Object__clinit();
    jfm := jr_enter();
    GDDungeonGenerator__sv_CORRIDOR = (-1);
    jr_tpop(jfm);
    GDDungeonGenerator__sv_FLOOR = (-2);
    jr_tpop(jfm);
    GDDungeonGenerator__sv_MAX_CELLS = 65536;
    jr_tpop(jfm);
    if jexc != 0 { GDDungeonGenerator__sinit = 2; }
    return 0;
}
GDDungeonGenerator__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDDungeonGenerator__uset_rooms(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDDungeonGenerator__init_3 :: proc(this: i64, p_width: i64, p_height: i64, p_random: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_random: i64 = p_random;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDDungeonGenerator__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(l_width < 3)) || jt(jb(l_height < 3)))) || jt(jb(l_width > (jx(jidiv(GDDungeonGenerator__sget_MAX_CELLS(), l_height)) or_break jbody))))), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_str("Invalid dungeon grid")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDDungeonGenerator__uset_width(this, l_width);
        jr_tpop(jfm);
        GDDungeonGenerator__uset_height(this, l_height);
        jr_tpop(jfm);
        GDDungeonGenerator__uset_tiles(this, (jx(jr_newArray(ji(l_width * l_height))) or_break jbody));
        jr_tpop(jfm);
        GDDungeonGenerator__uset_random(this, l_random);
        jr_tpop(jfm);
    }
    return 0;
}
GDDungeonGenerator__new_3 :: proc(p_width: i64, p_height: i64, p_random: i64) -> i64 {
    if GDDungeonGenerator__sinit != 1 { GDDungeonGenerator__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDDungeonGenerator, jsize_GDDungeonGenerator);
    GDDungeonGenerator__init_3(this, p_width, p_height, p_random);
    if jexc != 0 { return 0; }
    return this;
}
GDDungeonGenerator__m_range_2 :: proc(this: i64, p_min: i64, p_max: i64) -> i64 {
    l_min: i64 = p_min;
    l_max: i64 = p_max;
    jfm := jr_enter();
        { return jr_tv(ji(l_min + jm_nextInt_1(GDDungeonGenerator__uget_random(this), jr_lmax(1, ji(ji(l_max - l_min) + 1)))), jfm); }
    return 0;
}
GDDungeonGenerator__m_free_4 :: proc(this: i64, p_x: i64, p_y: i64, p_w: i64, p_h: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_w: i64 = p_w;
    l_h: i64 = p_h;
    jfm := jr_enter();
    jbody: {
        if true {
            l_row: i64 = ji(l_y - 1); jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_row = ji(l_row + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_row <= ji(l_y + l_h))), jfm) { break; }
            if true {
                l_col: i64 = ji(l_x - 1); jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_col = ji(l_col + 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_col <= ji(l_x + l_w))), jfm) { break; }
                if jr_tv(jt(jb((jx(jr_aget(GDDungeonGenerator__uget_tiles(this), ji(ji(l_row * GDDungeonGenerator__uget_width(this)) + l_col))) or_break jbody) != 0)), jfm) {
                    { return 0; }
                }
                }
            }
            }
        }
        { return 1; }
    }
    return 0;
}
GDDungeonGenerator__m_rooms_9 :: proc(this: i64, p_count: i64, p_minW: i64, p_maxW: i64, p_minH: i64, p_maxH: i64, p_attempts: i64, p_thickness: i64, p_loop: i64, p_extra: i64) -> i64 {
    l_count: i64 = p_count;
    l_minW: i64 = p_minW;
    l_maxW: i64 = p_maxW;
    l_minH: i64 = p_minH;
    l_maxH: i64 = p_maxH;
    l_attempts: i64 = p_attempts;
    l_thickness: i64 = p_thickness;
    l_loop: i64 = p_loop;
    l_extra: i64 = p_extra;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(l_minW > ji(GDDungeonGenerator__uget_width(this) - 2))) || jt(jb(l_minH > ji(GDDungeonGenerator__uget_height(this) - 2))))), jfm) {
            { return 0; }
        }
        if true {
            l_attempt: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_attempt = ji(l_attempt + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(jt(jb(l_attempt < l_attempts)) && jt(jb((jx(jm_size_0(GDDungeonGenerator__uget_rooms(this))) or_break jbody) < l_count)))), jfm) { break; }
            l_w: i64 = jm_range_2(this, jr_lmax(1, l_minW), jr_lmin(ji(GDDungeonGenerator__uget_width(this) - 2), l_maxW));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_h: i64 = jm_range_2(this, jr_lmax(1, l_minH), jr_lmin(ji(GDDungeonGenerator__uget_height(this) - 2), l_maxH));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_x: i64 = jm_range_2(this, 1, ji(ji(GDDungeonGenerator__uget_width(this) - l_w) - 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = jm_range_2(this, 1, ji(ji(GDDungeonGenerator__uget_height(this) - l_h) - 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_free_4(this, l_x, l_y, l_w, l_h)) or_break jbody))), jfm) {
                { continue; }
            }
            jm_add_1(GDDungeonGenerator__uget_rooms(this), jr_arrayOf([]i64{l_x, l_y, l_w, l_h}));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_row: i64 = l_y; jr_tpop(jfm);
                jfirst_4 := true;
                for {
                    if !jfirst_4 {
                        l_row = ji(l_row + 1); jr_tpop(jfm);
                    }
                    jfirst_4 = false;
                    if !jr_tv(jt(jb(l_row < ji(l_y + l_h))), jfm) { break; }
                if true {
                    l_col: i64 = l_x; jr_tpop(jfm);
                    jfirst_5 := true;
                    for {
                        if !jfirst_5 {
                            l_col = ji(l_col + 1); jr_tpop(jfm);
                        }
                        jfirst_5 = false;
                        if !jr_tv(jt(jb(l_col < ji(l_x + l_w))), jfm) { break; }
                    jr_aset(GDDungeonGenerator__uget_tiles(this), ji(ji(l_row * GDDungeonGenerator__uget_width(this)) + l_col), (jx(jm_size_0(GDDungeonGenerator__uget_rooms(this))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                }
            }
            }
        }
        l_size: i64 = jm_size_0(GDDungeonGenerator__uget_rooms(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_size < 2)), jfm) {
            { return 0; }
        }
        if true {
            l_i: i64 = 1; jr_tpop(jfm);
            jfirst_6 := true;
            for {
                if !jfirst_6 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_6 = false;
                if !jr_tv(jt(jb(l_i < l_size)), jfm) { break; }
            jm_join_3(this, ji(l_i - 1), l_i, l_thickness);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jr_tv(jt(jb(jt(l_loop) && jt(jb(l_size > 2)))), jfm) {
            jm_join_3(this, ji(l_size - 1), 0, l_thickness);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_7 := true;
            for {
                if !jfirst_7 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_7 = false;
                if !jr_tv(jt(jb(l_i < l_extra)), jfm) { break; }
            l_start: i64 = jm_nextInt_1(GDDungeonGenerator__uget_random(this), l_size);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_join_3(this, l_start, (jx(jirem((ji(l_start + jm_range_2(this, 1, ji(l_size - 1)))), l_size)) or_break jbody), l_thickness);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDDungeonGenerator__m_join_3 :: proc(this: i64, p_from: i64, p_to: i64, p_thickness: i64) -> i64 {
    l_from: i64 = p_from;
    l_to: i64 = p_to;
    l_thickness: i64 = p_thickness;
    jfm := jr_enter();
    jbody: {
        l_a: i64 = jr_own(jm_get_1(GDDungeonGenerator__uget_rooms(this), l_from)); defer jr_ldrop(&l_a);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_b: i64 = jr_own(jm_get_1(GDDungeonGenerator__uget_rooms(this), l_to)); defer jr_ldrop(&l_b);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x: i64 = ji(jr_aget(l_a, 0) + jidiv(jr_aget(l_a, 2), 2));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = ji(jr_aget(l_a, 1) + jidiv(jr_aget(l_a, 3), 2));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_targetX: i64 = ji(jr_aget(l_b, 0) + jidiv(jr_aget(l_b, 2), 2));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_targetY: i64 = ji(jr_aget(l_b, 1) + jidiv(jr_aget(l_b, 3), 2));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_horizontal: i64 = jm_nextBoolean_0(GDDungeonGenerator__uget_random(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jr_lmax(1, jr_lmin(l_thickness, jr_lmin(GDDungeonGenerator__uget_width(this), GDDungeonGenerator__uget_height(this))));
        jr_tpop(jfm);
        for jr_tv(jt(jb(jt(jb(l_x != l_targetX)) || jt(jb(l_y != l_targetY)))), jfm) {
            if jr_tv(jt(jb(jt(jb(l_x != l_targetX)) && jt((jb(jt(l_horizontal) || jt(jb(l_y == l_targetY))))))), jfm) {
                l_x = ji(l_x + (1 if jt(jb(l_x < l_targetX)) else (-1)));
                jr_tpop(jfm);
            } else {
                l_y = ji(l_y + (1 if jt(jb(l_y < l_targetY)) else (-1)));
                jr_tpop(jfm);
            }
            if true {
                l_row: i64 = jr_lmax(1, ji(l_y - jidiv(l_size, 2))); jr_tpop(jfm);
                jfirst_9 := true;
                for {
                    if !jfirst_9 {
                        l_row = ji(l_row + 1); jr_tpop(jfm);
                    }
                    jfirst_9 = false;
                    if !jr_tv(jt(jb(l_row < jr_lmin(ji(GDDungeonGenerator__uget_height(this) - 1), ji(l_y + jidiv((ji(l_size + 1)), 2))))), jfm) { break; }
                if true {
                    l_col: i64 = jr_lmax(1, ji(l_x - jidiv(l_size, 2))); jr_tpop(jfm);
                    jfirst_10 := true;
                    for {
                        if !jfirst_10 {
                            l_col = ji(l_col + 1); jr_tpop(jfm);
                        }
                        jfirst_10 = false;
                        if !jr_tv(jt(jb(l_col < jr_lmin(ji(GDDungeonGenerator__uget_width(this) - 1), ji(l_x + jidiv((ji(l_size + 1)), 2))))), jfm) { break; }
                    l_cell: i64 = ji(ji(l_row * GDDungeonGenerator__uget_width(this)) + l_col);
                    jr_tpop(jfm);
                    if jr_tv(jt(jb((jx(jr_aget(GDDungeonGenerator__uget_tiles(this), l_cell)) or_break jbody) == 0)), jfm) {
                        jr_aset(GDDungeonGenerator__uget_tiles(this), l_cell, GDDungeonGenerator__sget_CORRIDOR());
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    }
                }
                }
            }
            GDDungeonGenerator__uset_steps(this, ji(GDDungeonGenerator__uget_steps(this) + 1));
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDDungeonGenerator__m_cave_3 :: proc(this: i64, p_fraction: i64, p_brush: i64, p_border: i64) -> i64 {
    l_fraction: i64 = p_fraction;
    l_brush: i64 = p_brush;
    l_border: i64 = p_border;
    jfm := jr_enter();
    jbody: {
        l_margin: i64 = jr_lmax(1, l_border);
        jr_tpop(jfm);
        if jr_tv(jt(jb(l_margin > jidiv((ji(jr_lmin(GDDungeonGenerator__uget_width(this), GDDungeonGenerator__uget_height(this)) - 1)), 2))), jfm) {
            { return 0; }
        }
        l_target: i64 = jr_lmin(ji((ji(GDDungeonGenerator__uget_width(this) - ji(2 * l_margin))) * (ji(GDDungeonGenerator__uget_height(this) - ji(2 * l_margin)))), ji(Math__s_round_1(jd(jf(jr_dmin(jd(1.0), l_fraction)) * jf(jl2d(jr_alen(GDDungeonGenerator__uget_tiles(this))))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_frontier: i64 = jr_own(jr_newArray(jr_alen(GDDungeonGenerator__uget_tiles(this)))); defer jr_ldrop(&l_frontier);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_queued: i64 = jr_own(jr_newArray(jr_alen(GDDungeonGenerator__uget_tiles(this)))); defer jr_ldrop(&l_queued);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_center: i64 = ji(ji(jidiv(GDDungeonGenerator__uget_height(this), 2) * GDDungeonGenerator__uget_width(this)) + jidiv(GDDungeonGenerator__uget_width(this), 2));
        jr_tpop(jfm);
        l_head: i64 = l_center;
        jr_aset(l_frontier, 0, l_head);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_queued, l_head, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_active: i64 = 1;
        l_carved: i64 = 0;
        l_retraced: i64 = 0;
        l_directions: i64 = jr_own(jr_arrayOf([]i64{1, (-1), GDDungeonGenerator__uget_width(this), ji(0 - GDDungeonGenerator__uget_width(this))})); defer jr_ldrop(&l_directions);
        jr_tpop(jfm);
        l_size: i64 = jr_lmax(1, jr_lmin(l_brush, jr_lmin(GDDungeonGenerator__uget_width(this), GDDungeonGenerator__uget_height(this))));
        jr_tpop(jfm);
        for jr_tv(jt(jb(jt(jb(l_carved < l_target)) && jt(jb(l_active > 0)))), jfm) {
            if jr_tv(jt(jb(l_retraced >= ji(l_size * 4))), jfm) {
                l_index: i64 = jm_nextInt_1(GDDungeonGenerator__uget_random(this), l_active);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_head = jr_aget(l_frontier, l_index);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_aset(l_frontier, l_index, (jx(jr_aget(l_frontier, jr_predec(&l_active))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb((jx(jr_aget(GDDungeonGenerator__uget_tiles(this), l_head)) or_break jbody) != 0)), jfm) {
                    { continue; }
                }
                GDDungeonGenerator__uset_restarts(this, ji(GDDungeonGenerator__uget_restarts(this) + 1));
                jr_tpop(jfm);
            }
            l_previous: i64 = l_carved;
            l_x: i64 = jirem(l_head, GDDungeonGenerator__uget_width(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = jidiv(l_head, GDDungeonGenerator__uget_width(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_row: i64 = jr_lmax(l_margin, ji(l_y - jidiv(l_size, 2))); jr_tpop(jfm);
                jfirst_12 := true;
                for {
                    if !jfirst_12 {
                        l_row = ji(l_row + 1); jr_tpop(jfm);
                    }
                    jfirst_12 = false;
                    if !jr_tv(jt(jb(l_row < jr_lmin(ji(GDDungeonGenerator__uget_height(this) - l_margin), ji(l_y + jidiv((ji(l_size + 1)), 2))))), jfm) { break; }
                if true {
                    l_col: i64 = jr_lmax(l_margin, ji(l_x - jidiv(l_size, 2))); jr_tpop(jfm);
                    jfirst_13 := true;
                    for {
                        if !jfirst_13 {
                            l_col = ji(l_col + 1); jr_tpop(jfm);
                        }
                        jfirst_13 = false;
                        if !jr_tv(jt(jb(l_col < jr_lmin(ji(GDDungeonGenerator__uget_width(this) - l_margin), ji(l_x + jidiv((ji(l_size + 1)), 2))))), jfm) { break; }
                    l_cell: i64 = ji(ji(l_row * GDDungeonGenerator__uget_width(this)) + l_col);
                    jr_tpop(jfm);
                    if jr_tv(jt(jb((jx(jr_aget(GDDungeonGenerator__uget_tiles(this), l_cell)) or_break jbody) != 0)), jfm) {
                        { continue; }
                    }
                    jr_aset(GDDungeonGenerator__uget_tiles(this), l_cell, GDDungeonGenerator__sget_FLOOR());
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_carved = ji(l_carved + 1);
                    if true {
                        jiterable_14 := jr_own(l_directions); defer jr_ldrop(&jiterable_14); jr_tpop(jfm);
                        jindex_14: i64 = 0;
                        for jindex_14 < jr_alen(jiterable_14) {
                            l_delta: i64 = jr_aget(jiterable_14, jindex_14); jr_tpop(jfm);
                            jindex_14 += 1;
                        l_next: i64 = ji(l_cell + l_delta);
                        jr_tpop(jfm);
                        l_nx: i64 = jirem(l_next, GDDungeonGenerator__uget_width(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_ny: i64 = jidiv(l_next, GDDungeonGenerator__uget_width(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jnot((jx(jr_aget(l_queued, l_next)) or_break jbody))) && jt(jb((jx(jr_aget(GDDungeonGenerator__uget_tiles(this), l_next)) or_break jbody) == 0)))) && jt(jb(l_nx >= l_margin)))) && jt(jb(l_nx < ji(GDDungeonGenerator__uget_width(this) - l_margin))))) && jt(jb(l_ny >= l_margin)))) && jt(jb(l_ny < ji(GDDungeonGenerator__uget_height(this) - l_margin))))), jfm) {
                            jr_aset(l_frontier, jr_postinc(&l_active), l_next);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            jr_aset(l_queued, l_next, 1);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    }
                }
                }
            }
            GDDungeonGenerator__uset_steps(this, ji(GDDungeonGenerator__uget_steps(this) + 1));
            jr_tpop(jfm);
            l_retraced = (ji(l_retraced + 1) if jt(jb(l_previous == l_carved)) else 0);
            jr_tpop(jfm);
            l_next: i64 = ji(l_head + jr_aget(l_directions, jm_nextInt_1(GDDungeonGenerator__uget_random(this), 4)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb((jx(jirem(l_next, GDDungeonGenerator__uget_width(this))) or_break jbody) < l_margin)) || jt(jb((jx(jirem(l_next, GDDungeonGenerator__uget_width(this))) or_break jbody) >= ji(GDDungeonGenerator__uget_width(this) - l_margin))))) || jt(jb((jx(jidiv(l_next, GDDungeonGenerator__uget_width(this))) or_break jbody) < l_margin)))) || jt(jb((jx(jidiv(l_next, GDDungeonGenerator__uget_width(this))) or_break jbody) >= ji(GDDungeonGenerator__uget_height(this) - l_margin))))), jfm) {
                l_head = l_center;
                jr_tpop(jfm);
                GDDungeonGenerator__uset_restarts(this, ji(GDDungeonGenerator__uget_restarts(this) + 1));
                jr_tpop(jfm);
            } else {
                l_head = l_next;
                jr_tpop(jfm);
            }
        }
    }
    return 0;
}
GDDungeonGenerator__m_neighbors_1 :: proc(this: i64, p_cell: i64) -> i64 {
    l_cell: i64 = p_cell;
    jfm := jr_enter();
        l_count: i64 = 0;
        if true {
            l_dy: i64 = (-1); jr_tpop(jfm);
            jfirst_15 := true;
            for {
                if !jfirst_15 {
                    l_dy = ji(l_dy + 1); jr_tpop(jfm);
                }
                jfirst_15 = false;
                if !jr_tv(jt(jb(l_dy <= 1)), jfm) { break; }
            if true {
                l_dx: i64 = (-1); jr_tpop(jfm);
                jfirst_16 := true;
                for {
                    if !jfirst_16 {
                        l_dx = ji(l_dx + 1); jr_tpop(jfm);
                    }
                    jfirst_16 = false;
                    if !jr_tv(jt(jb(l_dx <= 1)), jfm) { break; }
                l_x: i64 = ji(jirem(l_cell, GDDungeonGenerator__uget_width(this)) + l_dx);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_y: i64 = ji(jidiv(l_cell, GDDungeonGenerator__uget_width(this)) + l_dy);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt((jb(jt(jb(l_dx == 0)) && jt(jb(l_dy == 0))))) || jt(jb(l_x < 0)))) || jt(jb(l_y < 0)))) || jt(jb(l_x >= GDDungeonGenerator__uget_width(this))))) || jt(jb(l_y >= GDDungeonGenerator__uget_height(this))))), jfm) {
                    { continue; }
                }
                l_adjacent: i64 = jr_aget(GDDungeonGenerator__uget_tiles(this), ji(ji(l_y * GDDungeonGenerator__uget_width(this)) + l_x));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_adjacent != 0)), jfm) {
                    l_count = ji(l_count + 1);
                }
                }
            }
            }
        }
        { return jr_tv(l_count, jfm); }
    return 0;
}
GDDungeonGenerator__m_entrance_1 :: proc(this: i64, p_cell: i64) -> i64 {
    l_cell: i64 = p_cell;
    jfm := jr_enter();
        { return jr_tv(jb(jt(jb(jr_aget(GDDungeonGenerator__uget_tiles(this), l_cell) == GDDungeonGenerator__sget_CORRIDOR())) && jt((jb(jt(jb(jt(jb(jt(jb(jr_aget(GDDungeonGenerator__uget_tiles(this), ji(l_cell - 1)) > 0)) || jt(jb(jr_aget(GDDungeonGenerator__uget_tiles(this), ji(l_cell + 1)) > 0)))) || jt(jb(jr_aget(GDDungeonGenerator__uget_tiles(this), ji(l_cell - GDDungeonGenerator__uget_width(this))) > 0)))) || jt(jb(jr_aget(GDDungeonGenerator__uget_tiles(this), ji(l_cell + GDDungeonGenerator__uget_width(this))) > 0)))))), jfm); }
    return 0;
}
GDDungeonGenerator__s_enabled_1 :: proc(p_value: i64) -> i64 {
    if GDDungeonGenerator__sinit != 1 { GDDungeonGenerator__clinit(); if jexc != 0 { return 0; } }
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), l_value)) or_break jbody)) || jt((jx(jm_equalsIgnoreCase_1(jr_str("true"), l_value)) or_break jbody)))) || jt(jm_equals_1(jr_str("1"), l_value))), jfm); }
    }
    return 0;
}
GDDungeonGenerator__s_generate_4 :: proc(p_call: i64, p_cave: i64, p_objects: i64, p_images: i64) -> i64 {
    if GDDungeonGenerator__sinit != 1 { GDDungeonGenerator__clinit(); if jexc != 0 { return 0; } }
    l_call: i64 = p_call;
    l_cave: i64 = p_cave;
    l_objects: i64 = p_objects;
    l_images: i64 = p_images;
    jfm := jr_enter();
    jbody: {
        l_tile: i64 = jr_d2i(jm_n_1(l_call, 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_width: i64 = jr_d2i(jm_n_1(l_call, 2));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = jr_d2i(jm_n_1(l_call, 3));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(l_tile <= 0)) || jt(jb(l_width < 3)))) || jt(jb(l_height < 3)))) || jt(jb(l_width > (jx(jidiv(GDDungeonGenerator__sget_MAX_CELLS(), l_height)) or_break jbody))))) || jt(jb(l_tile > (jx(jidiv(Integer__sget_MAX_VALUE(), jr_lmax(l_width, l_height))) or_break jbody))))), jfm) {
            { return 0; }
        }
        l_map: i64 = jr_own(GDDungeonGenerator__new_3(l_width, l_height, (jx(jgetf_instanceRandom(jgetf_state(l_call))) or_break jbody))); defer jr_ldrop(&l_map);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_layer: i64 = jr_own(GDInstructionOperands__s_unquote_1((jx(jm_p_1(l_call, (6 if jt(l_cave) else 8))) or_break jbody))); defer jr_ldrop(&l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_clear: i64 = GDDungeonGenerator__s_enabled_1((jx(jm_p_1(l_call, (11 if jt(l_cave) else 19))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_floor: i64 = jr_own(jm_p_1(l_call, 5)); defer jr_ldrop(&l_floor);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_wall: i64 = jr_own(jm_p_1(l_call, (12 if jt(l_cave) else 20))); defer jr_ldrop(&l_wall);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jnot((jx(jm_containsKey_1(l_objects, l_floor)) or_break jbody))) || jt((jb(jt(jnot(l_cave)) && jt(jnot((jx(jm_containsKey_1(l_objects, (jx(jm_p_1(l_call, 6)) or_break jbody))) or_break jbody)))))))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(l_cave), jfm) {
            jm_cave_3(l_map, (jx(jm_n_1(l_call, 8)) or_break jbody), jr_d2i((jx(jm_n_1(l_call, 9)) or_break jbody)), jr_d2i((jx(jm_n_1(l_call, 10)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_rooms_9(l_map, jr_d2i((jx(jm_n_1(l_call, 7)) or_break jbody)), jr_d2i((jx(jm_n_1(l_call, 9)) or_break jbody)), jr_d2i((jx(jm_n_1(l_call, 10)) or_break jbody)), jr_d2i((jx(jm_n_1(l_call, 11)) or_break jbody)), jr_d2i((jx(jm_n_1(l_call, 12)) or_break jbody)), jr_d2i((jx(jm_n_1(l_call, 15)) or_break jbody)), jr_d2i((jx(jm_n_1(l_call, 17)) or_break jbody)), (jx(GDDungeonGenerator__s_enabled_1((jx(jm_p_1(l_call, 16)) or_break jbody))) or_break jbody), jr_d2i((jx(jm_n_1(l_call, 18)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_set_3(jgetf_variables(l_call), jgetf_scene(l_call), jr_str("__DungeonGenerator.StepsTaken"), (jx(Integer__s_valueOf_1(jgetf_steps(l_map))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(jgetf_variables(l_call), jgetf_scene(l_call), jr_str("__DungeonGenerator.WalkerRestarts"), (jx(Integer__s_valueOf_1(jgetf_restarts(l_map))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_state: i64 = jr_own(jgetf_state(l_call)); defer jr_ldrop(&l_state);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_add_1((jx(jgetf_dungeonLayers(l_state)) or_break jbody), l_layer)) or_break jbody)), jfm) {
            jm_centerWorldView_3(l_state, l_layer, jidiv((ji(ji(l_width * l_tile) - jm_SceneWindowWidth_0((jx(jgetf_util(l_call)) or_break jbody)))), 2), jidiv((ji(ji(l_height * l_tile) - (jx(jm_SceneWindowHeight_0((jx(jgetf_util(l_call)) or_break jbody))) or_break jbody))), 2));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_preview: i64 = jm_numericVariable_2(l_call, (jx(jgetf_scene(l_call)) or_break jbody), jr_str("ZoomTarget"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jf(l_preview) > jf(jd(0.0)))), jfm) {
                jm_setCameraZoom_2(l_state, l_layer, l_preview);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_17 := true;
            for {
                if !jfirst_17 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_17 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0((jx(jgetf_rooms(l_map)) or_break jbody))) or_break jbody))), jfm) { break; }
            l_bounds: i64 = jr_own(jm_get_1((jx(jgetf_rooms(l_map)) or_break jbody), l_i)); defer jr_ldrop(&l_bounds);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_room: i64 = jr_own(GDDungeonGenerator__s_place_8(l_state, (jx(jm_get_1(l_objects, l_floor)) or_break jbody), jm_get_1(l_images, l_floor), l_layer, ji(l_tile * jr_aget(l_bounds, 0)), ji(l_tile * jr_aget(l_bounds, 1)), ji(l_tile * jr_aget(l_bounds, 2)), ji(l_tile * (jx(jr_aget(l_bounds, 3)) or_break jbody)))); defer jr_ldrop(&l_room);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_3(jgetf_variables(l_state), (jx(jgetf_gdObject(l_room)) or_break jbody), jr_str("__DungeonGenerator.RoomID"), Integer__s_valueOf_1(ji(l_i + 1)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_3(jgetf_variables(l_state), jgetf_gdObject(l_room), jr_str("__DungeonGenerator.RoomWidth"), (jx(Integer__s_valueOf_1(jr_aget(l_bounds, 2))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_3(jgetf_variables(l_state), jgetf_gdObject(l_room), jr_str("__DungeonGenerator.RoomHeight"), (jx(Integer__s_valueOf_1(jr_aget(l_bounds, 3))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_3(jgetf_variables(l_state), (jx(jgetf_gdObject(l_room)) or_break jbody), jr_str("__DungeonGenerator.Visited"), Boolean__s_valueOf_1(1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if true {
            l_cell: i64 = 0; jr_tpop(jfm);
            jfirst_18 := true;
            for {
                if !jfirst_18 {
                    l_cell = ji(l_cell + 1); jr_tpop(jfm);
                }
                jfirst_18 = false;
                if !jr_tv(jt(jb(l_cell < (jx(jr_alen(jgetf_tiles(l_map))) or_break jbody))), jfm) { break; }
            l_kind: i64 = jr_aget(jgetf_tiles(l_map), l_cell);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_kind > 0)), jfm) {
                { continue; }
            }
            l_name: i64 = 0; defer jr_ldrop(&l_name);
            if jr_tv(jt(jb(l_kind == GDDungeonGenerator__sget_FLOOR())), jfm) {
                jr_lset(&l_name, l_floor);
                jr_tpop(jfm);
            } else if jr_tv(jt(jb(l_kind == GDDungeonGenerator__sget_CORRIDOR())), jfm) {
                jr_lset(&l_name, jm_p_1(l_call, 6));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt((jx(jm_containsKey_1(l_objects, l_wall)) or_break jbody)) && jt(jb((jx(jm_neighbors_1(l_map, l_cell)) or_break jbody) != 0)))), jfm) {
                jr_lset(&l_name, l_wall);
                jr_tpop(jfm);
            } else if jr_tv(jt(jb(jt(jnot(l_clear)) && jt((jx(jm_containsKey_1(l_objects, (jx(jm_p_1(l_call, 4)) or_break jbody))) or_break jbody)))), jfm) {
                jr_lset(&l_name, jm_p_1(l_call, 4));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                { continue; }
            }
            l_item: i64 = jr_own(GDDungeonGenerator__s_place_8(l_state, (jx(jm_get_1(l_objects, l_name)) or_break jbody), jm_get_1(l_images, l_name), l_layer, ji(l_tile * (jirem(l_cell, l_width))), ji(l_tile * ((jx(jidiv(l_cell, l_width)) or_break jbody))), l_tile, l_tile)); defer jr_ldrop(&l_item);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_kind == GDDungeonGenerator__sget_CORRIDOR())), jfm) {
                jm_set_3(jgetf_variables(l_state), (jx(jgetf_gdObject(l_item)) or_break jbody), jr_str("__DungeonGenerator.IsRoomEntrance"), Integer__s_valueOf_1((1 if jt((jx(jm_entrance_1(l_map, l_cell)) or_break jbody)) else 0)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt(jb(l_kind == GDDungeonGenerator__sget_FLOOR())) && jt((jx(GDDungeonGenerator__s_enabled_1((jx(jm_p_1(l_call, 13)) or_break jbody))) or_break jbody)))), jfm) {
                jm_set_3(jgetf_variables(l_state), (jx(jgetf_gdObject(l_item)) or_break jbody), jr_str("__DungeonGenerator.Neighbors"), (jx(Integer__s_valueOf_1(jm_neighbors_1(l_map, l_cell))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        { return 1; }
    }
    return 0;
}
GDDungeonGenerator__s_place_8 :: proc(p_state: i64, p_factory: i64, p_image: i64, p_layer: i64, p_x: i64, p_y: i64, p_width: i64, p_height: i64) -> i64 {
    if GDDungeonGenerator__sinit != 1 { GDDungeonGenerator__clinit(); if jexc != 0 { return 0; } }
    l_state: i64 = p_state;
    l_factory: i64 = p_factory;
    l_image: i64 = p_image;
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
    jbody: {
        l_item: i64 = jr_own(jm_createSized_7(l_factory, l_state, l_x, l_y, l_layer, l_width, l_height, ((jx(GDObject__sget_NO_SHARED_FRAME()) or_break jbody) if jt((jx(jm_isEmpty_0(l_image)) or_break jbody)) else (jx(jm_worldImage_1(l_state, l_image)) or_break jbody)))); defer jr_ldrop(&l_item);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setTextGeometry_2(l_item, l_width, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_viewZoom(l_item, (jx(jm_cameraZoom_1(l_state, l_layer)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_viewOriginX(l_item, (jx(jm_cameraLeft_1(l_state, l_layer)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_viewOriginY(l_item, (jx(jm_cameraTop_1(l_state, l_layer)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(l_item, jfm); }
    }
    return 0;
}

