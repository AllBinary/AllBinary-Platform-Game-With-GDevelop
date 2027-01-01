/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.game.input.GameInputProcessor
// jimport org.allbinary.game.input.InputFactory

// jclass GDSceneGlobals extends Object
// jfield GDSceneGlobals instructions anyKeyProcessorArray inputProcessorArray unmappedInputProcessorArray
// jref GDSceneGlobals instructions anyKeyProcessorArray inputProcessorArray unmappedInputProcessorArray
GDSceneGlobals__sinit: i64 = 0;
GDSceneGlobals__sv_ACTIVE: i64 = 0;
GDSceneGlobals__sget_ACTIVE :: proc() -> i64 { if GDSceneGlobals__sinit != 1 { GDSceneGlobals__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDSceneGlobals__sv_ACTIVE); }
GDSceneGlobals__sset_ACTIVE :: proc(v: i64) -> i64 { if GDSceneGlobals__sinit != 1 { GDSceneGlobals__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDSceneGlobals__sv_ACTIVE, v); return v; }
GDSceneGlobals__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDSceneGlobals__sv_ACTIVE, ThreadLocal__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDSceneGlobals__clinit :: proc() -> i64 {
    if GDSceneGlobals__sinit != 0 { return jr_classInitAgain(GDSceneGlobals__sinit, "org.allbinary.game.canvas.GDSceneGlobals"); }
    GDSceneGlobals__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDSceneGlobals__sinit = 2; return 0; }
    GDSceneGlobals__sbody();
    if jexc != 0 { GDSceneGlobals__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDSceneGlobals__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDSceneGlobals__uset_instructions(this, GDInstructionState__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDSceneGlobals__uset_anyKeyProcessorArray(this, jr_newArrayR(1));
    jr_tpop(jfm);
    GDSceneGlobals__uset_inputProcessorArray(this, jr_newArrayR(jgetf_MAX(InputFactory__s_getInstance_0())));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDSceneGlobals__uset_unmappedInputProcessorArray(this, jr_newArrayR(jgetf_MAX(InputFactory__s_getInstance_0())));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDSceneGlobals__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDSceneGlobals__initFields(this);
}
GDSceneGlobals__new_0 :: proc() -> i64 {
    if GDSceneGlobals__sinit != 1 { GDSceneGlobals__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDSceneGlobals, jsize_GDSceneGlobals);
    GDSceneGlobals__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSceneGlobals__s_hasCurrent_0 :: proc() -> i64 {
    if GDSceneGlobals__sinit != 1 { GDSceneGlobals__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_tv(jb(jm_get_0(GDSceneGlobals__sget_ACTIVE()) != 0), jfm); }
    return 0;
}
GDSceneGlobals__m_deactivate_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_get_0(GDSceneGlobals__sget_ACTIVE())) or_break jbody) == this)), jfm) {
            jm_remove_0(GDSceneGlobals__sget_ACTIVE());
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDSceneGlobals__s_current_0 :: proc() -> i64 {
    if GDSceneGlobals__sinit != 1 { GDSceneGlobals__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        l_globals: i64 = jr_own(jm_get_0(GDSceneGlobals__sget_ACTIVE())); defer jr_ldrop(&l_globals);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_globals == 0)), jfm) {
            jthrow(IllegalStateException__new_1(jr_str("No active GDevelop scene")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(l_globals, jfm); }
    return 0;
}
GDSceneGlobals__m_activate_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_set_1(GDSceneGlobals__sget_ACTIVE(), this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}

// jclass VariablePoint extends Object
// jfield VariablePoint X Y
// jouter VariablePoint GDSceneGlobals
VariablePoint__sinit: i64 = 0;
VariablePoint__clinit :: proc() -> i64 {
    if VariablePoint__sinit != 0 { return jr_classInitAgain(VariablePoint__sinit, "org.allbinary.game.canvas.GDSceneGlobals$VariablePoint"); }
    VariablePoint__sinit = 1;
    Object__clinit();
    if jexc != 0 { VariablePoint__sinit = 2; }
    return 0;
}
VariablePoint__initFields :: proc(this: i64) -> i64 {
    return 0;
}
VariablePoint__init_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    VariablePoint__initFields(this);
    jfm := jr_enter();
            VariablePoint__uset_X(this, l_x);
            jr_tpop(jfm);
            VariablePoint__uset_Y(this, l_y);
            jr_tpop(jfm);
    return 0;
}
VariablePoint__new_2 :: proc(p_x: i64, p_y: i64) -> i64 {
    if VariablePoint__sinit != 1 { VariablePoint__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_VariablePoint, jsize_VariablePoint);
    VariablePoint__init_2(this, p_x, p_y);
    if jexc != 0 { return 0; }
    return this;
}

