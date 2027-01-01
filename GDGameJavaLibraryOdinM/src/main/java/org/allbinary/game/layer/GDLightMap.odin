// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport java.util.ArrayList
// jimport java.util.Arrays
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image
// jimport org.allbinary.util.BasicArrayList

// jclass GDLightMap extends Object
// jfield GDLightMap lights obstacles pixels colors width height ambient ready
// jref GDLightMap lights obstacles pixels colors
GDLightMap__sinit: i64 = 0;
GDLightMap__sv_NONE: i64 = 0;
GDLightMap__sget_NONE :: proc() -> i64 { if GDLightMap__sinit != 1 { GDLightMap__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDLightMap__sv_NONE); }
GDLightMap__sset_NONE :: proc(v: i64) -> i64 { if GDLightMap__sinit != 1 { GDLightMap__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDLightMap__sv_NONE, v); return v; }
GDLightMap__sv_RAYS: i64 = 0;
GDLightMap__sget_RAYS :: proc() -> i64 { return 1024; }
GDLightMap__sset_RAYS :: proc(v: i64) -> i64 { if GDLightMap__sinit != 1 { GDLightMap__clinit(); if jexc != 0 { return 0; } } GDLightMap__sv_RAYS = v; return v; }
GDLightMap__sv_ANGLE: i64 = 0;
GDLightMap__sget_ANGLE :: proc() -> i64 { if GDLightMap__sinit != 1 { GDLightMap__clinit(); if jexc != 0 { return 0; } } return GDLightMap__sv_ANGLE; }
GDLightMap__sset_ANGLE :: proc(v: i64) -> i64 { if GDLightMap__sinit != 1 { GDLightMap__clinit(); if jexc != 0 { return 0; } } GDLightMap__sv_ANGLE = v; return v; }
GDLightMap__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDLightMap__sv_NONE, GDLightMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDLightMap__sv_RAYS = 1024;
    jr_tpop(jfm);
    GDLightMap__sv_ANGLE = jd(jf(jd(jf(jd(2.0)) * jf(Math__sget_PI()))) / jf(jl2d(GDLightMap__sget_RAYS())));
    jr_tpop(jfm);
    return 0;
}
GDLightMap__clinit :: proc() -> i64 {
    if GDLightMap__sinit != 0 { return jr_classInitAgain(GDLightMap__sinit, "org.allbinary.game.layer.GDLightMap"); }
    GDLightMap__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDLightMap__sinit = 2; return 0; }
    GDLightMap__sbody();
    if jexc != 0 { GDLightMap__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDLightMap__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDLightMap__uset_lights(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDLightMap__uset_obstacles(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDLightMap__uset_pixels(this, jr_newArray(0));
    jr_tpop(jfm);
    GDLightMap__uset_colors(this, jr_newArray(0));
    jr_tpop(jfm);
    return 0;
}
GDLightMap__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDLightMap__initFields(this);
}
GDLightMap__new_0 :: proc() -> i64 {
    if GDLightMap__sinit != 1 { GDLightMap__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDLightMap, jsize_GDLightMap);
    GDLightMap__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDLightMap__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDLightMap__uset_ready(this, 0);
        jr_tpop(jfm);
        jm_clear_0(GDLightMap__uget_lights(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDLightMap__uget_obstacles(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDLightMap__uset_width(this, 0);
        jr_tpop(jfm);
    return 0;
}
GDLightMap__m_initialized_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jb(GDLightMap__uget_width(this) > 0), jfm); }
    return 0;
}
GDLightMap__m_begin_5 :: proc(this: i64, p_width: i64, p_height: i64, p_red: i64, p_green: i64, p_blue: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_red: i64 = p_red;
    l_green: i64 = p_green;
    l_blue: i64 = p_blue;
    jfm := jr_enter();
    jbody: {
        GDLightMap__uset_width(this, l_width);
        jr_tpop(jfm);
        GDLightMap__uset_height(this, l_height);
        jr_tpop(jfm);
        GDLightMap__uset_ambient(this, (((jishl(l_red, 16)) | (jishl(l_green, 8))) | l_blue));
        jr_tpop(jfm);
        GDLightMap__uset_pixels(this, (jx(jr_newArray(ji(l_width * l_height))) or_break jbody));
        jr_tpop(jfm);
        GDLightMap__uset_colors(this, (jx(jr_newArray(ji(l_width * l_height))) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDLightMap__m_addLight_6 :: proc(this: i64, p_layers: i64, p_radius: i64, p_red: i64, p_green: i64, p_blue: i64, p_texture: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_radius: i64 = p_radius;
    l_red: i64 = p_red;
    l_green: i64 = p_green;
    l_blue: i64 = p_blue;
    l_texture: i64 = p_texture;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_layers)) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_layers, l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isEmpty_0(GDLightMap__uget_lights(this))) or_break jbody)), jfm) {
                jsetf_lightMap(l_layer, this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_add_1(GDLightMap__uget_lights(this), (jx(Light__new_6(l_layer, l_radius, l_red, l_green, l_blue, l_texture)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDLightMap__m_addObstacle_4 :: proc(this: i64, p_layers: i64, p_width: i64, p_height: i64, p_points: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_points: i64 = p_points;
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
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_layers)) or_break jbody))), jfm) { break; }
            jm_add_1(GDLightMap__uget_obstacles(this), (jx(Obstacle__new_4((jx(jm_get_1(l_layers, l_i)) or_break jbody), l_width, l_height, l_points)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDLightMap__m_finish_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDLightMap__uset_ready(this, 1);
        jr_tpop(jfm);
    return 0;
}
GDLightMap__m_paint_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jnot(GDLightMap__uget_ready(this))) || jt(jb(GDLightMap__uget_width(this) == 0)))) || jt(jnot((jx(jm_readFrame_4((jx(GDCameraProjection__s_getInstance_0()) or_break jbody), l_graphics, GDLightMap__uget_pixels(this), GDLightMap__uget_width(this), GDLightMap__uget_height(this))) or_break jbody))))), jfm) {
            { return 0; }
        }
        Arrays__s_fill_2(GDLightMap__uget_colors(this), GDLightMap__uget_ambient(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_3 := jr_own(GDLightMap__uget_obstacles(this)); defer jr_ldrop(&jiterable_3); jr_tpop(jfm);
            jiterator_3 := jr_own(jm_iterator_0(jiterable_3)); defer jr_ldrop(&jiterator_3); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_3), jfm) != 0 {
                l_obstacle: i64 = jr_own(jm_next_0(jiterator_3)); defer jr_ldrop(&l_obstacle); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_update_0(l_obstacle);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            jiterable_4 := jr_own(GDLightMap__uget_lights(this)); defer jr_ldrop(&jiterable_4); jr_tpop(jfm);
            jiterator_4 := jr_own(jm_iterator_0(jiterable_4)); defer jr_ldrop(&jiterator_4); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_4), jfm) != 0 {
                l_light: i64 = jr_own(jm_next_0(jiterator_4)); defer jr_ldrop(&l_light); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jb(jt(jnot((jx(jm_isVisible_0((jx(jgetf_layer(l_light)) or_break jbody))) or_break jbody))) || jt(jnot((jx(jgetf_sceneLayerVisible(jgetf_layer(l_light))) or_break jbody))))), jfm) {
                { continue; }
            }
            l_radius: i64 = jgetf_radius(l_light);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            Arrays__s_fill_2((jx(jgetf_reach(l_light)) or_break jbody), jl2d(ji(l_radius * l_radius)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_5 := jr_own(GDLightMap__uget_obstacles(this)); defer jr_ldrop(&jiterable_5); jr_tpop(jfm);
                jiterator_5 := jr_own(jm_iterator_0(jiterable_5)); defer jr_ldrop(&jiterator_5); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_5), jfm) != 0 {
                    l_obstacle: i64 = jr_own(jm_next_0(jiterator_5)); defer jr_ldrop(&l_obstacle); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jt((jx(jm_isVisible_0((jx(jgetf_layer(l_obstacle)) or_break jbody))) or_break jbody)) && jt((jx(jgetf_sceneLayerVisible(jgetf_layer(l_obstacle))) or_break jbody)))), jfm) {
                    jm_shadow_1(l_light, (jx(jgetf_world(l_obstacle)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jexc != 0 { return 0; }
            l_cx: i64 = jm_getXP_0((jx(jgetf_layer(l_light)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_cy: i64 = jm_getYP_0((jx(jgetf_layer(l_light)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_angle: i64 = (jm_Angle_0((jx(jgetf_gdObject(jgetf_layer(l_light))) or_break jbody)) if jt(jgetf_textured(l_light)) else 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_cos: i64 = Math__s_cos_1(Math__s_toRadians_1(jl2d(l_angle)));
            jr_tpop(jfm);
            l_sin: i64 = Math__s_sin_1(Math__s_toRadians_1(jl2d(l_angle)));
            jr_tpop(jfm);
            l_right: i64 = jr_lmin(ji(l_cx + l_radius), GDLightMap__uget_width(this));
            jr_tpop(jfm);
            l_bottom: i64 = jr_lmin(ji(l_cy + l_radius), GDLightMap__uget_height(this));
            jr_tpop(jfm);
            l_left: i64 = jr_lmax(0, ji(l_cx - l_radius));
            jr_tpop(jfm);
            if true {
                l_y: i64 = jr_lmax(0, ji(l_cy - l_radius)); jr_tpop(jfm);
                jfirst_6 := true;
                for {
                    if !jfirst_6 {
                        l_y = ji(l_y + 1); jr_tpop(jfm);
                    }
                    jfirst_6 = false;
                    if !jr_tv(jt(jb(l_y < l_bottom)), jfm) { break; }
                l_dy: i64 = ji(l_y - l_cy);
                jr_tpop(jfm);
                l_index: i64 = ji(ji(l_y * GDLightMap__uget_width(this)) + l_left);
                jr_tpop(jfm);
                l_sample: i64 = ji(ji(ji(ji(ji((ji(l_dy + l_radius)) * l_radius) * 2) + l_left) - l_cx) + l_radius);
                jr_tpop(jfm);
                if true {
                    l_x: i64 = l_left; jr_tpop(jfm);
                    jfirst_7 := true;
                    for {
                        if !jfirst_7 {
                            l_x = ji(l_x + 1); jr_tpop(jfm);
                            l_index = ji(l_index + 1); jr_tpop(jfm);
                            l_sample = ji(l_sample + 1); jr_tpop(jfm);
                        }
                        jfirst_7 = false;
                        if !jr_tv(jt(jb(l_x < l_right)), jfm) { break; }
                    l_dx: i64 = ji(l_x - l_cx);
                    jr_tpop(jfm);
                    l_rgb: i64 = 0;
                    if jr_tv(jt(jb(l_angle == 0)), jfm) {
                        l_rgb = jr_aget(jgetf_tint(l_light), l_sample);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    } else {
                        l_u: i64 = ji(l_radius + ji(Math__s_round_1(jd(jf(jd(jf(jl2d(l_dx)) * jf(l_cos))) + jf(jd(jf(jl2d(l_dy)) * jf(l_sin)))))));
                        jr_tpop(jfm);
                        l_v: i64 = ji(l_radius + ji(Math__s_round_1(jd(jf(jd(jf(jl2d(l_dy)) * jf(l_cos))) - jf(jd(jf(jl2d(l_dx)) * jf(l_sin)))))));
                        jr_tpop(jfm);
                        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_u < 0)) || jt(jb(l_v < 0)))) || jt(jb(l_u >= ji(l_radius * 2))))) || jt(jb(l_v >= ji(l_radius * 2))))), jfm) {
                            { continue; }
                        }
                        l_rgb = jr_aget(jgetf_tint(l_light), ji(ji(ji(l_v * l_radius) * 2) + l_u));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    if jr_tv(jt(jb(jt(jb(l_rgb == 0)) || jt(jb(jf(jl2d(ji(ji(l_dx * l_dx) + ji(l_dy * l_dy)))) > jf((jx(jr_aget(jgetf_reach(l_light), jr_aget(jgetf_ray(l_light), l_sample))) or_break jbody)))))), jfm) {
                        { continue; }
                    }
                    l_old: i64 = jr_aget(GDLightMap__uget_colors(this), l_index);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_aset(GDLightMap__uget_colors(this), l_index, (((jishl(jr_lmin(255, ji((jishr(l_old, 16)) + (jishr(l_rgb, 16)))), 16)) | (jishl(jr_lmin(255, ji((((jishr(l_old, 8)) & 255)) + (((jishr(l_rgb, 8)) & 255)))), 8))) | jr_lmin(255, ji(((l_old & 255)) + ((l_rgb & 255))))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                }
            }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_8 := true;
            for {
                if !jfirst_8 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_8 = false;
                if !jr_tv(jt(jb(l_index < (jx(jr_alen(GDLightMap__uget_pixels(this))) or_break jbody))), jfm) { break; }
            l_pixel: i64 = jr_aget(GDLightMap__uget_pixels(this), l_index);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_color: i64 = jr_aget(GDLightMap__uget_colors(this), l_index);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(GDLightMap__uget_pixels(this), l_index, (((ji(0xff000000) | (jishl((jidiv(ji(((jishr(l_pixel, 16) & 255)) * (jishr(l_color, 16))), 255)), 16))) | (jishl((jidiv(ji(((jishr(l_pixel, 8) & 255)) * ((jishr(l_color, 8) & 255))), 255)), 8))) | jidiv(ji(((l_pixel & 255)) * ((l_color & 255))), 255)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_drawRGB_8(l_graphics, GDLightMap__uget_pixels(this), 0, GDLightMap__uget_width(this), 0, 0, GDLightMap__uget_width(this), GDLightMap__uget_height(this), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass Light extends Object
// jfield Light layer textured radius tint ray reach dx dy
// jref Light layer tint ray reach dx dy
// jouter Light GDLightMap
Light__sinit: i64 = 0;
Light__clinit :: proc() -> i64 {
    if Light__sinit != 0 { return jr_classInitAgain(Light__sinit, "org.allbinary.game.layer.GDLightMap$Light"); }
    Light__sinit = 1;
    Object__clinit();
    if jexc != 0 { Light__sinit = 2; }
    return 0;
}
Light__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Light__uset_reach(this, jr_newArray(GDLightMap__sget_RAYS()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    Light__uset_dx(this, jr_newArray(GDLightMap__sget_RAYS()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    Light__uset_dy(this, jr_newArray(GDLightMap__sget_RAYS()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
Light__init_6 :: proc(this: i64, p_layer: i64, p_radius: i64, p_red: i64, p_green: i64, p_blue: i64, p_texture: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_radius: i64 = p_radius;
    l_red: i64 = p_red;
    l_green: i64 = p_green;
    l_blue: i64 = p_blue;
    l_texture: i64 = p_texture;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Light__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
            Light__uset_layer(this, l_layer);
            jr_tpop(jfm);
            Light__uset_textured(this, jnot((jx(jm_isEmpty_0(l_texture)) or_break jbody)));
            jr_tpop(jfm);
            Light__uset_radius(this, l_radius);
            jr_tpop(jfm);
            l_side: i64 = ji(l_radius * 2);
            jr_tpop(jfm);
            Light__uset_tint(this, (jx(jr_newArray(ji(l_side * l_side))) or_break jbody));
            jr_tpop(jfm);
            Light__uset_ray(this, (jx(jr_newArray(ji(l_side * l_side))) or_break jbody));
            jr_tpop(jfm);
            l_width: i64 = 1;
            l_height: i64 = 1;
            l_source: i64 = jr_own(jr_arrayOf([]i64{(-1)})); defer jr_ldrop(&l_source);
            jr_tpop(jfm);
            if jr_tv(jt(jnot((jx(jm_isEmpty_0(l_texture)) or_break jbody))), jfm) {
                l_image: i64 = jr_own(GDWorldImage__s_load_1(l_texture)); defer jr_ldrop(&l_image);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_width = jm_getWidth_0(l_image);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_height = jm_getHeight_0(l_image);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_source, jr_newArray(ji(l_width * l_height)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_getRGB_7(l_image, l_source, 0, l_width, 0, 0, l_width, l_height);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_9 := true;
                for {
                    if !jfirst_9 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_9 = false;
                    if !jr_tv(jt(jb(l_i < GDLightMap__sget_RAYS())), jfm) { break; }
                jr_aset(Light__uget_dx(this), l_i, Math__s_cos_1(jd(jf(jl2d(l_i)) * jf(GDLightMap__sget_ANGLE()))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_aset(Light__uget_dy(this), l_i, Math__s_sin_1(jd(jf(jl2d(l_i)) * jf(GDLightMap__sget_ANGLE()))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if true {
                l_y: i64 = 0; jr_tpop(jfm);
                jfirst_10 := true;
                for {
                    if !jfirst_10 {
                        l_y = ji(l_y + 1); jr_tpop(jfm);
                    }
                    jfirst_10 = false;
                    if !jr_tv(jt(jb(l_y < l_side)), jfm) { break; }
                if true {
                    l_x: i64 = 0; jr_tpop(jfm);
                    jfirst_11 := true;
                    for {
                        if !jfirst_11 {
                            l_x = ji(l_x + 1); jr_tpop(jfm);
                        }
                        jfirst_11 = false;
                        if !jr_tv(jt(jb(l_x < l_side)), jfm) { break; }
                    l_index: i64 = ji(ji(l_y * l_side) + l_x);
                    jr_tpop(jfm);
                    l_distance: i64 = Math__s_hypot_2(jl2d(ji(l_x - l_radius)), jl2d(ji(l_y - l_radius)));
                    jr_tpop(jfm);
                    if jr_tv(jt(jb(jf(l_distance) >= jf(jl2d(l_radius)))), jfm) {
                        { continue; }
                    }
                    l_angle: i64 = Math__s_atan2_2(jl2d(ji(l_y - l_radius)), jl2d(ji(l_x - l_radius)));
                    jr_tpop(jfm);
                    jr_aset(Light__uget_ray(this), l_index, jr_i16(((ji(Math__s_round_1(jd(jf(l_angle) / jf(GDLightMap__sget_ANGLE())))) & (ji(GDLightMap__sget_RAYS() - 1))))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_pixel: i64 = jr_aget(l_source, ji(ji((jidiv(ji(l_y * l_height), l_side)) * l_width) + jidiv(ji(l_x * l_width), l_side)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_strength: i64 = jd(jf(jd(jf(jd(jf((jd(jf(jd(1.0)) - jf(jd(jf(l_distance) / jf(jl2d(l_radius))))))) * jf(jl2d((jiushr(l_pixel, 24)))))) * jf(jl2d(((l_pixel & 255)))))) / jf(jd(65025.0)));
                    jr_tpop(jfm);
                    jr_aset(Light__uget_tint(this), l_index, (((jishl(jr_d2i((jd(jf(jl2d(l_red)) * jf(l_strength)))), 16)) | (jishl(jr_d2i((jd(jf(jl2d(l_green)) * jf(l_strength)))), 8))) | jr_d2i((jd(jf(jl2d(l_blue)) * jf(l_strength))))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                }
            }
    }
    return 0;
}
Light__new_6 :: proc(p_layer: i64, p_radius: i64, p_red: i64, p_green: i64, p_blue: i64, p_texture: i64) -> i64 {
    if Light__sinit != 1 { Light__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Light, jsize_Light);
    Light__init_6(this, p_layer, p_radius, p_red, p_green, p_blue, p_texture);
    if jexc != 0 { return 0; }
    return this;
}
Light__m_shadow_1 :: proc(this: i64, p_points: i64) -> i64 {
    l_points: i64 = p_points;
    jfm := jr_enter();
    jbody: {
            l_x: i64 = jm_getXP_0(Light__uget_layer(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = jm_getYP_0(Light__uget_layer(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_12 := true;
                for {
                    if !jfirst_12 {
                        l_i = ji(l_i + 2); jr_tpop(jfm);
                    }
                    jfirst_12 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_points)) or_break jbody))), jfm) { break; }
                l_j: i64 = jirem((ji(l_i + 2)), jr_alen(l_points));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_ax: i64 = jd(jf(jr_aget(l_points, l_i)) - jf(jl2d(l_x)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_ay: i64 = jd(jf(jr_aget(l_points, ji(l_i + 1))) - jf(jl2d(l_y)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_ex: i64 = jd(jf(jr_aget(l_points, l_j)) - jf(jr_aget(l_points, l_i)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_ey: i64 = jd(jf(jr_aget(l_points, ji(l_j + 1))) - jf(jr_aget(l_points, ji(l_i + 1))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_cross: i64 = jd(jf(jd(jf(l_ax) * jf(l_ey))) - jf(jd(jf(l_ay) * jf(l_ex))));
                jr_tpop(jfm);
                if true {
                    l_rayIndex: i64 = 0; jr_tpop(jfm);
                    jfirst_13 := true;
                    for {
                        if !jfirst_13 {
                            l_rayIndex = ji(l_rayIndex + 1); jr_tpop(jfm);
                        }
                        jfirst_13 = false;
                        if !jr_tv(jt(jb(l_rayIndex < GDLightMap__sget_RAYS())), jfm) { break; }
                    l_determinant: i64 = jd(jf(jd(jf(jr_aget(Light__uget_dx(this), l_rayIndex)) * jf(l_ey))) - jf(jd(jf(jr_aget(Light__uget_dy(this), l_rayIndex)) * jf(l_ex))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jf(jr_dabs(l_determinant)) < jf(jd(0.000001)))), jfm) {
                        { continue; }
                    }
                    l_distance: i64 = jd(jf(l_cross) / jf(l_determinant));
                    jr_tpop(jfm);
                    if jr_tv(jt(jb(jt(jb(jf(l_distance) < jf(jd(0.0)))) || jt(jb(jf(jd(jf(l_distance) * jf(l_distance))) >= jf((jx(jr_aget(Light__uget_reach(this), l_rayIndex)) or_break jbody)))))), jfm) {
                        { continue; }
                    }
                    l_position: i64 = jd(jf((jd(jf(jd(jf(l_ax) * jf(jr_aget(Light__uget_dy(this), l_rayIndex)))) - jf(jd(jf(l_ay) * jf(jr_aget(Light__uget_dx(this), l_rayIndex))))))) / jf(l_determinant));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(jf(l_position) >= jf(jd(0.0)))) && jt(jb(jf(l_position) <= jf(jd(1.0)))))), jfm) {
                        jr_aset(Light__uget_reach(this), l_rayIndex, jd(jf(l_distance) * jf(l_distance)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    }
                }
                }
            }
    }
    return 0;
}

// jclass Obstacle extends Object
// jfield Obstacle layer vertices world width height
// jref Obstacle layer vertices world
// jouter Obstacle GDLightMap
Obstacle__sinit: i64 = 0;
Obstacle__clinit :: proc() -> i64 {
    if Obstacle__sinit != 0 { return jr_classInitAgain(Obstacle__sinit, "org.allbinary.game.layer.GDLightMap$Obstacle"); }
    Obstacle__sinit = 1;
    Object__clinit();
    if jexc != 0 { Obstacle__sinit = 2; }
    return 0;
}
Obstacle__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Obstacle__init_4 :: proc(this: i64, p_layer: i64, p_width: i64, p_height: i64, p_vertices: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_vertices: i64 = p_vertices;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Obstacle__initFields(this);
    jfm := jr_enter();
    jbody: {
            Obstacle__uset_layer(this, l_layer);
            jr_tpop(jfm);
            Obstacle__uset_width(this, l_width);
            jr_tpop(jfm);
            Obstacle__uset_height(this, l_height);
            jr_tpop(jfm);
            Obstacle__uset_vertices(this, l_vertices);
            jr_tpop(jfm);
            Obstacle__uset_world(this, (jx(jr_newArray(jr_alen(l_vertices))) or_break jbody));
            jr_tpop(jfm);
    }
    return 0;
}
Obstacle__new_4 :: proc(p_layer: i64, p_width: i64, p_height: i64, p_vertices: i64) -> i64 {
    if Obstacle__sinit != 1 { Obstacle__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Obstacle, jsize_Obstacle);
    Obstacle__init_4(this, p_layer, p_width, p_height, p_vertices);
    if jexc != 0 { return 0; }
    return this;
}
Obstacle__m_update_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
            l_angle: i64 = Math__s_toRadians_1(jl2d(jm_Angle_0((jx(jgetf_gdObject(Obstacle__uget_layer(this))) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_cos: i64 = Math__s_cos_1(l_angle);
            jr_tpop(jfm);
            l_sin: i64 = Math__s_sin_1(l_angle);
            jr_tpop(jfm);
            l_w: i64 = jgetf_width(jgetf_gdObject(Obstacle__uget_layer(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_h: i64 = jgetf_height(jgetf_gdObject(Obstacle__uget_layer(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_14 := true;
                for {
                    if !jfirst_14 {
                        l_i = ji(l_i + 2); jr_tpop(jfm);
                    }
                    jfirst_14 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jr_alen(Obstacle__uget_vertices(this))) or_break jbody))), jfm) { break; }
                l_x: i64 = jd(jf((jd(jf(jd(jf(jr_aget(Obstacle__uget_vertices(this), l_i)) / jf(Obstacle__uget_width(this)))) - jf(jd(0.5))))) * jf(jl2d(l_w)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_y: i64 = jd(jf((jd(jf(jd(jf(jr_aget(Obstacle__uget_vertices(this), ji(l_i + 1))) / jf(Obstacle__uget_height(this)))) - jf(jd(0.5))))) * jf(jl2d(l_h)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_aset(Obstacle__uget_world(this), l_i, jd(jf(jd(jf(jd(jf((jx(jl2d(jm_getXP_0(Obstacle__uget_layer(this)))) or_break jbody)) + jf(jd(jf(jl2d(l_w)) * jf(jd(0.5)))))) + jf(jd(jf(l_cos) * jf(l_x))))) - jf(jd(jf(l_sin) * jf(l_y)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_aset(Obstacle__uget_world(this), ji(l_i + 1), jd(jf(jd(jf(jd(jf((jx(jl2d(jm_getYP_0(Obstacle__uget_layer(this)))) or_break jbody)) + jf(jd(jf(jl2d(l_h)) * jf(jd(0.5)))))) + jf(jd(jf(l_sin) * jf(l_x))))) + jf(jd(jf(l_cos) * jf(l_y)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
    }
    return 0;
}

