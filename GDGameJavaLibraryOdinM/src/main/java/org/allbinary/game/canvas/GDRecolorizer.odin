// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.HashMap
// jimport javax.microedition.lcdui.Image
// jimport org.allbinary.game.layer.GDWorldImage

// jclass GDRecolorizer extends Object
// jfield GDRecolorizer rules sources rendered
// jref GDRecolorizer rules sources rendered
GDRecolorizer__sinit: i64 = 0;
GDRecolorizer__sv_EMPTY: i64 = 0;
GDRecolorizer__sget_EMPTY :: proc() -> i64 { if GDRecolorizer__sinit != 1 { GDRecolorizer__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDRecolorizer__sv_EMPTY); }
GDRecolorizer__sset_EMPTY :: proc(v: i64) -> i64 { if GDRecolorizer__sinit != 1 { GDRecolorizer__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDRecolorizer__sv_EMPTY, v); return v; }
GDRecolorizer__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDRecolorizer__sv_EMPTY, GDRecolorizer__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDRecolorizer__clinit :: proc() -> i64 {
    if GDRecolorizer__sinit != 0 { return jr_classInitAgain(GDRecolorizer__sinit, "org.allbinary.game.canvas.GDRecolorizer"); }
    GDRecolorizer__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDRecolorizer__sinit = 2; return 0; }
    GDRecolorizer__sbody();
    if jexc != 0 { GDRecolorizer__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDRecolorizer__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDRecolorizer__uset_rendered(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDRecolorizer__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDRecolorizer__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
        GDRecolorizer__uset_rules(this, jr_newArrayR(0));
        jr_tpop(jfm);
        GDRecolorizer__uset_sources(this, jr_newArray2(0, 0, true));
        jr_tpop(jfm);
    return 0;
}
GDRecolorizer__new_0 :: proc() -> i64 {
    if GDRecolorizer__sinit != 1 { GDRecolorizer__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDRecolorizer, jsize_GDRecolorizer);
    GDRecolorizer__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDRecolorizer__init_3 :: proc(this: i64, p_previous: i64, p_sources: i64, p_rule: i64) -> i64 {
    l_previous: i64 = jr_own(p_previous); defer jr_ldrop(&l_previous);
    l_sources: i64 = p_sources;
    l_rule: i64 = p_rule;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDRecolorizer__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        GDRecolorizer__uset_sources(this, l_sources);
        jr_tpop(jfm);
        GDRecolorizer__uset_rules(this, (jx(jr_newArrayR(ji(jr_alen(jgetf_rules(l_previous)) + 1))) or_break jbody));
        jr_tpop(jfm);
        jr_arraycopy(jgetf_rules(l_previous), 0, GDRecolorizer__uget_rules(this), 0, (jx(jr_alen(jgetf_rules(l_previous))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(GDRecolorizer__uget_rules(this), (jx(jr_alen(jgetf_rules(l_previous))) or_break jbody), l_rule);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDRecolorizer__new_3 :: proc(p_previous: i64, p_sources: i64, p_rule: i64) -> i64 {
    if GDRecolorizer__sinit != 1 { GDRecolorizer__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDRecolorizer, jsize_GDRecolorizer);
    GDRecolorizer__init_3(this, p_previous, p_sources, p_rule);
    if jexc != 0 { return 0; }
    return this;
}
GDRecolorizer__s_apply_2 :: proc(p_pixels: i64, p_rules: i64) -> i64 {
    if GDRecolorizer__sinit != 1 { GDRecolorizer__clinit(); if jexc != 0 { return 0; } }
    l_pixels: i64 = jr_own(p_pixels); defer jr_ldrop(&l_pixels);
    l_rules: i64 = p_rules;
    jfm := jr_enter();
    jbody: {
        l_pixel: i64 = jr_own(Hsl__new_1(0)); defer jr_ldrop(&l_pixel);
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
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_pixels)) or_break jbody))), jfm) { break; }
            l_color: i64 = jr_aget(l_pixels, l_i);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb((jiushr(l_color, 24)) == 0)), jfm) {
                { continue; }
            }
            jm_set_1(l_pixel, l_color);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_j: i64 = ji(jr_alen(l_rules) - 1); jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_j = ji(l_j - 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_j >= 0)), jfm) { break; }
                if jr_tv(jt((jx(jm_matches_1((jx(jr_aget(l_rules, l_j)) or_break jbody), l_pixel)) or_break jbody)), jfm) {
                    jr_aset(l_pixels, l_i, (((l_color & ji(0xff000000))) | (jx(jm_rgb_1((jx(jr_aget(l_rules, l_j)) or_break jbody), l_pixel)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break; }
                }
                }
            }
            }
        }
    }
    return 0;
}
GDRecolorizer__m_frame_2 :: proc(this: i64, p_animation: i64, p_frame: i64) -> i64 {
    l_animation: i64 = p_animation;
    l_frame: i64 = p_frame;
    jfm := jr_enter();
    jbody: {
        l_frames: i64 = jr_own(jr_aget(GDRecolorizer__uget_sources(this), jr_lmax(0, jr_lmin(l_animation, ji(jr_alen(GDRecolorizer__uget_sources(this)) - 1))))); defer jr_ldrop(&l_frames);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_source: i64 = jr_own(jr_aget(l_frames, Math__s_floorMod_2(l_frame, jr_alen(l_frames)))); defer jr_ldrop(&l_source);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDRecolorizer__uget_rendered(this), l_source)) or_break jbody))), jfm) {
            l_image: i64 = jr_own(jm_getSource_0(l_source)); defer jr_ldrop(&l_image);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_width: i64 = jm_getWidth_0(l_image);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_height: i64 = jm_getHeight_0(l_image);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_pixels: i64 = jr_own(jr_newArray(ji(l_width * l_height))); defer jr_ldrop(&l_pixels);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_getRGB_7(l_image, l_pixels, 0, l_width, 0, 0, l_width, l_height);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDRecolorizer__s_apply_2(l_pixels, GDRecolorizer__uget_rules(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_mapped: i64 = jr_own(GDWorldImage__new_b_1(l_image)); defer jr_ldrop(&l_mapped);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setFrame_1(l_mapped, l_pixels);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_2(GDRecolorizer__uget_rendered(this), l_source, l_mapped);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(GDRecolorizer__uget_rendered(this), l_source), jfm); }
    }
    return 0;
}

