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
// jimport java.util.Date
// jimport org.allbinary.game.canvas.GDSceneGlobals
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.TimeDelayHelper

// jclass GDUtil extends Object
// jfield GDUtil commonSeps smallIntegerSingletonFactory randomFactory gameGlobalsFactory gameTickDisplayInfoSingleton globalsGameTickTimeDelayHelper adaptResolution resizeMode resolutionWidth resolutionHeight currentSceneName fStringMaker
// jref GDUtil commonSeps smallIntegerSingletonFactory randomFactory gameGlobalsFactory gameTickDisplayInfoSingleton globalsGameTickTimeDelayHelper resizeMode currentSceneName fStringMaker
GDUtil__sinit: i64 = 0;
GDUtil__sv_instance: i64 = 0;
GDUtil__sget_instance :: proc() -> i64 { if GDUtil__sinit != 1 { GDUtil__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDUtil__sv_instance); }
GDUtil__sset_instance :: proc(v: i64) -> i64 { if GDUtil__sinit != 1 { GDUtil__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDUtil__sv_instance, v); return v; }
GDUtil__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDUtil__sv_instance, GDUtil__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDUtil__clinit :: proc() -> i64 {
    if GDUtil__sinit != 0 { return jr_classInitAgain(GDUtil__sinit, "org.allbinary.game.layout.GDUtil"); }
    GDUtil__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDUtil__sinit = 2; return 0; }
    GDUtil__sbody();
    if jexc != 0 { GDUtil__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDUtil__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDUtil__uset_commonSeps(this, CommonSeps__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDUtil__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDUtil__uset_randomFactory(this, MyRandomFactory__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDUtil__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDUtil__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDUtil__uset_globalsGameTickTimeDelayHelper(this, GameTickTimeDelayHelper__new_1(System__s_currentTimeMillis_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDUtil__uset_resizeMode(this, jr_str(""));
    jr_tpop(jfm);
    GDUtil__uset_currentSceneName(this, jr_str(""));
    jr_tpop(jfm);
    GDUtil__uset_fStringMaker(this, StringMaker__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDUtil__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDUtil__initFields(this);
}
GDUtil__new_0 :: proc() -> i64 {
    if GDUtil__sinit != 1 { GDUtil__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDUtil, jsize_GDUtil);
    GDUtil__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDUtil__s_getInstance_0 :: proc() -> i64 {
    if GDUtil__sinit != 1 { GDUtil__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDUtil__sget_instance(), jfm); }
    return 0;
}
GDUtil__m_TimeDelta_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jd(jf(jl2d(jgetf_timeDelta(GDUtil__uget_globalsGameTickTimeDelayHelper(this)))) * jf(jd(0.001))), jfm); }
    return 0;
}
GDUtil__m_setAdaptResolution_3 :: proc(this: i64, p_enabled: i64, p_projectWidth: i64, p_projectHeight: i64) -> i64 {
    l_enabled: i64 = p_enabled;
    l_projectWidth: i64 = p_projectWidth;
    l_projectHeight: i64 = p_projectHeight;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(l_enabled) && jt(jb(GDUtil__uget_resolutionWidth(this) == 0)))), jfm) {
            jm_setResolution_2(this, l_projectWidth, l_projectHeight);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDUtil__uset_adaptResolution(this, l_enabled);
        jr_tpop(jfm);
    return 0;
}
GDUtil__m_setResizeMode_1 :: proc(this: i64, p_mode: i64) -> i64 {
    l_mode: i64 = p_mode;
    jfm := jr_enter();
        GDUtil__uset_resizeMode(this, l_mode);
        jr_tpop(jfm);
    return 0;
}
GDUtil__m_mouseInsideCanvas_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_x: i64 = jm_MouseX_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = jm_MouseY_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(jt(jb(jt(jb(l_x >= 0)) && jt(jb(l_y >= 0)))) && jt(jb(l_x < (jx(jm_ScreenWidth_0(this)) or_break jbody))))) && jt(jb(l_y < jm_getLastHeight_0(GDUtil__uget_gameTickDisplayInfoSingleton(this))))), jfm); }
    }
    return 0;
}
GDUtil__m_setResolution_2 :: proc(this: i64, p_width: i64, p_height: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(l_width > 0)) && jt(jb(l_height > 0)))), jfm) {
            GDUtil__uset_resolutionWidth(this, l_width);
            jr_tpop(jfm);
            GDUtil__uset_resolutionHeight(this, l_height);
            jr_tpop(jfm);
        }
    return 0;
}
GDUtil__m_resetResolution_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDUtil__uset_adaptResolution(this, 0);
        jr_tpop(jfm);
        GDUtil__uset_resizeMode(this, jr_str(""));
        jr_tpop(jfm);
        GDUtil__uset_resolutionWidth(this, 0);
        jr_tpop(jfm);
        GDUtil__uset_resolutionHeight(this, 0);
        jr_tpop(jfm);
    return 0;
}
GDUtil__m_ScreenWidth_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_getLastWidth_0(GDUtil__uget_gameTickDisplayInfoSingleton(this)), jfm); }
    return 0;
}
GDUtil__m_setCurrentSceneName_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
        GDUtil__uset_currentSceneName(this, l_name);
        jr_tpop(jfm);
    return 0;
}
GDUtil__m_CurrentSceneName_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDUtil__uget_currentSceneName(this), jfm); }
    return 0;
}
GDUtil__m_SceneWindowWidth_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_physical: i64 = jm_getLastWidth_0(GDUtil__uget_gameTickDisplayInfoSingleton(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_other: i64 = jm_getLastHeight_0(GDUtil__uget_gameTickDisplayInfoSingleton(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(GDUtil__uget_adaptResolution(this)) && jt(jb(GDUtil__uget_resolutionHeight(this) > 0)))) && jt(jb(l_physical > 0)))) && jt(jb(l_other > 0)))) && jt((jb(jt((jx(jm_equals_1(jr_str("adaptWidth"), GDUtil__uget_resizeMode(this))) or_break jbody)) || jt((jb(jt((jx(jm_equals_1(jr_str("scaleOuter"), GDUtil__uget_resizeMode(this))) or_break jbody)) && jt(jb(jlmul(l_physical, GDUtil__uget_resolutionHeight(this)) > jlmul(l_other, GDUtil__uget_resolutionWidth(this)))))))))))), jfm) {
            { return jr_tv(ji((jldiv(jlmul(GDUtil__uget_resolutionHeight(this), l_physical), l_other))), jfm); }
        }
        { return jr_tv((GDUtil__uget_resolutionWidth(this) if jt(jb(GDUtil__uget_resolutionWidth(this) > 0)) else l_physical), jfm); }
    }
    return 0;
}
GDUtil__m_getWindowHeightScale_1 :: proc(this: i64, p_designHeight: i64) -> i64 {
    l_designHeight: i64 = p_designHeight;
    jfm := jr_enter();
        l_height: i64 = jm_getLastHeight_0(GDUtil__uget_gameTickDisplayInfoSingleton(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv((jd2f(jd(jf((jd2f(jl2d(l_height)))) / jf(jd2f(jl2d(l_designHeight))))) if jt(jb(l_height > 0)) else jd(1.0)), jfm); }
    return 0;
}
GDUtil__m_SceneWindowHeight_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_physical: i64 = jm_getLastHeight_0(GDUtil__uget_gameTickDisplayInfoSingleton(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_other: i64 = jm_getLastWidth_0(GDUtil__uget_gameTickDisplayInfoSingleton(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(GDUtil__uget_adaptResolution(this)) && jt(jb(GDUtil__uget_resolutionWidth(this) > 0)))) && jt(jb(l_physical > 0)))) && jt(jb(l_other > 0)))) && jt((jb(jt((jx(jm_equals_1(jr_str("adaptHeight"), GDUtil__uget_resizeMode(this))) or_break jbody)) || jt((jb(jt((jx(jm_equals_1(jr_str("scaleOuter"), GDUtil__uget_resizeMode(this))) or_break jbody)) && jt(jb(jlmul(l_physical, GDUtil__uget_resolutionWidth(this)) > jlmul(l_other, GDUtil__uget_resolutionHeight(this)))))))))))), jfm) {
            { return jr_tv(ji((jldiv(jlmul(GDUtil__uget_resolutionWidth(this), l_physical), l_other))), jfm); }
        }
        { return jr_tv((GDUtil__uget_resolutionHeight(this) if jt(jb(GDUtil__uget_resolutionHeight(this) > 0)) else l_physical), jfm); }
    }
    return 0;
}
GDUtil__m_createTint_1 :: proc(this: i64, p_argb: i64) -> i64 {
    l_argb: i64 = p_argb;
    jfm := jr_enter();
    jbody: {
        { return jr_ret(jm_createInstanceA_2((jx(BasicColorFactory__s_getInstance_0()) or_break jbody), (l_argb & ji(0xff000000)), (l_argb & 0xffffff)), jfm); }
    }
    return 0;
}
GDUtil__m_RandomInRange_2 :: proc(this: i64, p_a: i64, p_b: i64) -> i64 {
    l_a: i64 = p_a;
    l_b: i64 = p_b;
    jfm := jr_enter();
        { return jr_tv(ji(jr_lmin(l_a, l_b) + jm_Random_1(this, jr_iabs(ji(l_b - l_a)))), jfm); }
    return 0;
}
GDUtil__m_CameraBorderLeft_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jm_CameraX_2(this, jr_str(""), 0)) or_break jbody) - jidiv(jm_SceneWindowWidth_0(this), 2)), jfm); }
    }
    return 0;
}
GDUtil__m_CameraBorderLeft_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jm_CameraBorderLeft_2(this, l_layer, 0), jfm); }
    return 0;
}
GDUtil__m_CameraBorderTop_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jm_CameraBorderTop_2(this, l_layer, 0), jfm); }
    return 0;
}
GDUtil__m_CameraBorderBottom_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jm_CameraBorderBottom_2(this, l_layer, 0), jfm); }
    return 0;
}
GDUtil__m_CameraZoom_2 :: proc(this: i64, p_layer: i64, p_camera: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_camera: i64 = p_camera;
    jfm := jr_enter();
    jbody: {
        { return jr_tv((jm_cameraZoom_1((jx(jgetf_instructions(GDSceneGlobals__s_current_0())) or_break jbody), l_layer) if jt((jx(GDSceneGlobals__s_hasCurrent_0()) or_break jbody)) else jd(1.0)), jfm); }
    }
    return 0;
}
GDUtil__m_CameraBorderLeft_2 :: proc(this: i64, p_layer: i64, p_camera: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_camera: i64 = p_camera;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jm_CameraX_2(this, l_layer, l_camera)) or_break jbody) - jidiv(jm_SceneWindowWidth_0(this), 2)), jfm); }
    }
    return 0;
}
GDUtil__m_CameraBorderTop_2 :: proc(this: i64, p_layer: i64, p_camera: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_camera: i64 = p_camera;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jm_CameraY_2(this, l_layer, l_camera)) or_break jbody) - jidiv(jm_SceneWindowHeight_0(this), 2)), jfm); }
    }
    return 0;
}
GDUtil__m_CameraBorderRight_2 :: proc(this: i64, p_layer: i64, p_camera: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_camera: i64 = p_camera;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jm_CameraBorderLeft_2(this, l_layer, l_camera)) or_break jbody) + jm_SceneWindowWidth_0(this)), jfm); }
    }
    return 0;
}
GDUtil__m_CameraBorderBottom_2 :: proc(this: i64, p_layer: i64, p_camera: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_camera: i64 = p_camera;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jm_CameraBorderTop_2(this, l_layer, l_camera)) or_break jbody) + jm_SceneWindowHeight_0(this)), jfm); }
    }
    return 0;
}
GDUtil__m_CameraBorderTop_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jm_CameraY_2(this, jr_str(""), 0)) or_break jbody) - jidiv(jm_SceneWindowHeight_0(this), 2)), jfm); }
    }
    return 0;
}
GDUtil__m_CameraBorderRight_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jm_CameraBorderLeft_0(this)) or_break jbody) + jm_SceneWindowWidth_0(this)), jfm); }
    }
    return 0;
}
GDUtil__m_CameraBorderRight_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        l_width: i64 = jm_SceneWindowWidth_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(ji(ji(jm_CameraX_2(this, l_layer, 0) - jidiv(l_width, 2)) + l_width), jfm); }
    return 0;
}
GDUtil__m_CameraBorderBottom_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jm_CameraBorderTop_0(this)) or_break jbody) + jm_SceneWindowHeight_0(this)), jfm); }
    }
    return 0;
}
GDUtil__m_CursorX_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jm_MouseX_0(this)) or_break jbody) + jm_CameraBorderLeft_0(this)), jfm); }
    }
    return 0;
}
GDUtil__m_CursorY_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jm_MouseY_0(this)) or_break jbody) + jm_CameraBorderTop_0(this)), jfm); }
    }
    return 0;
}
GDUtil__m_CursorX_2 :: proc(this: i64, p_layer: i64, p_camera: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_camera: i64 = p_camera;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jm_MouseX_0(this)) or_break jbody) + jm_CameraBorderLeft_2(this, l_layer, l_camera)), jfm); }
    }
    return 0;
}
GDUtil__m_CursorY_2 :: proc(this: i64, p_layer: i64, p_camera: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_camera: i64 = p_camera;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jm_MouseY_0(this)) or_break jbody) + jm_CameraBorderTop_2(this, l_layer, l_camera)), jfm); }
    }
    return 0;
}
GDUtil__m_Random_1 :: proc(this: i64, p_range: i64) -> i64 {
    l_range: i64 = p_range;
    jfm := jr_enter();
        { return jr_tv(jm_getAbsoluteNextInt_1(GDUtil__uget_randomFactory(this), ji(l_range + 1)), jfm); }
    return 0;
}
GDUtil__m_DistanceBetweenPositions_4 :: proc(this: i64, p_x: i64, p_y: i64, p_otherX: i64, p_otherY: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_otherX: i64 = p_otherX;
    l_otherY: i64 = p_otherY;
    jfm := jr_enter();
        l_dx: i64 = jd(jf(l_otherX) - jf(l_x));
        jr_tpop(jfm);
        l_dy: i64 = jd(jf(l_otherY) - jf(l_y));
        jr_tpop(jfm);
        { return jr_tv(Math__s_sqrt_1(jd(jf(jd(jf(l_dx) * jf(l_dx))) + jf(jd(jf(l_dy) * jf(l_dy))))), jfm); }
    return 0;
}
GDUtil__m_lerp_3 :: proc(this: i64, p_start: i64, p_end: i64, p_fraction: i64) -> i64 {
    l_start: i64 = p_start;
    l_end: i64 = p_end;
    l_fraction: i64 = p_fraction;
    jfm := jr_enter();
        { return jr_tv(ji(Math__s_round_1(jd(jf(jl2d(l_start)) + jf(jd(jf((jd(jf(jl2d(l_end)) - jf(jl2d(l_start))))) * jf(l_fraction)))))), jfm); }
    return 0;
}
GDUtil__m_RandomWithStep_3 :: proc(this: i64, p_min: i64, p_max: i64, p_step: i64) -> i64 {
    l_min: i64 = p_min;
    l_max: i64 = p_max;
    l_step: i64 = p_step;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(jf(l_max) <= jf(l_min))) || jt(jb(jf(l_step) <= jf(jd(0.0)))))), jfm) {
            { return jr_tv(l_min, jfm); }
        }
        l_intervals: i64 = jd(jf((jd(jf(l_max) - jf(l_min)))) / jf(l_step));
        jr_tpop(jfm);
        l_choices: i64 = jd(jf(Math__s_floor_1(jd(jf(l_intervals) + jf(Math__s_ulp_1(l_intervals))))) + jf(jd(1.0)));
        jr_tpop(jfm);
        { return jr_tv(jr_dmin(l_max, jd(jf(l_min) + jf(jd(jf(Math__s_floor_1(jd(jf(Math__s_random_0()) * jf(l_choices)))) * jf(l_step))))), jfm); }
    return 0;
}
GDUtil__m_RandomWithStep_b_3 :: proc(this: i64, p_min: i64, p_max: i64, p_step: i64) -> i64 {
    l_min: i64 = p_min;
    l_max: i64 = p_max;
    l_step: i64 = p_step;
    jfm := jr_enter();
        if jr_tv(jt(jb(l_max <= l_min)), jfm) {
            { return jr_tv(l_min, jfm); }
        }
        l_stride: i64 = jr_lmax(1, l_step);
        jr_tpop(jfm);
        l_choices: i64 = jladd(jldiv((jlsub(l_max, l_min)), l_stride), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_choices <= Integer__sget_MAX_VALUE())), jfm) {
            { return jr_tv(ji((jladd(l_min, jlmul(jm_Random_1(this, ji(ji(l_choices) - 1)), l_stride)))), jfm); }
        }
        { return jr_tv(ji((jladd(l_min, jlmul(jr_d2l((jd(jf(Math__s_random_0()) * jf(jl2d(l_choices))))), l_stride)))), jfm); }
    return 0;
}
GDUtil__m_RandomFloat_1 :: proc(this: i64, p_range: i64) -> i64 {
    l_range: i64 = p_range;
    jfm := jr_enter();
        if jr_tv(jt(jb(jf(l_range) <= jf(jd(0.0)))), jfm) {
            { return jd(0.0); }
        }
        { return jr_tv(jm_Random_b_1(this, l_range), jfm); }
    return 0;
}
GDUtil__m_Random_b_1 :: proc(this: i64, p_range: i64) -> i64 {
    l_range: i64 = p_range;
    jfm := jr_enter();
        { return jr_tv(jd2f(jd(jf((jd2f(jl2d(jm_getAbsoluteNextInt_1(GDUtil__uget_randomFactory(this), jr_d2i((jd(jf(l_range) * jf(jd(1000.0)))))))))) / jf(jd(1000.0)))), jfm); }
    return 0;
}
GDUtil__m_RandomFloatInRange_2 :: proc(this: i64, p_min: i64, p_max: i64) -> i64 {
    l_min: i64 = p_min;
    l_max: i64 = p_max;
    jfm := jr_enter();
        l_next: i64 = (jd(jf(l_max) - jf(l_min)));
        jr_tpop(jfm);
        l_nextF: i64 = jd2f(jd(jf(jd2f(l_next)) * jf(jd(1000.0))));
        jr_tpop(jfm);
        l_nextI: i64 = Math__s_roundFloat_1(l_nextF);
        jr_tpop(jfm);
        l_random: i64 = jm_getAbsoluteNextInt_1(GDUtil__uget_randomFactory(this), l_nextI);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_randomF: i64 = jd2f(jl2d(l_random));
        l_result: i64 = jd2f(jd(jf(jd2f(l_min)) + jf((jd2f(jd(jf(l_randomF) / jf(jd(1000.0))))))));
        jr_tpop(jfm);
        { return jr_tv(l_result, jfm); }
    return 0;
}
GDUtil__m_RandomFloatInRange_b_2 :: proc(this: i64, p_min: i64, p_max: i64) -> i64 {
    l_min: i64 = p_min;
    l_max: i64 = p_max;
    jfm := jr_enter();
        l_nextF: i64 = jd2f(jd(jf((jd2f(jd(jf(l_max) - jf(l_min))))) * jf(jd(1000.0))));
        jr_tpop(jfm);
        l_nextI: i64 = Math__s_roundFloat_1(l_nextF);
        jr_tpop(jfm);
        l_random: i64 = jm_getAbsoluteNextInt_1(GDUtil__uget_randomFactory(this), l_nextI);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_randomF: i64 = jd2f(jl2d(l_random));
        l_result: i64 = jd2f(jd(jf(l_min) + jf((jd2f(jd(jf(l_randomF) / jf(jd(1000.0))))))));
        jr_tpop(jfm);
        { return jr_tv(l_result, jfm); }
    return 0;
}
GDUtil__m_Variable_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}
GDUtil__m_Variable_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}
GDUtil__m_Variable_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}
GDUtil__m_Variable_d_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(l_value, jfm); }
    return 0;
}
GDUtil__m_VariableString_1 :: proc(this: i64, p_string: i64) -> i64 {
    l_string: i64 = p_string;
    jfm := jr_enter();
        { return jr_ret(l_string, jfm); }
    return 0;
}
GDUtil__m_VariableString_b_1 :: proc(this: i64, p_anyType: i64) -> i64 {
    l_anyType: i64 = p_anyType;
    jfm := jr_enter();
        { return jr_ret(jm_toString_0(l_anyType), jfm); }
    return 0;
}
GDUtil__m_VariableString_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}
GDUtil__m_VariableChildCount_1 :: proc(this: i64, p_array: i64) -> i64 {
    l_array: i64 = p_array;
    jfm := jr_enter();
        { return jr_tv(jr_alen(l_array), jfm); }
    return 0;
}
GDUtil__m_VariableChildCount_b_1 :: proc(this: i64, p_array: i64) -> i64 {
    l_array: i64 = p_array;
    jfm := jr_enter();
        { return jr_tv(jr_alen(l_array), jfm); }
    return 0;
}
GDUtil__m_GlobalVariable_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(l_value, jfm); }
    return 0;
}
GDUtil__m_GlobalVariable_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}
GDUtil__m_GlobalVariable_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}
GDUtil__m_GlobalVariable_d_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}
GDUtil__m_GlobalVariableString_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(jr_strOfLong(l_value), jfm); }
    return 0;
}
GDUtil__m_GlobalVariableString_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(jr_strOfLong(l_value), jfm); }
    return 0;
}
GDUtil__m_GlobalVariableString_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(l_value, jfm); }
    return 0;
}
GDUtil__m_GlobalVariableChildCount_1 :: proc(this: i64, p_array: i64) -> i64 {
    l_array: i64 = p_array;
    jfm := jr_enter();
        { return jr_tv(jr_alen(l_array), jfm); }
    return 0;
}
GDUtil__m_GlobalVariableChildCount_b_1 :: proc(this: i64, p_array: i64) -> i64 {
    l_array: i64 = p_array;
    jfm := jr_enter();
        { return jr_tv(jr_alen(l_array), jfm); }
    return 0;
}
GDUtil__m_GlobalVariableChildCount_c_1 :: proc(this: i64, p_array: i64) -> i64 {
    l_array: i64 = p_array;
    jfm := jr_enter();
        { return jr_tv(jr_alen(l_array), jfm); }
    return 0;
}
GDUtil__m_GlobalVarToJSON_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(l_value, jfm); }
    return 0;
}
GDUtil__m_GlobalVarToJSON_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(jr_strOfLong(l_value), jfm); }
    return 0;
}
GDUtil__m_GlobalVarToJSON_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(jr_strOfLong(l_value), jfm); }
    return 0;
}
GDUtil__m_ToJSONType_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(jm_getJSONType_0(l_value), jfm); }
    return 0;
}
GDUtil__m_ToJSON_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(jm_toJSONAsString_0(l_value), jfm); }
    return 0;
}
GDUtil__m_ToJSON_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(l_value, jfm); }
    return 0;
}
GDUtil__m_ToJSON_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(jr_strOfLong(l_value), jfm); }
    return 0;
}
GDUtil__m_ToJSON_d_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(jr_strOfLong(l_value), jfm); }
    return 0;
}
GDUtil__m_SceneInstancesCount_1 :: proc(this: i64, p_size: i64) -> i64 {
    l_size: i64 = p_size;
    jfm := jr_enter();
        { return jr_tv(l_size, jfm); }
    return 0;
}
GDUtil__m_MouseX_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_getX_0((jx(jgetf_point(GDUtil__uget_gameGlobalsFactory(this))) or_break jbody)), jfm); }
    }
    return 0;
}
GDUtil__m_MouseY_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_getY_0((jx(jgetf_point(GDUtil__uget_gameGlobalsFactory(this))) or_break jbody)), jfm); }
    }
    return 0;
}
GDUtil__m_MouseX_2 :: proc(this: i64, p_layer: i64, p_camera: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_camera: i64 = p_camera;
    jfm := jr_enter();
    jbody: {
        l_zoom: i64 = (jm_cameraZoom_1((jx(jgetf_instructions(GDSceneGlobals__s_current_0())) or_break jbody), l_layer) if jt((jx(GDSceneGlobals__s_hasCurrent_0()) or_break jbody)) else jd(1.0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_offset: i64 = ji((jx(jm_MouseX_0(this)) or_break jbody) - jidiv(jm_SceneWindowWidth_0(this), 2));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(ji(jm_CameraX_2(this, l_layer, l_camera) + ji(Math__s_round_1(jd(jf(jl2d(l_offset)) / jf(l_zoom))))), jfm); }
    }
    return 0;
}
GDUtil__m_MouseY_2 :: proc(this: i64, p_layer: i64, p_camera: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_camera: i64 = p_camera;
    jfm := jr_enter();
    jbody: {
        l_zoom: i64 = (jm_cameraZoom_1((jx(jgetf_instructions(GDSceneGlobals__s_current_0())) or_break jbody), l_layer) if jt((jx(GDSceneGlobals__s_hasCurrent_0()) or_break jbody)) else jd(1.0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_offset: i64 = ji((jx(jm_MouseY_0(this)) or_break jbody) - jidiv(jm_SceneWindowHeight_0(this), 2));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(ji(jm_CameraY_2(this, l_layer, l_camera) + ji(Math__s_round_1(jd(jf(jl2d(l_offset)) / jf(l_zoom))))), jfm); }
    }
    return 0;
}
GDUtil__m_CameraCenterX_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_CameraX_2(this, jr_str(""), 0), jfm); }
    return 0;
}
GDUtil__m_CameraCenterY_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_CameraY_2(this, jr_str(""), 0), jfm); }
    return 0;
}
GDUtil__m_CameraCenterX_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jm_CameraX_2(this, l_layer, 0), jfm); }
    return 0;
}
GDUtil__m_CameraCenterY_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jm_CameraY_2(this, l_layer, 0), jfm); }
    return 0;
}
GDUtil__m_CameraCenterX_2 :: proc(this: i64, p_layer: i64, p_camera: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_camera: i64 = p_camera;
    jfm := jr_enter();
        { return jr_tv(jm_CameraX_2(this, l_layer, l_camera), jfm); }
    return 0;
}
GDUtil__m_CameraCenterY_2 :: proc(this: i64, p_layer: i64, p_camera: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_camera: i64 = p_camera;
    jfm := jr_enter();
        { return jr_tv(jm_CameraY_2(this, l_layer, l_camera), jfm); }
    return 0;
}
GDUtil__m_CameraX_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_CameraX_2(this, jr_str(""), 0), jfm); }
    return 0;
}
GDUtil__m_CameraX_2 :: proc(this: i64, p_layer: i64, p_camera: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_camera: i64 = p_camera;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((((jx(jm_cameraLeft_1((jx(jgetf_instructions(GDSceneGlobals__s_current_0())) or_break jbody), l_layer)) or_break jbody) if jt((jx(GDSceneGlobals__s_hasCurrent_0()) or_break jbody)) else 0)) + jidiv(jm_SceneWindowWidth_0(this), 2)), jfm); }
    }
    return 0;
}
GDUtil__m_CameraY_2 :: proc(this: i64, p_layer: i64, p_camera: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_camera: i64 = p_camera;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((((jx(jm_cameraTop_1((jx(jgetf_instructions(GDSceneGlobals__s_current_0())) or_break jbody), l_layer)) or_break jbody) if jt((jx(GDSceneGlobals__s_hasCurrent_0()) or_break jbody)) else 0)) + jidiv(jm_SceneWindowHeight_0(this), 2)), jfm); }
    }
    return 0;
}
GDUtil__m_CameraWidth_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_CameraWidth_2(this, jr_str(""), 0), jfm); }
    return 0;
}
GDUtil__m_CameraHeight_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_CameraHeight_2(this, jr_str(""), 0), jfm); }
    return 0;
}
GDUtil__m_CameraWidth_2 :: proc(this: i64, p_layer: i64, p_camera: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_camera: i64 = p_camera;
    jfm := jr_enter();
        { return jr_tv(jm_SceneWindowWidth_0(this), jfm); }
    return 0;
}
GDUtil__m_CameraHeight_2 :: proc(this: i64, p_layer: i64, p_camera: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_camera: i64 = p_camera;
    jfm := jr_enter();
        { return jr_tv(jm_SceneWindowHeight_0(this), jfm); }
    return 0;
}
GDUtil__m_TimerElapsedTime_1 :: proc(this: i64, p_timeDelayHelper: i64) -> i64 {
    l_timeDelayHelper: i64 = p_timeDelayHelper;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jldiv(jm_getElapsed_1(l_timeDelayHelper, (jx(jgetf_lastStartTime(GDUtil__uget_globalsGameTickTimeDelayHelper(this))) or_break jbody)), 1000), jfm); }
    }
    return 0;
}
GDUtil__m_GetArgumentAsNumber_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}
GDUtil__m_trunc_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(jr_d2i(l_value), jfm); }
    return 0;
}
GDUtil__m_floor_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}
GDUtil__m_floor_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(jd2f(jl2d(l_value)), jfm); }
    return 0;
}
GDUtil__m_floor_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(jd2f(Math__s_floor_1(l_value)), jfm); }
    return 0;
}
GDUtil__m_floor_d_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(jr_d2i(Math__s_floor_1(l_value)), jfm); }
    return 0;
}
GDUtil__m_mod_2 :: proc(this: i64, p_value: i64, p_mod: i64) -> i64 {
    l_value: i64 = p_value;
    l_mod: i64 = p_mod;
    jfm := jr_enter();
        { return jr_tv(jd2f((jr_drem(l_value, l_mod))), jfm); }
    return 0;
}
GDUtil__m_mod_b_2 :: proc(this: i64, p_value: i64, p_mod: i64) -> i64 {
    l_value: i64 = p_value;
    l_mod: i64 = p_mod;
    jfm := jr_enter();
        { return jr_tv(jirem(l_value, l_mod), jfm); }
    return 0;
}
GDUtil__m_XFromAngleAndDistance_2 :: proc(this: i64, p_degrees: i64, p_distance: i64) -> i64 {
    l_degrees: i64 = p_degrees;
    l_distance: i64 = p_distance;
    jfm := jr_enter();
        { return jr_tv(jd(jf(l_distance) * jf(Math__s_cos_1(Math__s_toRadians_1(l_degrees)))), jfm); }
    return 0;
}
GDUtil__m_YFromAngleAndDistance_2 :: proc(this: i64, p_degrees: i64, p_distance: i64) -> i64 {
    l_degrees: i64 = p_degrees;
    l_distance: i64 = p_distance;
    jfm := jr_enter();
        { return jr_tv(jd(jf(l_distance) * jf(Math__s_sin_1(Math__s_toRadians_1(l_degrees)))), jfm); }
    return 0;
}
GDUtil__m_AngleDifference_2 :: proc(this: i64, p_first: i64, p_second: i64) -> i64 {
    l_first: i64 = p_first;
    l_second: i64 = p_second;
    jfm := jr_enter();
        { return jr_tv(Math__s_IEEEremainder_2(jd(jf(l_first) - jf(l_second)), jd(360.0)), jfm); }
    return 0;
}
GDUtil__m_AngleBetweenPositions_4 :: proc(this: i64, p_x1: i64, p_y1: i64, p_x2: i64, p_y2: i64) -> i64 {
    l_x1: i64 = p_x1;
    l_y1: i64 = p_y1;
    l_x2: i64 = p_x2;
    l_y2: i64 = p_y2;
    jfm := jr_enter();
        { return jr_tv(Math__s_toDegrees_1(Math__s_atan2_2(jd(jf(l_y2) - jf(l_y1)), jd(jf(l_x2) - jf(l_x1)))), jfm); }
    return 0;
}
GDUtil__m_clamp_3 :: proc(this: i64, p_value: i64, p_minimum: i64, p_maximum: i64) -> i64 {
    l_value: i64 = p_value;
    l_minimum: i64 = p_minimum;
    l_maximum: i64 = p_maximum;
    jfm := jr_enter();
        { return jr_tv(jr_lmin(l_maximum, jr_lmax(l_minimum, l_value)), jfm); }
    return 0;
}
GDUtil__m_round_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}
GDUtil__m_round_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}
GDUtil__m_round_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(Math__s_round_1(l_value), jfm); }
    return 0;
}
GDUtil__m_round_d_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(jd2f(jl2d(Math__s_roundFloat_1(l_value))), jfm); }
    return 0;
}
GDUtil__m_abs_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(jr_iabs(l_value), jfm); }
    return 0;
}
GDUtil__m_abs_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(jr_dabs(l_value), jfm); }
    return 0;
}
GDUtil__m_abs_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(jr_dabs(l_value), jfm); }
    return 0;
}
GDUtil__m_log2_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(Math__s_log_1(jl2d(l_value)), jfm); }
    return 0;
}
GDUtil__m_sqrt_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(Math__s_sqrt_1(l_value), jfm); }
    return 0;
}
GDUtil__m_sin_1 :: proc(this: i64, p_angle: i64) -> i64 {
    l_angle: i64 = p_angle;
    jfm := jr_enter();
        { return jr_tv(Math__s_sin_1(l_angle), jfm); }
    return 0;
}
GDUtil__m_cos_1 :: proc(this: i64, p_angle: i64) -> i64 {
    l_angle: i64 = p_angle;
    jfm := jr_enter();
        { return jr_tv(Math__s_cos_1(l_angle), jfm); }
    return 0;
}
GDUtil__m_min_2 :: proc(this: i64, p_first: i64, p_second: i64) -> i64 {
    l_first: i64 = p_first;
    l_second: i64 = p_second;
    jfm := jr_enter();
        { return jr_tv(jr_dmin(l_first, l_second), jfm); }
    return 0;
}
GDUtil__m_max_2 :: proc(this: i64, p_first: i64, p_second: i64) -> i64 {
    l_first: i64 = p_first;
    l_second: i64 = p_second;
    jfm := jr_enter();
        { return jr_tv(jr_dmax(l_first, l_second), jfm); }
    return 0;
}
GDUtil__m_min_b_2 :: proc(this: i64, p_min: i64, p_max: i64) -> i64 {
    l_min: i64 = p_min;
    l_max: i64 = p_max;
    jfm := jr_enter();
        { return jr_tv(jr_lmin(l_min, l_max), jfm); }
    return 0;
}
GDUtil__m_max_b_2 :: proc(this: i64, p_min: i64, p_max: i64) -> i64 {
    l_min: i64 = p_min;
    l_max: i64 = p_max;
    jfm := jr_enter();
        { return jr_tv(jr_lmax(l_min, l_max), jfm); }
    return 0;
}
GDUtil__m_ceil_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(jr_d2i(Math__s_ceil_1(l_value)), jfm); }
    return 0;
}
GDUtil__m_ToRad_1 :: proc(this: i64, p_angdeg: i64) -> i64 {
    l_angdeg: i64 = p_angdeg;
    jfm := jr_enter();
        { return jr_tv(l_angdeg, jfm); }
    return 0;
}
GDUtil__m_Time_1 :: proc(this: i64, p_field: i64) -> i64 {
    l_field: i64 = p_field;
    jfm := jr_enter();
    jbody: {
        l_now: i64 = jr_own(Date__new_0()); defer jr_ldrop(&l_now);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsw_1: {
            jswitch_1 := jr_own(l_field); defer jr_ldrop(&jswitch_1); jr_tpop(jfm);
            if jr_seq(jswitch_1, jr_str("timestamp")) {
                { return jr_tv(jm_getTime_0(l_now), jfm); }
            } else if jr_seq(jswitch_1, jr_str("hour")) {
                { return jr_tv(jm_getHours_0(l_now), jfm); }
            } else if jr_seq(jswitch_1, jr_str("min")) {
                { return jr_tv(jm_getMinutes_0(l_now), jfm); }
            } else if jr_seq(jswitch_1, jr_str("sec")) {
                { return jr_tv(jm_getSeconds_0(l_now), jfm); }
            } else if jr_seq(jswitch_1, jr_str("mday")) {
                { return jr_tv(jm_getDate_0(l_now), jfm); }
            } else if jr_seq(jswitch_1, jr_str("mon")) {
                { return jr_tv(jm_getMonth_0(l_now), jfm); }
            } else if jr_seq(jswitch_1, jr_str("year")) {
                { return jr_tv(jm_getYear_0(l_now), jfm); }
            } else if jr_seq(jswitch_1, jr_str("wday")) {
                { return jr_tv(jm_getDay_0(l_now), jfm); }
            } else if jr_seq(jswitch_1, jr_str("yday")) {
                { return jr_tv(jldiv((jlsub((jx(jm_getTime_0(l_now)) or_break jbody), jm_getTime_0((jx(Date__new_3((jx(jm_getYear_0(l_now)) or_break jbody), 0, 0)) or_break jbody)))), 86400000), jfm); }
            } else {
                { return 0; }
            }
        }
    }
    return 0;
}
GDUtil__m_TimeFromStart_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jldiv(jm_getTimeFromStart_0(GDUtil__uget_globalsGameTickTimeDelayHelper(this)), 100), jfm); }
    return 0;
}
GDUtil__m_NewLine_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jgetf_NEW_LINE(GDUtil__uget_commonSeps(this)), jfm); }
    return 0;
}
GDUtil__m_LastTouchId_0 :: proc(this: i64) -> i64 {
        { return 0; }
    return 0;
}
GDUtil__m_LastEndedTouchId_0 :: proc(this: i64) -> i64 {
        { return 0; }
    return 0;
}
GDUtil__m_StartedTouchCount_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_startedTouches_0((jx(jgetf_instructions(GDSceneGlobals__s_current_0())) or_break jbody)), jfm); }
    }
    return 0;
}
GDUtil__m_StartedTouchId_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_startedId_1((jx(jgetf_instructions(GDSceneGlobals__s_current_0())) or_break jbody), l_index), jfm); }
    }
    return 0;
}
GDUtil__m_TouchX_1 :: proc(this: i64, p_touchId: i64) -> i64 {
    l_touchId: i64 = p_touchId;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_touchCoordinate_2((jx(jgetf_instructions(GDSceneGlobals__s_current_0())) or_break jbody), l_touchId, 1), jfm); }
    }
    return 0;
}
GDUtil__m_TouchY_1 :: proc(this: i64, p_touchId: i64) -> i64 {
    l_touchId: i64 = p_touchId;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_touchCoordinate_2((jx(jgetf_instructions(GDSceneGlobals__s_current_0())) or_break jbody), l_touchId, 0), jfm); }
    }
    return 0;
}
GDUtil__m_TouchX_3 :: proc(this: i64, p_touchId: i64, p_name: i64, p_unknown: i64) -> i64 {
    l_touchId: i64 = p_touchId;
    l_name: i64 = p_name;
    l_unknown: i64 = p_unknown;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jm_TouchX_1(this, l_touchId)) or_break jbody) + jm_cameraLeft_1((jx(jgetf_instructions(GDSceneGlobals__s_current_0())) or_break jbody), l_name)), jfm); }
    }
    return 0;
}
GDUtil__m_TouchY_3 :: proc(this: i64, p_touchId: i64, p_name: i64, p_unknown: i64) -> i64 {
    l_touchId: i64 = p_touchId;
    l_name: i64 = p_name;
    l_unknown: i64 = p_unknown;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji((jx(jm_TouchY_1(this, l_touchId)) or_break jbody) + jm_cameraTop_1((jx(jgetf_instructions(GDSceneGlobals__s_current_0())) or_break jbody), l_name)), jfm); }
    }
    return 0;
}
GDUtil__m_ToNumber_1 :: proc(this: i64, p_string: i64) -> i64 {
    l_string: i64 = p_string;
    jfm := jr_enter();
        { return jr_tv(Float__s_parseFloat_1(l_string), jfm); }
    return 0;
}
GDUtil__m_StrLength_1 :: proc(this: i64, p_string: i64) -> i64 {
    l_string: i64 = p_string;
    jfm := jr_enter();
        { return jr_tv(jm_length_0(l_string), jfm); }
    return 0;
}
GDUtil__m_StrFind_2 :: proc(this: i64, p_string: i64, p_key: i64) -> i64 {
    l_string: i64 = p_string;
    l_key: i64 = p_key;
    jfm := jr_enter();
        { return jr_tv(jm_indexOf_1(l_string, l_key), jfm); }
    return 0;
}
GDUtil__m_StrReplaceAll_3 :: proc(this: i64, p_string: i64, p_find: i64, p_replace: i64) -> i64 {
    l_string: i64 = p_string;
    l_find: i64 = p_find;
    l_replace: i64 = p_replace;
    jfm := jr_enter();
        { return jr_ret(jm_replace_2(l_string, l_find, l_replace), jfm); }
    return 0;
}
GDUtil__m_SubStr_3 :: proc(this: i64, p_string: i64, p_startIndex: i64, p_endIndex: i64) -> i64 {
    l_string: i64 = p_string;
    l_startIndex: i64 = p_startIndex;
    l_endIndex: i64 = p_endIndex;
    jfm := jr_enter();
        { return jr_ret(jm_substring_2(l_string, l_startIndex, l_endIndex), jfm); }
    return 0;
}
GDUtil__m_ToString_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(l_value, jfm); }
    return 0;
}
GDUtil__m_ToString_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_abs_1(this, l_value)) or_break jbody) > 499)), jfm) {
            { return jr_ret(jr_strOfLong(l_value), jfm); }
        } else {
            { return jr_ret(jm_getString_1(GDUtil__uget_smallIntegerSingletonFactory(this), l_value), jfm); }
        }
    }
    return 0;
}
GDUtil__m_ToString_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(jr_strOfLong(l_value), jfm); }
    return 0;
}
GDUtil__m_LargeNumberToString_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(jr_strOfLong(l_value), jfm); }
    return 0;
}
GDUtil__m_LargeNumberToString_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(jr_strOfLong(jr_d2l(l_value)), jfm); }
    return 0;
}
GDUtil__m_ToString_d_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        jm_delete_2(GDUtil__uget_fStringMaker(this), 0, (jx(jm_length_0(GDUtil__uget_fStringMaker(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jm_toString_0((jx(jm_appendfloat_1(GDUtil__uget_fStringMaker(this), l_value)) or_break jbody)), jfm); }
    }
    return 0;
}
GDUtil__m_ToNotString_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}

