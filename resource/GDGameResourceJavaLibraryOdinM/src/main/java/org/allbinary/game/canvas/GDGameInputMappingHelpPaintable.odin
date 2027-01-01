/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.gd.input.GDGameGameInputMappingFactory
// jimport org.allbinary.animation.AnimationInterface
// jimport org.allbinary.game.paint.help.HelpPaintable
// jimport org.allbinary.game.paint.help.InputMappingHelpPaintable
// jimport org.allbinary.graphics.color.BasicColorFactory

// jclass GDGameInputMappingHelpPaintable extends InputMappingHelpPaintable implements AnimationInterface
GDGameInputMappingHelpPaintable__sinit: i64 = 0;
GDGameInputMappingHelpPaintable__sv_SINGLETON: i64 = 0;
GDGameInputMappingHelpPaintable__sget_SINGLETON :: proc() -> i64 { if GDGameInputMappingHelpPaintable__sinit != 1 { GDGameInputMappingHelpPaintable__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameInputMappingHelpPaintable__sv_SINGLETON); }
GDGameInputMappingHelpPaintable__sset_SINGLETON :: proc(v: i64) -> i64 { if GDGameInputMappingHelpPaintable__sinit != 1 { GDGameInputMappingHelpPaintable__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameInputMappingHelpPaintable__sv_SINGLETON, v); return v; }
GDGameInputMappingHelpPaintable__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDGameInputMappingHelpPaintable__sv_SINGLETON, GDGameInputMappingHelpPaintable__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDGameInputMappingHelpPaintable__clinit :: proc() -> i64 {
    if GDGameInputMappingHelpPaintable__sinit != 0 { return jr_classInitAgain(GDGameInputMappingHelpPaintable__sinit, "org.allbinary.game.canvas.GDGameInputMappingHelpPaintable"); }
    GDGameInputMappingHelpPaintable__sinit = 1;
    InputMappingHelpPaintable__clinit();
    if jexc != 0 { GDGameInputMappingHelpPaintable__sinit = 2; return 0; }
    GDGameInputMappingHelpPaintable__sbody();
    if jexc != 0 { GDGameInputMappingHelpPaintable__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDGameInputMappingHelpPaintable__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameInputMappingHelpPaintable__s_getInstance_0 :: proc() -> i64 {
    if GDGameInputMappingHelpPaintable__sinit != 1 { GDGameInputMappingHelpPaintable__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDGameInputMappingHelpPaintable__sget_SINGLETON(), jfm); }
    return 0;
}
GDGameInputMappingHelpPaintable__init_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        InputMappingHelpPaintable__init_3(this, (jx(jm_get_0((jx(GDGameGameInputMappingFactory__s_getInstance_0()) or_break jbody))) or_break jbody), (jx(jgetf_BLACK(BasicColorFactory__s_getInstance_0())) or_break jbody), (jx(jgetf_YELLOW(BasicColorFactory__s_getInstance_0())) or_break jbody));
        if jexc != 0 { return 0; }
        GDGameInputMappingHelpPaintable__initFields(this);
        jr_tpop(jfm);
    }
    return 0;
}
GDGameInputMappingHelpPaintable__new_0 :: proc() -> i64 {
    if GDGameInputMappingHelpPaintable__sinit != 1 { GDGameInputMappingHelpPaintable__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameInputMappingHelpPaintable, jsize_GDGameInputMappingHelpPaintable);
    GDGameInputMappingHelpPaintable__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameInputMappingHelpPaintable__m_paintXY_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    return 0;
}
GDGameInputMappingHelpPaintable__m_paintThreedXYZ_4 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_z: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_z: i64 = p_z;
    return 0;
}
GDGameInputMappingHelpPaintable__m_nextFrame_0 :: proc(this: i64) -> i64 {
    return 0;
}

