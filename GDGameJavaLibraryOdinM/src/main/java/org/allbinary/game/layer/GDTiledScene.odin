// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport java.util.HashMap
// jimport java.util.Arrays
// jimport javax.microedition.lcdui.Image

// jclass GDTiledScene extends Object
// jfield GDTiledScene maps atlas frame stride width height fps elapsed lastIndex lastMode lastFile lastFrame tick file mode index speed
// jref GDTiledScene maps atlas frame lastMode lastFile file mode
GDTiledScene__sinit: i64 = 0;
GDTiledScene__sv_EMPTY: i64 = 0;
GDTiledScene__sget_EMPTY :: proc() -> i64 { if GDTiledScene__sinit != 1 { GDTiledScene__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDTiledScene__sv_EMPTY); }
GDTiledScene__sset_EMPTY :: proc(v: i64) -> i64 { if GDTiledScene__sinit != 1 { GDTiledScene__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDTiledScene__sv_EMPTY, v); return v; }
GDTiledScene__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDTiledScene__sv_EMPTY, GDTiledScene__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDTiledScene__clinit :: proc() -> i64 {
    if GDTiledScene__sinit != 0 { return jr_classInitAgain(GDTiledScene__sinit, "org.allbinary.game.layer.GDTiledScene"); }
    GDTiledScene__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDTiledScene__sinit = 2; return 0; }
    GDTiledScene__sbody();
    if jexc != 0 { GDTiledScene__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDTiledScene__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDTiledScene__uset_maps(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDTiledScene__uset_atlas(this, jr_newArray(0));
    jr_tpop(jfm);
    GDTiledScene__uset_frame(this, jr_newArray(0));
    jr_tpop(jfm);
    GDTiledScene__uset_lastIndex(this, (-1));
    jr_tpop(jfm);
    GDTiledScene__uset_lastMode(this, jr_str(""));
    jr_tpop(jfm);
    GDTiledScene__uset_lastFile(this, jr_str(""));
    jr_tpop(jfm);
    GDTiledScene__uset_lastFrame(this, (-1));
    jr_tpop(jfm);
    GDTiledScene__uset_file(this, jr_str(""));
    jr_tpop(jfm);
    GDTiledScene__uset_mode(this, jr_str(""));
    jr_tpop(jfm);
    return 0;
}
GDTiledScene__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDTiledScene__initFields(this);
    if jexc != 0 { return 0; }
    return 0;
}
GDTiledScene__new_0 :: proc() -> i64 {
    if GDTiledScene__sinit != 1 { GDTiledScene__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDTiledScene, jsize_GDTiledScene);
    GDTiledScene__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDTiledScene__init_5 :: proc(this: i64, p_file: i64, p_mode: i64, p_index: i64, p_fps: i64, p_speed: i64) -> i64 {
    l_file: i64 = p_file;
    l_mode: i64 = p_mode;
    l_index: i64 = p_index;
    l_fps: i64 = p_fps;
    l_speed: i64 = p_speed;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDTiledScene__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
        GDTiledScene__uset_file(this, l_file);
        jr_tpop(jfm);
        GDTiledScene__uset_mode(this, l_mode);
        jr_tpop(jfm);
        GDTiledScene__uset_index(this, l_index);
        jr_tpop(jfm);
        GDTiledScene__uset_fps(this, l_fps);
        jr_tpop(jfm);
        GDTiledScene__uset_speed(this, l_speed);
        jr_tpop(jfm);
    return 0;
}
GDTiledScene__new_5 :: proc(p_file: i64, p_mode: i64, p_index: i64, p_fps: i64, p_speed: i64) -> i64 {
    if GDTiledScene__sinit != 1 { GDTiledScene__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDTiledScene, jsize_GDTiledScene);
    GDTiledScene__init_5(this, p_file, p_mode, p_index, p_fps, p_speed);
    if jexc != 0 { return 0; }
    return this;
}
GDTiledScene__m_add_7 :: proc(this: i64, p_file: i64, p_texture: i64, p_w: i64, p_h: i64, p_tileSize: i64, p_animated: i64, p_layers: i64) -> i64 {
    l_file: i64 = p_file;
    l_texture: i64 = p_texture;
    l_w: i64 = p_w;
    l_h: i64 = p_h;
    l_tileSize: i64 = p_tileSize;
    l_animated: i64 = p_animated;
    l_layers: i64 = p_layers;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jr_alen(GDTiledScene__uget_atlas(this))) or_break jbody) == 0)), jfm) {
            l_source: i64 = jr_own(GDWorldImage__s_load_1(l_texture)); defer jr_ldrop(&l_source);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDTiledScene__uset_stride(this, (jx(jm_getWidth_0(l_source)) or_break jbody));
            jr_tpop(jfm);
            GDTiledScene__uset_atlas(this, (jx(jr_newArray(ji(GDTiledScene__uget_stride(this) * jm_getHeight_0(l_source)))) or_break jbody));
            jr_tpop(jfm);
            jm_getRGB_7(l_source, GDTiledScene__uget_atlas(this), 0, GDTiledScene__uget_stride(this), 0, 0, GDTiledScene__uget_stride(this), (jx(jm_getHeight_0(l_source)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDTiledScene__uset_width(this, l_w);
            jr_tpop(jfm);
            GDTiledScene__uset_height(this, l_h);
            jr_tpop(jfm);
            GDTiledScene__uset_frame(this, (jx(jr_newArray(ji(l_w * l_h))) or_break jbody));
            jr_tpop(jfm);
        }
        if jr_tv(jt(jb(jt(jb(GDTiledScene__uget_width(this) != l_w)) || jt(jb(GDTiledScene__uget_height(this) != l_h)))), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Inconsistent map size "), l_file)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_put_2(GDTiledScene__uget_maps(this), l_file, (jx(MapData__new_3(l_tileSize, l_animated, l_layers)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDTiledScene__m_update_2 :: proc(this: i64, p_image: i64, p_milliseconds: i64) -> i64 {
    l_image: i64 = p_image;
    l_milliseconds: i64 = p_milliseconds;
    jfm := jr_enter();
    jbody: {
        l_map: i64 = jr_own(jm_get_1(GDTiledScene__uget_maps(this), GDTiledScene__uget_file(this))); defer jr_ldrop(&l_map);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_map == 0)), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Unknown Tiled map "), GDTiledScene__uget_file(this))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt((jx(jgetf_animated(l_map)) or_break jbody)) && jt(jb(jf(GDTiledScene__uget_speed(this)) > jf(jd(0.0)))))) && jt(jb(jf(GDTiledScene__uget_fps(this)) > jf(jd(0.0)))))), jfm) {
            GDTiledScene__uset_elapsed(this, jd(jf(GDTiledScene__uget_elapsed(this)) + jf(jd(jf(jd(jf(jd(jf(jl2d(l_milliseconds)) * jf(jd(0.001)))) * jf(GDTiledScene__uget_fps(this)))) * jf(GDTiledScene__uget_speed(this))))));
            jr_tpop(jfm);
            l_frames: i64 = jr_d2i(GDTiledScene__uget_elapsed(this));
            jr_tpop(jfm);
            GDTiledScene__uset_tick(this, ji(GDTiledScene__uget_tick(this) + l_frames));
            jr_tpop(jfm);
            GDTiledScene__uset_elapsed(this, jd(jf(GDTiledScene__uget_elapsed(this)) - jf(jl2d(l_frames))));
            jr_tpop(jfm);
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(GDTiledScene__uget_tick(this) == GDTiledScene__uget_lastFrame(this))) && jt(jb(GDTiledScene__uget_index(this) == GDTiledScene__uget_lastIndex(this))))) && jt((jx(jm_equals_1(GDTiledScene__uget_mode(this), GDTiledScene__uget_lastMode(this))) or_break jbody)))) && jt((jx(jm_equals_1(GDTiledScene__uget_file(this), GDTiledScene__uget_lastFile(this))) or_break jbody)))), jfm) {
            { return 0; }
        }
        Arrays__s_fill_2(GDTiledScene__uget_frame(this), 0);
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
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(jgetf_layers(l_map))) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jr_aget(jgetf_layers(l_map), l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jb(l_i != GDTiledScene__uget_index(this)) if jt((jx(jm_equals_1(jr_str("index"), GDTiledScene__uget_mode(this))) or_break jbody)) else jb(jt((jx(jm_equals_1(jr_str("visible"), GDTiledScene__uget_mode(this))) or_break jbody)) && jt(jb((jx(jr_aget(l_layer, 0)) or_break jbody) == 0))))), jfm) {
                { continue; }
            }
            l_size: i64 = jgetf_tileSize(l_map);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_offset: i64 = 1;
            for jr_tv(jt(jb(l_offset < (jx(jr_alen(l_layer)) or_break jbody))), jfm) {
                l_x: i64 = jr_aget(l_layer, jr_postinc(&l_offset));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_y: i64 = jr_aget(l_layer, jr_postinc(&l_offset));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_flags: i64 = jr_aget(l_layer, jr_postinc(&l_offset));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_count: i64 = jr_aget(l_layer, jr_postinc(&l_offset));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_sample: i64 = ji(l_offset + ji(Math__s_floorMod_2(GDTiledScene__uget_tick(this), l_count) * 2));
                jr_tpop(jfm);
                l_u: i64 = jr_aget(l_layer, l_sample);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_v: i64 = jr_aget(l_layer, ji(l_sample + 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_offset = ji(l_offset + ji(l_count * 2));
                jr_tpop(jfm);
                if true {
                    l_dy: i64 = 0; jr_tpop(jfm);
                    jfirst_5 := true;
                    for {
                        if !jfirst_5 {
                            l_dy = ji(l_dy + 1); jr_tpop(jfm);
                        }
                        jfirst_5 = false;
                        if !jr_tv(jt(jb(l_dy < l_size)), jfm) { break; }
                    if jr_tv(jt(jb(jt(jb(ji(l_y + l_dy) < 0)) || jt(jb(ji(l_y + l_dy) >= GDTiledScene__uget_height(this))))), jfm) {
                        { continue; }
                    }
                    l_iy: i64 = (l_dy if jt(jb(((l_flags & 2)) == 0)) else ji(ji(l_size - 1) - l_dy));
                    jr_tpop(jfm);
                    if true {
                        l_dx: i64 = 0; jr_tpop(jfm);
                        jfirst_6 := true;
                        for {
                            if !jfirst_6 {
                                l_dx = ji(l_dx + 1); jr_tpop(jfm);
                            }
                            jfirst_6 = false;
                            if !jr_tv(jt(jb(l_dx < l_size)), jfm) { break; }
                        if jr_tv(jt(jb(jt(jb(ji(l_x + l_dx) < 0)) || jt(jb(ji(l_x + l_dx) >= GDTiledScene__uget_width(this))))), jfm) {
                            { continue; }
                        }
                        l_ix: i64 = (l_dx if jt(jb(((l_flags & 4)) == 0)) else ji(ji(l_size - 1) - l_dx));
                        jr_tpop(jfm);
                        l_pixel: i64 = (jr_aget(GDTiledScene__uget_atlas(this), ji(ji(ji((ji(l_v + l_iy)) * GDTiledScene__uget_stride(this)) + l_u) + l_ix)) if jt(jb(((l_flags & 1)) == 0)) else jr_aget(GDTiledScene__uget_atlas(this), ji(ji(ji((ji(l_v + l_ix)) * GDTiledScene__uget_stride(this)) + l_u) + l_iy)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt(jb(jiushr(l_pixel, 24) != 0)), jfm) {
                            jr_aset(GDTiledScene__uget_frame(this), ji(ji(ji((ji(l_y + l_dy)) * GDTiledScene__uget_width(this)) + l_x) + l_dx), l_pixel);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        }
                    }
                    }
                }
            }
            }
        }
        GDTiledScene__uset_lastFrame(this, GDTiledScene__uget_tick(this));
        jr_tpop(jfm);
        GDTiledScene__uset_lastIndex(this, GDTiledScene__uget_index(this));
        jr_tpop(jfm);
        GDTiledScene__uset_lastMode(this, GDTiledScene__uget_mode(this));
        jr_tpop(jfm);
        GDTiledScene__uset_lastFile(this, GDTiledScene__uget_file(this));
        jr_tpop(jfm);
        jm_setFrame_1(l_image, GDTiledScene__uget_frame(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass MapData extends Object
// jfield MapData layers animated tileSize
// jref MapData layers
// jouter MapData GDTiledScene
MapData__sinit: i64 = 0;
MapData__clinit :: proc() -> i64 {
    if MapData__sinit != 0 { return jr_classInitAgain(MapData__sinit, "org.allbinary.game.layer.GDTiledScene$MapData"); }
    MapData__sinit = 1;
    Object__clinit();
    if jexc != 0 { MapData__sinit = 2; }
    return 0;
}
MapData__initFields :: proc(this: i64) -> i64 {
    return 0;
}
MapData__init_3 :: proc(this: i64, p_tileSize: i64, p_animated: i64, p_layers: i64) -> i64 {
    l_tileSize: i64 = p_tileSize;
    l_animated: i64 = p_animated;
    l_layers: i64 = p_layers;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    MapData__initFields(this);
    jfm := jr_enter();
    jbody: {
            MapData__uset_tileSize(this, l_tileSize);
            jr_tpop(jfm);
            MapData__uset_animated(this, l_animated);
            jr_tpop(jfm);
            MapData__uset_layers(this, (jx(jr_newArrayR(jr_alen(l_layers))) or_break jbody));
            jr_tpop(jfm);
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_1 := true;
                for {
                    if !jfirst_1 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_1 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_layers)) or_break jbody))), jfm) { break; }
                l_tokens: i64 = jr_own(jm_split_1((jx(jr_aget(l_layers, l_i)) or_break jbody), jr_str(","))); defer jr_ldrop(&l_tokens);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_aset(MapData__uget_layers(this), l_i, (jx(jr_newArray(jr_alen(l_tokens))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    l_k: i64 = 0; jr_tpop(jfm);
                    jfirst_2 := true;
                    for {
                        if !jfirst_2 {
                            l_k = ji(l_k + 1); jr_tpop(jfm);
                        }
                        jfirst_2 = false;
                        if !jr_tv(jt(jb(l_k < (jx(jr_alen(l_tokens)) or_break jbody))), jfm) { break; }
                    jr_aset(jr_aget(MapData__uget_layers(this), l_i), l_k, (jx(Integer__s_parseInt_1((jx(jr_aget(l_tokens, l_k)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                }
            }
    }
    return 0;
}
MapData__new_3 :: proc(p_tileSize: i64, p_animated: i64, p_layers: i64) -> i64 {
    if MapData__sinit != 1 { MapData__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_MapData, jsize_MapData);
    MapData__init_3(this, p_tileSize, p_animated, p_layers);
    if jexc != 0 { return 0; }
    return this;
}

