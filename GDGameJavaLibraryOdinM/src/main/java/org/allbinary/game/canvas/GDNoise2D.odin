// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.Random

// jclass GDNoise2D extends Object
// jfield GDNoise2D permutation seed
// jref GDNoise2D permutation
// jprivate GDNoise2D contribution_4
GDNoise2D__sinit: i64 = 0;
GDNoise2D__sv_SKEW: i64 = 0;
GDNoise2D__sget_SKEW :: proc() -> i64 { if GDNoise2D__sinit != 1 { GDNoise2D__clinit(); if jexc != 0 { return 0; } } return GDNoise2D__sv_SKEW; }
GDNoise2D__sset_SKEW :: proc(v: i64) -> i64 { if GDNoise2D__sinit != 1 { GDNoise2D__clinit(); if jexc != 0 { return 0; } } GDNoise2D__sv_SKEW = v; return v; }
GDNoise2D__sv_UNSKEW: i64 = 0;
GDNoise2D__sget_UNSKEW :: proc() -> i64 { if GDNoise2D__sinit != 1 { GDNoise2D__clinit(); if jexc != 0 { return 0; } } return GDNoise2D__sv_UNSKEW; }
GDNoise2D__sset_UNSKEW :: proc(v: i64) -> i64 { if GDNoise2D__sinit != 1 { GDNoise2D__clinit(); if jexc != 0 { return 0; } } GDNoise2D__sv_UNSKEW = v; return v; }
GDNoise2D__sv_X: i64 = 0;
GDNoise2D__sget_X :: proc() -> i64 { if GDNoise2D__sinit != 1 { GDNoise2D__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDNoise2D__sv_X); }
GDNoise2D__sset_X :: proc(v: i64) -> i64 { if GDNoise2D__sinit != 1 { GDNoise2D__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDNoise2D__sv_X, v); return v; }
GDNoise2D__sv_Y: i64 = 0;
GDNoise2D__sget_Y :: proc() -> i64 { if GDNoise2D__sinit != 1 { GDNoise2D__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDNoise2D__sv_Y); }
GDNoise2D__sset_Y :: proc(v: i64) -> i64 { if GDNoise2D__sinit != 1 { GDNoise2D__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDNoise2D__sv_Y, v); return v; }
GDNoise2D__clinit :: proc() -> i64 {
    if GDNoise2D__sinit != 0 { return jr_classInitAgain(GDNoise2D__sinit, "org.allbinary.game.canvas.GDNoise2D"); }
    GDNoise2D__sinit = 1;
    Object__clinit();
    jfm := jr_enter();
    GDNoise2D__sv_SKEW = jd(jf((jd(jf(Math__s_sqrt_1(jd(3.0))) - jf(jd(1.0))))) / jf(jd(2.0)));
    jr_tpop(jfm);
    GDNoise2D__sv_UNSKEW = jd(jf((jd(jf(jd(3.0)) - jf(Math__s_sqrt_1(jd(3.0)))))) / jf(jd(6.0)));
    jr_tpop(jfm);
    jr_sset(&GDNoise2D__sv_X, jr_arrayOf([]i64{1, (-1), 1, (-1), 1, (-1), 1, (-1), 0, 0, 0, 0}));
    jr_tpop(jfm);
    jr_sset(&GDNoise2D__sv_Y, jr_arrayOf([]i64{1, 1, (-1), (-1), 0, 0, 0, 0, 1, (-1), 1, (-1)}));
    jr_tpop(jfm);
    if jexc != 0 { GDNoise2D__sinit = 2; }
    return 0;
}
GDNoise2D__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDNoise2D__uset_permutation(this, jr_newArray(256));
    jr_tpop(jfm);
    return 0;
}
GDNoise2D__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDNoise2D__initFields(this);
    jfm := jr_enter();
        jm_setSeed_1(this, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDNoise2D__new_0 :: proc() -> i64 {
    if GDNoise2D__sinit != 1 { GDNoise2D__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDNoise2D, jsize_GDNoise2D);
    GDNoise2D__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDNoise2D__m_seed_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDNoise2D__uget_seed(this), jfm); }
    return 0;
}
GDNoise2D__m_setSeed_1 :: proc(this: i64, p_seed: i64) -> i64 {
    l_seed: i64 = p_seed;
    jfm := jr_enter();
    jbody: {
        GDNoise2D__uset_seed(this, l_seed);
        jr_tpop(jfm);
        l_random: i64 = jr_own(Random__new_1(l_seed)); defer jr_ldrop(&l_random);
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
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(GDNoise2D__uget_permutation(this))) or_break jbody))), jfm) { break; }
            l_j: i64 = jm_nextInt_1(l_random, ji(l_i + 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(GDNoise2D__uget_permutation(this), l_i, (jx(jr_aget(GDNoise2D__uget_permutation(this), l_j)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(GDNoise2D__uget_permutation(this), l_j, l_i);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDNoise2D__m_contribution_4 :: proc(this: i64, p_i: i64, p_j: i64, p_x: i64, p_y: i64) -> i64 {
    l_i: i64 = p_i;
    l_j: i64 = p_j;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        l_weight: i64 = jd(jf(jd(jf(jd(0.5)) - jf(jd(jf(l_x) * jf(l_x))))) - jf(jd(jf(l_y) * jf(l_y))));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jf(l_weight) <= jf(jd(0.0)))), jfm) {
            { return jd(0.0); }
        }
        l_gradient: i64 = jirem(jr_aget(GDNoise2D__uget_permutation(this), ((ji(l_i + jr_aget(GDNoise2D__uget_permutation(this), (l_j & 255)))) & 255)), jr_alen(GDNoise2D__sget_X()));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_square: i64 = jd(jf(l_weight) * jf(l_weight));
        jr_tpop(jfm);
        { return jr_tv(jd(jf(jd(jf(l_square) * jf(l_square))) * jf((jd(jf(jd(jf(l_x) * jf(jl2d(jr_aget(GDNoise2D__sget_X(), l_gradient))))) + jf(jd(jf(l_y) * jf(jl2d(jr_aget(GDNoise2D__sget_Y(), l_gradient))))))))), jfm); }
    return 0;
}
GDNoise2D__m_value_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_skew: i64 = jd(jf((jd(jf(l_x) + jf(l_y)))) * jf(GDNoise2D__sget_SKEW()));
        jr_tpop(jfm);
        l_i: i64 = jr_d2i(Math__s_floor_1(jd(jf(l_x) + jf(l_skew))));
        jr_tpop(jfm);
        l_j: i64 = jr_d2i(Math__s_floor_1(jd(jf(l_y) + jf(l_skew))));
        jr_tpop(jfm);
        l_unskew: i64 = jd(jf(jl2d((ji(l_i + l_j)))) * jf(GDNoise2D__sget_UNSKEW()));
        jr_tpop(jfm);
        l_a: i64 = jd(jf(jd(jf(l_x) - jf(jl2d(l_i)))) + jf(l_unskew));
        jr_tpop(jfm);
        l_b: i64 = jd(jf(jd(jf(l_y) - jf(jl2d(l_j)))) + jf(l_unskew));
        jr_tpop(jfm);
        l_stepX: i64 = (1 if jt(jb(jf(l_a) > jf(l_b))) else 0);
        jr_tpop(jfm);
        l_stepY: i64 = ji(1 - l_stepX);
        jr_tpop(jfm);
        l_far: i64 = jd(jf(jd(jf(jd(2.0)) * jf(GDNoise2D__sget_UNSKEW()))) - jf(jd(1.0)));
        jr_tpop(jfm);
        l_total: i64 = jd(jf(jd(jf((jx(jm_contribution_4(this, l_i, l_j, l_a, l_b)) or_break jbody)) + jf((jx(jm_contribution_4(this, ji(l_i + l_stepX), ji(l_j + l_stepY), jd(jf(jd(jf(l_a) - jf(jl2d(l_stepX)))) + jf(GDNoise2D__sget_UNSKEW())), jd(jf(jd(jf(l_b) - jf(jl2d(l_stepY)))) + jf(GDNoise2D__sget_UNSKEW())))) or_break jbody)))) + jf(jm_contribution_4(this, ji(l_i + 1), ji(l_j + 1), jd(jf(l_a) + jf(l_far)), jd(jf(l_b) + jf(l_far)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jr_dmax(jd(-jf(jd(1.0))), jr_dmin(jd(1.0), jd(jf(jd(70.0)) * jf(l_total)))), jfm); }
    }
    return 0;
}