// jclass Hsl extends Object
// jfield Hsl hue saturation lightness
// jouter Hsl GDRecolorizer
Hsl__sinit: i64 = 0;
Hsl__clinit :: proc() -> i64 {
    if Hsl__sinit != 0 { return jr_classInitAgain(Hsl__sinit, "org.allbinary.game.canvas.GDRecolorizer$Hsl"); }
    Hsl__sinit = 1;
    Object__clinit();
    if jexc != 0 { Hsl__sinit = 2; }
    return 0;
}
Hsl__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Hsl__init_1 :: proc(this: i64, p_color: i64) -> i64 {
    l_color: i64 = p_color;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Hsl__initFields(this);
    jfm := jr_enter();
            jm_set_1(this, l_color);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    return 0;
}
Hsl__new_1 :: proc(p_color: i64) -> i64 {
    if Hsl__sinit != 1 { Hsl__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Hsl, jsize_Hsl);
    Hsl__init_1(this, p_color);
    if jexc != 0 { return 0; }
    return this;
}
Hsl__m_set_1 :: proc(this: i64, p_color: i64) -> i64 {
    l_color: i64 = p_color;
    jfm := jr_enter();
            l_r: i64 = jd(jf(jl2d(((jishr(l_color, 16) & 255)))) / jf(jd(255.0)));
            jr_tpop(jfm);
            l_g: i64 = jd(jf(jl2d(((jishr(l_color, 8) & 255)))) / jf(jd(255.0)));
            jr_tpop(jfm);
            l_b: i64 = jd(jf(jl2d(((l_color & 255)))) / jf(jd(255.0)));
            jr_tpop(jfm);
            l_high: i64 = jr_dmax(l_r, jr_dmax(l_g, l_b));
            jr_tpop(jfm);
            l_low: i64 = jr_dmin(l_r, jr_dmin(l_g, l_b));
            jr_tpop(jfm);
            l_range: i64 = jd(jf(l_high) - jf(l_low));
            jr_tpop(jfm);
            Hsl__uset_lightness(this, jd(jf((jd(jf(l_high) + jf(l_low)))) / jf(jd(2.0))));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jf(l_range) == jf(jd(0.0)))), jfm) {
                Hsl__uset_hue(this, jd(0.0));
                jr_tpop(jfm);
                Hsl__uset_saturation(this, jd(0.0));
                jr_tpop(jfm);
            } else {
                Hsl__uset_saturation(this, jd(jf(l_range) / jf(((jd(jf(jd(jf(jd(2.0)) - jf(l_high))) - jf(l_low)) if jt(jb(jf(Hsl__uget_lightness(this)) > jf(jd(0.5)))) else jd(jf(l_high) + jf(l_low)))))));
                jr_tpop(jfm);
                if jr_tv(jt(jb(jf(l_high) == jf(l_r))), jfm) {
                    Hsl__uset_hue(this, jd(jf(jd(jf((jd(jf(l_g) - jf(l_b)))) / jf(l_range))) + jf(jl2d(((6 if jt(jb(jf(l_g) < jf(l_b))) else 0))))));
                    jr_tpop(jfm);
                } else if jr_tv(jt(jb(jf(l_high) == jf(l_g))), jfm) {
                    Hsl__uset_hue(this, jd(jf(jd(jf((jd(jf(l_b) - jf(l_r)))) / jf(l_range))) + jf(jd(2.0))));
                    jr_tpop(jfm);
                } else {
                    Hsl__uset_hue(this, jd(jf(jd(jf((jd(jf(l_r) - jf(l_g)))) / jf(l_range))) + jf(jd(4.0))));
                    jr_tpop(jfm);
                }
                Hsl__uset_hue(this, jd(jf(Hsl__uget_hue(this)) / jf(jl2d(6))));
                jr_tpop(jfm);
            }
    return 0;
}

