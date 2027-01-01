// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport java.util.Arrays
// jimport javax.microedition.lcdui.Image

// jclass GDMutableGrid extends Object
// jfield GDMutableGrid columns rows size stride ids source picture solid bounds
// jref GDMutableGrid ids source picture solid bounds
// jprivate GDMutableGrid copyCell_1
// jprivate GDMutableGrid rebuild_1
GDMutableGrid__sinit: i64 = 0;
GDMutableGrid__sv_EMPTY: i64 = 0;
GDMutableGrid__sget_EMPTY :: proc() -> i64 { if GDMutableGrid__sinit != 1 { GDMutableGrid__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDMutableGrid__sv_EMPTY); }
GDMutableGrid__sset_EMPTY :: proc(v: i64) -> i64 { if GDMutableGrid__sinit != 1 { GDMutableGrid__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDMutableGrid__sv_EMPTY, v); return v; }
GDMutableGrid__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDMutableGrid__sv_EMPTY, GDMutableGrid__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDMutableGrid__clinit :: proc() -> i64 {
    if GDMutableGrid__sinit != 0 { return jr_classInitAgain(GDMutableGrid__sinit, "org.allbinary.game.layer.GDMutableGrid"); }
    GDMutableGrid__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDMutableGrid__sinit = 2; return 0; }
    GDMutableGrid__sbody();
    if jexc != 0 { GDMutableGrid__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDMutableGrid__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDMutableGrid__uset_ids(this, jr_newArray(0));
    jr_tpop(jfm);
    GDMutableGrid__uset_source(this, jr_newArray(0));
    jr_tpop(jfm);
    GDMutableGrid__uset_picture(this, jr_newArray(0));
    jr_tpop(jfm);
    GDMutableGrid__uset_solid(this, jr_newArray(0));
    jr_tpop(jfm);
    GDMutableGrid__uset_bounds(this, jr_newArray(0));
    jr_tpop(jfm);
    return 0;
}
GDMutableGrid__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDMutableGrid__initFields(this);
    return 0;
}
GDMutableGrid__new_0 :: proc() -> i64 {
    if GDMutableGrid__sinit != 1 { GDMutableGrid__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDMutableGrid, jsize_GDMutableGrid);
    GDMutableGrid__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDMutableGrid__init_7 :: proc(this: i64, p_map: i64, p_resource: i64, p_columns: i64, p_rows: i64, p_size: i64, p_cells: i64, p_collision: i64) -> i64 {
    l_map: i64 = p_map;
    l_resource: i64 = p_resource;
    l_columns: i64 = p_columns;
    l_rows: i64 = p_rows;
    l_size: i64 = p_size;
    l_cells: i64 = p_cells;
    l_collision: i64 = p_collision;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDMutableGrid__initFields(this);
    jfm := jr_enter();
    jbody: {
        GDMutableGrid__uset_columns(this, l_columns);
        jr_tpop(jfm);
        GDMutableGrid__uset_rows(this, l_rows);
        jr_tpop(jfm);
        GDMutableGrid__uset_size(this, l_size);
        jr_tpop(jfm);
        l_image: i64 = jr_own(GDWorldImage__s_load_1(l_resource)); defer jr_ldrop(&l_image);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDMutableGrid__uset_stride(this, (jx(jm_getWidth_0(l_image)) or_break jbody));
        jr_tpop(jfm);
        GDMutableGrid__uset_source(this, (jx(jr_newArray(ji(GDMutableGrid__uget_stride(this) * jm_getHeight_0(l_image)))) or_break jbody));
        jr_tpop(jfm);
        jm_getRGB_7(l_image, GDMutableGrid__uget_source(this), 0, GDMutableGrid__uget_stride(this), 0, 0, GDMutableGrid__uget_stride(this), (jx(jm_getHeight_0(l_image)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDMutableGrid__uset_solid(this, (jx(jr_newArray(ji((jx(jidiv(GDMutableGrid__uget_stride(this), l_size)) or_break jbody) * (jidiv(jm_getHeight_0(l_image), l_size))))) or_break jbody));
        jr_tpop(jfm);
        if true {
            jiterable_1 := jr_own((jx(jm_split_1(l_collision, jr_str(","))) or_break jbody)); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jindex_1: i64 = 0;
            for jindex_1 < jr_alen(jiterable_1) {
                l_token: i64 = jr_own(jr_aget(jiterable_1, jindex_1)); defer jr_ldrop(&l_token); jr_tpop(jfm);
                jindex_1 += 1;
            if jr_tv(jt(jnot((jx(jm_isEmpty_0((jx(jm_trim_0(l_token)) or_break jbody))) or_break jbody))), jfm) {
                jr_aset(GDMutableGrid__uget_solid(this), (jx(Integer__s_parseInt_1((jx(jm_trim_0(l_token)) or_break jbody))) or_break jbody), 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        GDMutableGrid__uset_picture(this, (jx(jr_newArray(ji(ji(ji(l_columns * l_rows) * l_size) * l_size))) or_break jbody));
        jr_tpop(jfm);
        l_tokens: i64 = jr_own(jm_split_1(l_cells, jr_str(","))); defer jr_ldrop(&l_tokens);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jr_alen(l_tokens)) or_break jbody) != ji(l_columns * l_rows))), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_str("Bad grid length")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDMutableGrid__uset_ids(this, (jx(jr_newArray(jr_alen(l_tokens))) or_break jbody));
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(GDMutableGrid__uget_ids(this))) or_break jbody))), jfm) { break; }
            jr_aset(GDMutableGrid__uget_ids(this), l_i, (jx(Integer__s_parseInt_1((jx(jr_aget(l_tokens, l_i)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_copyCell_1(this, l_i);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_rebuild_1(this, l_map);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDMutableGrid__new_7 :: proc(p_map: i64, p_resource: i64, p_columns: i64, p_rows: i64, p_size: i64, p_cells: i64, p_collision: i64) -> i64 {
    if GDMutableGrid__sinit != 1 { GDMutableGrid__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDMutableGrid, jsize_GDMutableGrid);
    GDMutableGrid__init_7(this, p_map, p_resource, p_columns, p_rows, p_size, p_cells, p_collision);
    if jexc != 0 { return 0; }
    return this;
}
GDMutableGrid__m_copyCell_1 :: proc(this: i64, p_at: i64) -> i64 {
    l_at: i64 = p_at;
    jfm := jr_enter();
        l_id: i64 = jr_aget(GDMutableGrid__uget_ids(this), l_at);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_across: i64 = jidiv(GDMutableGrid__uget_stride(this), GDMutableGrid__uget_size(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_from: i64 = ji((ji(ji(jidiv(l_id, l_across) * GDMutableGrid__uget_stride(this)) + jirem(l_id, l_across))) * GDMutableGrid__uget_size(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_width: i64 = ji(GDMutableGrid__uget_columns(this) * GDMutableGrid__uget_size(this));
        jr_tpop(jfm);
        l_to: i64 = ji((ji(ji(jidiv(l_at, GDMutableGrid__uget_columns(this)) * l_width) + jirem(l_at, GDMutableGrid__uget_columns(this)))) * GDMutableGrid__uget_size(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_y: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_y = ji(l_y + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_y < GDMutableGrid__uget_size(this))), jfm) { break; }
            if jr_tv(jt(jb(l_id < 0)), jfm) {
                Arrays__s_fill_4(GDMutableGrid__uget_picture(this), ji(l_to + ji(l_y * l_width)), ji(ji(l_to + ji(l_y * l_width)) + GDMutableGrid__uget_size(this)), 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jr_arraycopy(GDMutableGrid__uget_source(this), ji(l_from + ji(l_y * GDMutableGrid__uget_stride(this))), GDMutableGrid__uget_picture(this), ji(l_to + ji(l_y * l_width)), GDMutableGrid__uget_size(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    return 0;
}
GDMutableGrid__m_rebuild_1 :: proc(this: i64, p_map: i64) -> i64 {
    l_map: i64 = jr_own(p_map); defer jr_ldrop(&l_map);
    jfm := jr_enter();
    jbody: {
        jm_setFrame_1((jx(jr_aget(jgetf_worldImage(l_map), 0)) or_break jbody), GDMutableGrid__uget_picture(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_rectangles: i64 = jr_own(jr_newArray(ji(jr_alen(GDMutableGrid__uget_ids(this)) * 4))); defer jr_ldrop(&l_rectangles);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_used: i64 = 0;
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(GDMutableGrid__uget_ids(this))) or_break jbody))), jfm) { break; }
            l_id: i64 = jr_aget(GDMutableGrid__uget_ids(this), l_i);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(l_id < 0)) || jt(jnot((jx(jr_aget(GDMutableGrid__uget_solid(this), l_id)) or_break jbody))))), jfm) {
                { continue; }
            }
            l_x: i64 = jirem(l_i, GDMutableGrid__uget_columns(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = jidiv(l_i, GDMutableGrid__uget_columns(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_left: i64 = jidiv(ji(l_x * jgetf_width(jgetf_gdObject(l_map))), GDMutableGrid__uget_columns(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_top: i64 = jidiv(ji(l_y * jgetf_height(jgetf_gdObject(l_map))), GDMutableGrid__uget_rows(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_rectangles, jr_postinc(&l_used), l_left);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_rectangles, jr_postinc(&l_used), l_top);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_rectangles, jr_postinc(&l_used), ji((jx(jidiv(ji((ji(l_x + 1)) * jgetf_width(jgetf_gdObject(l_map))), GDMutableGrid__uget_columns(this))) or_break jbody) - l_left));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_rectangles, jr_postinc(&l_used), ji((jx(jidiv(ji((ji(l_y + 1)) * jgetf_height(jgetf_gdObject(l_map))), GDMutableGrid__uget_rows(this))) or_break jbody) - l_top));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        GDMutableGrid__uset_bounds(this, (jx(Arrays__s_copyOf_2(l_rectangles, l_used)) or_break jbody));
        jr_tpop(jfm);
        jsetf_tileSurfaces(l_map, (jx(Arrays__s_copyOf_2(GDMutableGrid__uget_bounds(this), (jx(jr_alen(GDMutableGrid__uget_bounds(this))) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_r: i64 = 0; jr_tpop(jfm);
            jfirst_5 := true;
            for {
                if !jfirst_5 {
                    l_r = ji(l_r + 4); jr_tpop(jfm);
                }
                jfirst_5 = false;
                if !jr_tv(jt(jb(l_r < l_used)), jfm) { break; }
            jr_aset((jx(jgetf_tileSurfaces(l_map)) or_break jbody), ji(l_r + 2), ji(jr_aget((jx(jgetf_tileSurfaces(l_map)) or_break jbody), ji(l_r + 2)) + (jx(jr_aget(jgetf_tileSurfaces(l_map), l_r)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset((jx(jgetf_tileSurfaces(l_map)) or_break jbody), ji(l_r + 3), ji(jr_aget((jx(jgetf_tileSurfaces(l_map)) or_break jbody), ji(l_r + 3)) + (jx(jr_aget(jgetf_tileSurfaces(l_map), ji(l_r + 1))) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDMutableGrid__m_at_2 :: proc(this: i64, p_map: i64, p_cursor: i64) -> i64 {
    l_map: i64 = p_map;
    l_cursor: i64 = p_cursor;
    jfm := jr_enter();
    jbody: {
        l_x: i64 = ji(jm_CenterX_0((jx(jgetf_gdObject(l_cursor)) or_break jbody)) - jm_X_0((jx(jgetf_gdObject(l_map)) or_break jbody)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = ji(jm_CenterY_0((jx(jgetf_gdObject(l_cursor)) or_break jbody)) - jm_Y_0((jx(jgetf_gdObject(l_map)) or_break jbody)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_x < 0)) || jt(jb(l_y < 0)))) || jt(jb(l_x >= (jx(jgetf_width(jgetf_gdObject(l_map))) or_break jbody))))) || jt(jb(l_y >= (jx(jgetf_height(jgetf_gdObject(l_map))) or_break jbody))))), jfm) {
            { return (-1); }
        }
        { return jr_tv(ji(ji((jidiv(ji(l_y * GDMutableGrid__uget_rows(this)), jgetf_height(jgetf_gdObject(l_map)))) * GDMutableGrid__uget_columns(this)) + jidiv(ji(l_x * GDMutableGrid__uget_columns(this)), jgetf_width(jgetf_gdObject(l_map)))), jfm); }
    }
    return 0;
}
GDMutableGrid__m_id_1 :: proc(this: i64, p_cell: i64) -> i64 {
    l_cell: i64 = p_cell;
    jfm := jr_enter();
        { return jr_tv(((-1) if jt(jb(jt(jb(l_cell < 0)) || jt(jb(l_cell >= jr_alen(GDMutableGrid__uget_ids(this)))))) else jr_aget(GDMutableGrid__uget_ids(this), l_cell)), jfm); }
    return 0;
}
GDMutableGrid__m_set_3 :: proc(this: i64, p_map: i64, p_cell: i64, p_value: i64) -> i64 {
    l_map: i64 = p_map;
    l_cell: i64 = p_cell;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(l_cell < 0)) || jt(jb(l_cell >= (jx(jr_alen(GDMutableGrid__uget_ids(this))) or_break jbody))))) || jt(jb(l_value < (-1))))) || jt(jb(l_value >= (jx(jr_alen(GDMutableGrid__uget_solid(this))) or_break jbody))))) || jt(jb((jx(jr_aget(GDMutableGrid__uget_ids(this), l_cell)) or_break jbody) == l_value)))), jfm) {
            { return 0; }
        }
        jr_aset(GDMutableGrid__uget_ids(this), l_cell, l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_copyCell_1(this, l_cell);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_rebuild_1(this, l_map);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDMutableGrid__m_snap_3 :: proc(this: i64, p_map: i64, p_cursor: i64, p_cell: i64) -> i64 {
    l_map: i64 = p_map;
    l_cursor: i64 = p_cursor;
    l_cell: i64 = p_cell;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_cell < 0)), jfm) {
            { return 0; }
        }
        l_x: i64 = ji(jm_X_0((jx(jgetf_gdObject(l_map)) or_break jbody)) + jidiv(ji((ji(ji(2 * (jirem(l_cell, GDMutableGrid__uget_columns(this)))) + 1)) * jgetf_width(jgetf_gdObject(l_map))), (ji(2 * GDMutableGrid__uget_columns(this)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = ji(jm_Y_0((jx(jgetf_gdObject(l_map)) or_break jbody)) + jidiv(ji((ji(ji(2 * (jidiv(l_cell, GDMutableGrid__uget_columns(this)))) + 1)) * jgetf_height(jgetf_gdObject(l_map))), (ji(2 * GDMutableGrid__uget_rows(this)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setPosition_3(l_cursor, ji(l_x - jidiv(jgetf_width(jgetf_gdObject(l_cursor)), 2)), ji(l_y - jidiv((jx(jgetf_height(jgetf_gdObject(l_cursor))) or_break jbody), 2)), (jx(jm_getZP_0(l_cursor)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateGDObject_1(l_cursor, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

