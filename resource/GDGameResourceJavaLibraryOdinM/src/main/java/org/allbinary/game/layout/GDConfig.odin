/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layout
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.layer.SWTUtil
// jimport org.allbinary.graphics.opengles.OpenGLFeatureFactory

// jclass GDConfig extends Object
// jfield GDConfig fingerControls exactText
GDConfig__sinit: i64 = 0;
GDConfig__sv_instance: i64 = 0;
GDConfig__sget_instance :: proc() -> i64 { if GDConfig__sinit != 1 { GDConfig__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDConfig__sv_instance); }
GDConfig__sset_instance :: proc(v: i64) -> i64 { if GDConfig__sinit != 1 { GDConfig__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDConfig__sv_instance, v); return v; }
GDConfig__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDConfig__sv_instance, GDConfig__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDConfig__clinit :: proc() -> i64 {
    if GDConfig__sinit != 0 { return jr_classInitAgain(GDConfig__sinit, "org.allbinary.game.layout.GDConfig"); }
    GDConfig__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDConfig__sinit = 2; return 0; }
    GDConfig__sbody();
    if jexc != 0 { GDConfig__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDConfig__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDConfig__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDConfig__initFields(this);
}
GDConfig__new_0 :: proc() -> i64 {
    if GDConfig__sinit != 1 { GDConfig__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDConfig, jsize_GDConfig);
    GDConfig__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDConfig__s_getInstance_0 :: proc() -> i64 {
    if GDConfig__sinit != 1 { GDConfig__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDConfig__sget_instance(), jfm); }
    return 0;
}
GDConfig__m_getScale_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(AndroidUtil__s_isAndroid_0()) or_break jbody)), jfm) {
            { return jd(0.75); }
        } else {
            { return jd(1.0); }
        }
    }
    return 0;
}
GDConfig__m_getScale2_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(AndroidUtil__s_isAndroid_0()) or_break jbody)), jfm) {
            { return jd(0.75); }
        } else {
            { return jd(2.0); }
        }
    }
    return 0;
}
GDConfig__m_getInverseScale_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(AndroidUtil__s_isAndroid_0()) or_break jbody)), jfm) {
            { return jd(1.0); }
        } else {
            { return jd(0.75); }
        }
    }
    return 0;
}
GDConfig__m_getScaleHack_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt((jx(SWTUtil__sget_isSWT()) or_break jbody)) || jt((jx(AndroidUtil__s_isAndroid_0()) or_break jbody)))), jfm) {
            { return 2; }
        } else {
            { return 3; }
        }
    }
    return 0;
}
GDConfig__m_getFontScale_1 :: proc(this: i64, p_fontSize: i64) -> i64 {
    l_fontSize: i64 = p_fontSize;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(AndroidUtil__s_isAndroid_0()) or_break jbody)), jfm) {
            { return jr_tv(l_fontSize, jfm); }
        } else {
            { return jr_tv(jd2f(jd(jf(l_fontSize) / jf(jd(2.0)))), jfm); }
        }
    }
    return 0;
}
GDConfig__m_getGameScale_3 :: proc(this: i64, p_androidScale: i64, p_htmlScale: i64, p_j2seScale: i64) -> i64 {
    l_androidScale: i64 = p_androidScale;
    l_htmlScale: i64 = p_htmlScale;
    l_j2seScale: i64 = p_j2seScale;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(AndroidUtil__s_isAndroid_0()) or_break jbody)), jfm) {
            { return jr_tv(l_androidScale, jfm); }
        } else {
            if jr_tv(jt((jx(J2MEUtil__s_isHTML_0()) or_break jbody)), jfm) {
                { return jr_tv(l_htmlScale, jfm); }
            } else {
                { return jr_tv(l_j2seScale, jfm); }
            }
        }
    }
    return 0;
}
GDConfig__m_setFingerControls_1 :: proc(this: i64, p_fingerControls: i64) -> i64 {
    l_fingerControls: i64 = p_fingerControls;
    jfm := jr_enter();
        GDConfig__uset_fingerControls(this, l_fingerControls);
        jr_tpop(jfm);
    return 0;
}
GDConfig__m_isFingerControls_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDConfig__uget_fingerControls(this), jfm); }
    return 0;
}
GDConfig__m_setExactText_1 :: proc(this: i64, p_exactText: i64) -> i64 {
    l_exactText: i64 = p_exactText;
    jfm := jr_enter();
        GDConfig__uset_exactText(this, l_exactText);
        jr_tpop(jfm);
    return 0;
}
GDConfig__m_getTextScale_1 :: proc(this: i64, p_layoutScale: i64) -> i64 {
    l_layoutScale: i64 = p_layoutScale;
    jfm := jr_enter();
        { return jr_tv((jd(1.0) if jt(GDConfig__uget_exactText(this)) else jm_getScaleThreed_1(this, l_layoutScale)), jfm); }
    return 0;
}
GDConfig__m_getScaleThreed_1 :: proc(this: i64, p_layoutScale: i64) -> i64 {
    l_layoutScale: i64 = p_layoutScale;
    jfm := jr_enter();
    jbody: {
        l_features: i64 = jr_own(Features__s_getInstance_0()); defer jr_ldrop(&l_features);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_openGLFeatureFactory: i64 = jr_own(OpenGLFeatureFactory__s_getInstance_0()); defer jr_ldrop(&l_openGLFeatureFactory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_isThreed: i64 = 0;
        if jr_tv(jt(jb(jt((jx(jm_isFeature_1(l_features, (jx(jgetf_OPENGL_2D_AND_3D(l_openGLFeatureFactory)) or_break jbody))) or_break jbody)) || jt((jx(jm_isFeature_1(l_features, (jx(jgetf_OPENGL_3D(l_openGLFeatureFactory)) or_break jbody))) or_break jbody)))), jfm) {
            l_isThreed = 1;
            jr_tpop(jfm);
        }
        if jr_tv(jt(jb(jt((jx(AndroidUtil__s_isAndroid_0()) or_break jbody)) && jt(l_isThreed))), jfm) {
            { return jr_tv(l_layoutScale, jfm); }
        } else {
            { return jd(1.0); }
        }
    }
    return 0;
}

