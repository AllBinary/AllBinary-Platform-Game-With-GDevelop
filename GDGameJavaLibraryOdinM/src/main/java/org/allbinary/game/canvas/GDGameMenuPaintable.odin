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
// jimport org.allbinary.game.paint.GameScrollMenuPaintable
// jimport org.allbinary.game.paint.MainGameDemoStatePaintable
// jimport org.allbinary.game.paint.OwnershipPaintable
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.graphics.paint.Paintable

// jclass GDGameMenuPaintable extends GameScrollMenuPaintable
GDGameMenuPaintable__sinit: i64 = 0;
GDGameMenuPaintable__clinit :: proc() -> i64 {
    if GDGameMenuPaintable__sinit != 0 { return jr_classInitAgain(GDGameMenuPaintable__sinit, "org.allbinary.game.canvas.GDGameMenuPaintable"); }
    GDGameMenuPaintable__sinit = 1;
    GameScrollMenuPaintable__clinit();
    if jexc != 0 { GDGameMenuPaintable__sinit = 2; }
    return 0;
}
GDGameMenuPaintable__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameMenuPaintable__init_1 :: proc(this: i64, p_paintable: i64) -> i64 {
    l_paintable: i64 = p_paintable;
    jfm := jr_enter();
    jbody: {
        GameScrollMenuPaintable__init_4(this, (jx(MainGameDemoStatePaintable__new_2((jx(OwnershipPaintable__s_getInstance_0()) or_break jbody), l_paintable)) or_break jbody), (jx(OwnershipPaintable__s_getInstance_0()) or_break jbody), (jx(GDGameHelpPaintable__s_getInstance_0()) or_break jbody), (jx(jgetf_YELLOW(BasicColorFactory__s_getInstance_0())) or_break jbody));
        if jexc != 0 { return 0; }
        GDGameMenuPaintable__initFields(this);
        jr_tpop(jfm);
    }
    return 0;
}
GDGameMenuPaintable__new_1 :: proc(p_paintable: i64) -> i64 {
    if GDGameMenuPaintable__sinit != 1 { GDGameMenuPaintable__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameMenuPaintable, jsize_GDGameMenuPaintable);
    GDGameMenuPaintable__init_1(this, p_paintable);
    if jexc != 0 { return 0; }
    return this;
}