// jclass Rule extends Object
// jfield Rule from to hueScope saturationScope lightnessScope
// jref Rule from to
// jouter Rule GDRecolorizer
Rule__sinit: i64 = 0;
Rule__clinit :: proc() -> i64 {
    if Rule__sinit != 0 { return jr_classInitAgain(Rule__sinit, "org.allbinary.game.canvas.GDRecolorizer$Rule"); }
    Rule__sinit = 1;
    Object__clinit();
    if jexc != 0 { Rule__sinit = 2; }
    return 0;
}
Rule__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Rule__init_5 :: proc(this: i64, p_from: i64, p_to: i64, p_hue: i64, p_saturation: i64, p_lightness: i64) -> i64 {
    l_from: i64 = p_from;
    l_to: i64 = p_to;
    l_hue: i64 = p_hue;
    l_saturation: i64 = p_saturation;
    l_lightness: i64 = p_lightness;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Rule__initFields(this);
    jfm := jr_enter();
    jbody: {
            Rule__uset_from(this, (jx(Hsl__new_1(l_from)) or_break jbody));
            jr_tpop(jfm);
            Rule__uset_to(this, (jx(Hsl__new_1(l_to)) or_break jbody));
            jr_tpop(jfm);
            Rule__uset_hueScope(this, jr_dmax(jd(0.0), jd(jf(l_hue) / jf(jd(360.0)))));
            jr_tpop(jfm);
            Rule__uset_saturationScope(this, jr_dmax(jd(0.0), jd(jf(l_saturation) / jf(jd(100.0)))));
            jr_tpop(jfm);
            Rule__uset_lightnessScope(this, jr_dmax(jd(0.0), jd(jf(l_lightness) / jf(jd(100.0)))));
            jr_tpop(jfm);
    }
    return 0;
}
Rule__new_5 :: proc(p_from: i64, p_to: i64, p_hue: i64, p_saturation: i64, p_lightness: i64) -> i64 {
    if Rule__sinit != 1 { Rule__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Rule, jsize_Rule);
    Rule__init_5(this, p_from, p_to, p_hue, p_saturation, p_lightness);
    if jexc != 0 { return 0; }
    return this;
}
Rule__s_clamp_1 :: proc(p_value: i64) -> i64 {
    if Rule__sinit != 1 { Rule__clinit(); if jexc != 0 { return 0; } }
    l_value: i64 = p_value;
    jfm := jr_enter();
            { return jr_tv(jr_dmax(jd(0.0), jr_dmin(jd(1.0), l_value)), jfm); }
    return 0;
}
Rule__s_wrap_1 :: proc(p_value: i64) -> i64 {
    if Rule__sinit != 1 { Rule__clinit(); if jexc != 0 { return 0; } }
    l_value: i64 = p_value;
    jfm := jr_enter();
            { return jr_tv(jd(jf(l_value) - jf(Math__s_floor_1(l_value))), jfm); }
    return 0;
}
Rule__m_matches_1 :: proc(this: i64, p_pixel: i64) -> i64 {
    l_pixel: i64 = p_pixel;
    jfm := jr_enter();
    jbody: {
            l_difference: i64 = jd(jf(Rule__s_wrap_1(jd(jf(jd(jf(jgetf_hue(l_pixel)) - jf((jx(jgetf_hue(Rule__uget_from(this))) or_break jbody)))) + jf(jd(0.5))))) - jf(jd(0.5)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jb(jt(jb(jt((jb(jt(jb(jf(Rule__uget_hueScope(this)) >= jf(jd(0.5)))) || jt(jb(jf(jr_dabs(l_difference)) <= jf(Rule__uget_hueScope(this))))))) && jt(jb(jf(jr_dabs(jd(jf(jgetf_saturation(l_pixel)) - jf(jgetf_saturation(Rule__uget_from(this)))))) <= jf(Rule__uget_saturationScope(this)))))) && jt(jb(jf(jr_dabs(jd(jf(jgetf_lightness(l_pixel)) - jf(jgetf_lightness(Rule__uget_from(this)))))) <= jf(Rule__uget_lightnessScope(this))))), jfm); }
    }
    return 0;
}
Rule__m_rgb_1 :: proc(this: i64, p_pixel: i64) -> i64 {
    l_pixel: i64 = p_pixel;
    jfm := jr_enter();
    jbody: {
            l_hue: i64 = jd(jf(jd(360.0)) * jf(((jgetf_hue(Rule__uget_to(this)) if jt(jb(jf(jgetf_saturation(l_pixel)) == jf(jd(0.0)))) else Rule__s_wrap_1(jd(jf(jd(jf(jgetf_hue(l_pixel)) - jf(jgetf_hue(Rule__uget_from(this))))) + jf((jx(jgetf_hue(Rule__uget_to(this))) or_break jbody))))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_saturation: i64 = (jgetf_saturation(Rule__uget_to(this)) if jt(jb(jf(jgetf_lightness(l_pixel)) > jf(jd(0.999)))) else Rule__s_clamp_1(jd(jf(jd(jf(jgetf_saturation(l_pixel)) + jf(jgetf_saturation(Rule__uget_to(this))))) - jf((jx(jgetf_saturation(Rule__uget_from(this))) or_break jbody)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_lightness: i64 = Rule__s_clamp_1(jd(jf(jd(jf(jgetf_lightness(l_pixel)) + jf(jgetf_lightness(Rule__uget_to(this))))) - jf((jx(jgetf_lightness(Rule__uget_from(this))) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(((jishl((jx(GDInstructionOperands__s_channel_4(l_hue, l_saturation, l_lightness, 0)) or_break jbody), 16) | jishl((jx(GDInstructionOperands__s_channel_4(l_hue, l_saturation, l_lightness, 8)) or_break jbody), 8)) | GDInstructionOperands__s_channel_4(l_hue, l_saturation, l_lightness, 4)), jfm); }
    }
    return 0;
}

