// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport java.util.HashMap
// jimport javax.microedition.lcdui.Image

// jclass GDSkeletalSprite extends Object
// jfield GDSkeletalSprite fractionalMillis horizontalAnchor verticalAnchor
GDSkeletalSprite__sinit: i64 = 0;
GDSkeletalSprite__sv_EMPTY: i64 = 0;
GDSkeletalSprite__sget_EMPTY :: proc() -> i64 { if GDSkeletalSprite__sinit != 1 { GDSkeletalSprite__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDSkeletalSprite__sv_EMPTY); }
GDSkeletalSprite__sset_EMPTY :: proc(v: i64) -> i64 { if GDSkeletalSprite__sinit != 1 { GDSkeletalSprite__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDSkeletalSprite__sv_EMPTY, v); return v; }
GDSkeletalSprite__sv_FACTORIES: i64 = 0;
GDSkeletalSprite__sget_FACTORIES :: proc() -> i64 { if GDSkeletalSprite__sinit != 1 { GDSkeletalSprite__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDSkeletalSprite__sv_FACTORIES); }
GDSkeletalSprite__sset_FACTORIES :: proc(v: i64) -> i64 { if GDSkeletalSprite__sinit != 1 { GDSkeletalSprite__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDSkeletalSprite__sv_FACTORIES, v); return v; }
GDSkeletalSprite__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDSkeletalSprite__sv_EMPTY, GDSkeletalSprite__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDSkeletalSprite__sv_FACTORIES, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDSkeletalSprite__clinit :: proc() -> i64 {
    if GDSkeletalSprite__sinit != 0 { return jr_classInitAgain(GDSkeletalSprite__sinit, "org.allbinary.game.layer.GDSkeletalSprite"); }
    GDSkeletalSprite__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDSkeletalSprite__sinit = 2; return 0; }
    GDSkeletalSprite__sbody();
    if jexc != 0 { GDSkeletalSprite__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDSkeletalSprite__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSkeletalSprite__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDSkeletalSprite__initFields(this);
}
GDSkeletalSprite__new_0 :: proc() -> i64 {
    if GDSkeletalSprite__sinit != 1 { GDSkeletalSprite__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDSkeletalSprite, jsize_GDSkeletalSprite);
    GDSkeletalSprite__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSkeletalSprite__m_offsetX_1 :: proc(this: i64, p_width: i64) -> i64 {
    l_width: i64 = p_width;
    jfm := jr_enter();
        { return jr_tv(Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jl2d(l_width))) * jf(GDSkeletalSprite__uget_horizontalAnchor(this))))), jfm); }
    return 0;
}
GDSkeletalSprite__m_offsetY_1 :: proc(this: i64, p_height: i64) -> i64 {
    l_height: i64 = p_height;
    jfm := jr_enter();
        { return jr_tv(Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jl2d(l_height))) * jf(GDSkeletalSprite__uget_verticalAnchor(this))))), jfm); }
    return 0;
}
GDSkeletalSprite__m_scaledMillis_2 :: proc(this: i64, p_elapsed: i64, p_speed: i64) -> i64 {
    l_elapsed: i64 = p_elapsed;
    l_speed: i64 = p_speed;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(l_elapsed <= 0)) || jt(jb(jf(l_speed) == jf(jd(0.0)))))), jfm) {
            { return 0; }
        }
        l_scaled: i64 = jd(jf(GDSkeletalSprite__uget_fractionalMillis(this)) + jf(jd(jf(jl2d(l_elapsed)) * jf(jr_dabs(l_speed)))));
        jr_tpop(jfm);
        l_whole: i64 = jr_d2l(l_scaled);
        GDSkeletalSprite__uset_fractionalMillis(this, jd(jf(l_scaled) - jf(jl2d(l_whole))));
        jr_tpop(jfm);
        { return jr_tv(l_whole, jfm); }
    return 0;
}
GDSkeletalSprite__s_register_2 :: proc(p_key: i64, p_factory: i64) -> i64 {
    if GDSkeletalSprite__sinit != 1 { GDSkeletalSprite__clinit(); if jexc != 0 { return 0; } }
    l_key: i64 = p_key;
    l_factory: i64 = p_factory;
    jfm := jr_enter();
        jm_put_2(GDSkeletalSprite__sget_FACTORIES(), l_key, l_factory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDSkeletalSprite__s_update_3 :: proc(p_layer: i64, p_key: i64, p_millis: i64) -> i64 {
    if GDSkeletalSprite__sinit != 1 { GDSkeletalSprite__clinit(); if jexc != 0 { return 0; } }
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    l_key: i64 = p_key;
    l_millis: i64 = p_millis;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jgetf_skeleton(l_layer)) or_break jbody) == GDSkeletalSprite__sget_EMPTY())), jfm) {
            l_factory: i64 = jr_own(jm_get_1(GDSkeletalSprite__sget_FACTORIES(), l_key)); defer jr_ldrop(&l_factory);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_factory == 0)), jfm) {
                jthrow(IllegalStateException__new_1(jr_concat(jr_str("Missing skeletal sprite factory "), l_key)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_width: i64 = jgetf_width(jgetf_gdObject(l_layer));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_height: i64 = jgetf_height(jgetf_gdObject(l_layer));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(l_width <= 0)) || jt(jb(l_height <= 0)))), jfm) {
                { return 0; }
            }
            jsetf_skeleton(l_layer, (jx(jm_create_2(l_factory, l_width, l_height)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_clip: i64 = jr_own(jm_getAnimationFromIndex_1(jgetf_gdObject(l_layer), (jx(jgetf_animation(jgetf_gdObject(l_layer))) or_break jbody))); defer jr_ldrop(&l_clip);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setMixDuration_1(jgetf_skeleton(l_layer), (jx(jgetf_animationMixingDuration(jgetf_gdObject(l_layer))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_pixels: i64 = jr_own(jm_advance_2(jgetf_skeleton(l_layer), l_clip, (0 if jt((jx(jgetf_animationPaused(l_layer)) or_break jbody)) else (jx(jm_scaledMillis_2(jgetf_skeleton(l_layer), l_millis, (jx(jgetf_timeScale(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody)))); defer jr_ldrop(&l_pixels);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jr_alen(l_pixels)) or_break jbody) != 0)), jfm) {
            if jr_tv(jt(jb((jx(jr_alen(jgetf_worldImage(l_layer))) or_break jbody) == 0)), jfm) {
                l_first: i64 = jr_own(Image__s_createRGBImage_4(l_pixels, jgetf_width(jgetf_gdObject(l_layer)), (jx(jgetf_height(jgetf_gdObject(l_layer))) or_break jbody), 1)); defer jr_ldrop(&l_first);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_worldImage(l_layer, jr_arrayOfR([]i64{(jx(GDWorldImage__new_b_1(l_first)) or_break jbody)}));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_setFrame_1((jx(jr_aget(jgetf_worldImage(l_layer), 0)) or_break jbody), l_pixels);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDSkeletalSprite__m_setMixDuration_1 :: proc(this: i64, p_seconds: i64) -> i64 {
    l_seconds: i64 = p_seconds;
    return 0;
}
GDSkeletalSprite__m_advance_2 :: proc(this: i64, p_clip: i64, p_millis: i64) -> i64 {
    l_clip: i64 = p_clip;
    l_millis: i64 = p_millis;
    jfm := jr_enter();
        { return jr_ret(jr_newArray(0), jfm); }
    return 0;
}

// jclass Factory extends Object
// jouter Factory GDSkeletalSprite
Factory__sinit: i64 = 0;
Factory__clinit :: proc() -> i64 {
    if Factory__sinit != 0 { return jr_classInitAgain(Factory__sinit, "org.allbinary.game.layer.GDSkeletalSprite$Factory"); }
    Factory__sinit = 1;
    Object__clinit();
    if jexc != 0 { Factory__sinit = 2; }
    return 0;
}
Factory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Factory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Factory__initFields(this);
}
Factory__new_0 :: proc() -> i64 {
    if Factory__sinit != 1 { Factory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Factory, jsize_Factory);
    Factory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
Factory__m_create_2 :: proc(this: i64, p_width: i64, p_height: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
            { return jr_ret(GDSkeletalSprite__sget_EMPTY(), jfm); }
    return 0;
}

// jclass Texture extends Object
// jfield Texture width height pixels
// jref Texture pixels
// jouter Texture GDSkeletalSprite
Texture__sinit: i64 = 0;
Texture__clinit :: proc() -> i64 {
    if Texture__sinit != 0 { return jr_classInitAgain(Texture__sinit, "org.allbinary.game.layer.GDSkeletalSprite$Texture"); }
    Texture__sinit = 1;
    Object__clinit();
    if jexc != 0 { Texture__sinit = 2; }
    return 0;
}
Texture__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Texture__init_1 :: proc(this: i64, p_asset: i64) -> i64 {
    l_asset: i64 = p_asset;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Texture__initFields(this);
    jfm := jr_enter();
    jbody: {
            l_source: i64 = jr_own(GDWorldImage__s_load_1(l_asset)); defer jr_ldrop(&l_source);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            Texture__uset_width(this, (jx(jm_getWidth_0(l_source)) or_break jbody));
            jr_tpop(jfm);
            Texture__uset_height(this, (jx(jm_getHeight_0(l_source)) or_break jbody));
            jr_tpop(jfm);
            Texture__uset_pixels(this, (jx(jr_newArray(ji(Texture__uget_width(this) * Texture__uget_height(this)))) or_break jbody));
            jr_tpop(jfm);
            jm_getRGB_7(l_source, Texture__uget_pixels(this), 0, Texture__uget_width(this), 0, 0, Texture__uget_width(this), Texture__uget_height(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    }
    return 0;
}
Texture__new_1 :: proc(p_asset: i64) -> i64 {
    if Texture__sinit != 1 { Texture__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Texture, jsize_Texture);
    Texture__init_1(this, p_asset);
    if jexc != 0 { return 0; }
    return this;
}

