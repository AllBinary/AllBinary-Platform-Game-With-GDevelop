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
GDGameHelpPaintable__sget_SINGLETON :: proc() -> i64 { GDGameHelpPaintable__clinit(); return GDGameHelpPaintable__sv_SINGLETON; }
GDGameHelpPaintable__sset_SINGLETON :: proc(v: i64) -> i64 { GDGameHelpPaintable__clinit(); GDGameHelpPaintable__sv_SINGLETON = v; return v; }
GDGameHelpPaintable__clinit :: proc() -> i64 {
    if GDGameHelpPaintable__sinit != 0 { return 0; }
    GDGameHelpPaintable__sinit = 1;
    HelpPaintable__clinit();
    GDGameHelpPaintable__sv_SINGLETON = GDGameHelpPaintable__new_0();
    return 0;
}
GDGameHelpPaintable__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameHelpPaintable__s_getInstance_0 :: proc() -> i64 {
    GDGameHelpPaintable__clinit();
        { return GDGameHelpPaintable__sget_SINGLETON(); }
    return 0;
}
GDGameHelpPaintable__init_0 :: proc(this: i64) -> i64 {
        HelpPaintable__init_3(this, jr_str("Help Screen"), jgetf_BLACK(BasicColorFactory__s_getInstance_0()), jgetf_RED(BasicColorFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        GDGameHelpPaintable__initFields(this);
        jm_setInputInfoP_1(this, jr_arrayOf([]i64{jr_str("Line 1"), jr_str("Line 2")}));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameHelpPaintable__new_0 :: proc() -> i64 {
    GDGameHelpPaintable__clinit();
    this := jnew(jcid_GDGameHelpPaintable, jsize_GDGameHelpPaintable);
    GDGameHelpPaintable__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

