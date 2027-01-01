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
// jimport org.allbinary.game.paint.help.HelpPaintable
// jimport org.allbinary.graphics.color.BasicColorFactory

// jclass GDGameHelpPaintable extends HelpPaintable
GDGameHelpPaintable__sinit: i64 = 0;
GDGameHelpPaintable__sv_SINGLETON: i64 = 0;
GDGameHelpPaintable__sget_SINGLETON :: proc() -> i64 { if GDGameHelpPaintable__sinit != 1 { GDGameHelpPaintable__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameHelpPaintable__sv_SINGLETON); }
GDGameHelpPaintable__sset_SINGLETON :: proc(v: i64) -> i64 { if GDGameHelpPaintable__sinit != 1 { GDGameHelpPaintable__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameHelpPaintable__sv_SINGLETON, v); return v; }
GDGameHelpPaintable__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDGameHelpPaintable__sv_SINGLETON, GDGameHelpPaintable__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDGameHelpPaintable__clinit :: proc() -> i64 {
    if GDGameHelpPaintable__sinit != 0 { return jr_classInitAgain(GDGameHelpPaintable__sinit, "org.allbinary.game.canvas.GDGameHelpPaintable"); }
    GDGameHelpPaintable__sinit = 1;
    HelpPaintable__clinit();
    if jexc != 0 { GDGameHelpPaintable__sinit = 2; return 0; }
    GDGameHelpPaintable__sbody();
    if jexc != 0 { GDGameHelpPaintable__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDGameHelpPaintable__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameHelpPaintable__s_getInstance_0 :: proc() -> i64 {
    if GDGameHelpPaintable__sinit != 1 { GDGameHelpPaintable__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDGameHelpPaintable__sget_SINGLETON(), jfm); }
    return 0;
}
GDGameHelpPaintable__init_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        HelpPaintable__init_3(this, jr_str("Help Screen"), (jx(jgetf_BLACK(BasicColorFactory__s_getInstance_0())) or_break jbody), (jx(jgetf_RED(BasicColorFactory__s_getInstance_0())) or_break jbody));
        if jexc != 0 { return 0; }
        GDGameHelpPaintable__initFields(this);
        jr_tpop(jfm);
        jm_setInputInfoP_1(this, jr_arrayOfR([]i64{jr_str("Line 1"), jr_str("Line 2")}));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameHelpPaintable__new_0 :: proc() -> i64 {
    if GDGameHelpPaintable__sinit != 1 { GDGameHelpPaintable__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameHelpPaintable, jsize_GDGameHelpPaintable);
    GDGameHelpPaintable__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

