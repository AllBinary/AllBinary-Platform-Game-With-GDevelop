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
GDConfig__sinit: i64 = 0;
GDConfig__sv_instance: i64 = 0;
GDConfig__sget_instance :: proc() -> i64 { GDConfig__clinit(); return GDConfig__sv_instance; }
GDConfig__sset_instance :: proc(v: i64) -> i64 { GDConfig__clinit(); GDConfig__sv_instance = v; return v; }
GDConfig__clinit :: proc() -> i64 {
    if GDConfig__sinit != 0 { return 0; }
    GDConfig__sinit = 1;
    Object__clinit();
    GDConfig__sv_instance = GDConfig__new_0();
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
    GDConfig__clinit();
    this := jnew(jcid_GDConfig, jsize_GDConfig);
    GDConfig__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDConfig__s_getInstance_0 :: proc() -> i64 {
    GDConfig__clinit();
        { return GDConfig__sget_instance(); }
    return 0;
}
GDConfig__m_getScale_0 :: proc(this: i64) -> i64 {
        if jt(AndroidUtil__s_isAndroid_0()) {
            { return jd(0.75); }
        } else {
            { return jd(1.0); }
        }
    return 0;
}
GDConfig__m_getScale2_0 :: proc(this: i64) -> i64 {
        if jt(AndroidUtil__s_isAndroid_0()) {
            { return jd(0.75); }
        } else {
            { return jd(2.0); }
        }
    return 0;
}
GDConfig__m_getInverseScale_0 :: proc(this: i64) -> i64 {
        if jt(AndroidUtil__s_isAndroid_0()) {
            { return jd(1.0); }
        } else {
            { return jd(0.75); }
        }
    return 0;
}
GDConfig__m_getScaleHack_0 :: proc(this: i64) -> i64 {
        if jt(jb(jt(SWTUtil__sget_isSWT()) || jt(AndroidUtil__s_isAndroid_0()))) {
            { return 2; }
        } else {
            { return 3; }
        }
    return 0;
}
GDConfig__m_getFontScale_1 :: proc(this: i64, p_fontSize: i64) -> i64 {
    l_fontSize: i64 = p_fontSize;
        if jt(AndroidUtil__s_isAndroid_0()) {
            { return l_fontSize; }
        } else {
            { return jd2f(jd(jf(l_fontSize) / jf(jd(2.0)))); }
        }
    return 0;
}
GDConfig__m_getGameScale_3 :: proc(this: i64, p_androidScale: i64, p_htmlScale: i64, p_j2seScale: i64) -> i64 {
    l_androidScale: i64 = p_androidScale;
    l_htmlScale: i64 = p_htmlScale;
    l_j2seScale: i64 = p_j2seScale;
        if jt(AndroidUtil__s_isAndroid_0()) {
            { return l_androidScale; }
        } else {
            if jt(J2MEUtil__s_isHTML_0()) {
                { return l_htmlScale; }
            } else {
                { return l_j2seScale; }
            }
        }
    return 0;
}
GDConfig__m_getScaleThreed_1 :: proc(this: i64, p_layoutScale: i64) -> i64 {
    l_layoutScale: i64 = p_layoutScale;
        l_features: i64 = Features__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_openGLFeatureFactory: i64 = OpenGLFeatureFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_isThreed: i64 = 0;
        if jt(jb(jt(jm_isFeature_1(l_features, jgetf_OPENGL_2D_AND_3D(l_openGLFeatureFactory))) || jt(jm_isFeature_1(l_features, jgetf_OPENGL_3D(l_openGLFeatureFactory))))) {
            l_isThreed = 1;
        }
        if jt(jb(jt(AndroidUtil__s_isAndroid_0()) && jt(l_isThreed))) {
            { return l_layoutScale; }
        } else {
            { return jd(1.0); }
        }
    return 0;
}

