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
// jimport org.allbinary.game.canvas.GDGameSoftwareInfo
// jimport org.allbinary.game.canvas.GDGameMenuPaintable
// jimport javax.microedition.lcdui.CommandListener
// jimport javax.microedition.lcdui.NullCommandListener
// jimport org.allbinary.game.init.GDGameStaticInitializerFactory
// jimport org.allbinary.game.layer.GDGameLayerManager
// jimport org.allbinary.logic.communication.log.PreLogUtil
// jimport org.allbinary.game.GameInfo
// jimport org.allbinary.game.GameMode
// jimport org.allbinary.game.GameTypeFactory
// jimport org.allbinary.game.PlayerTypesFactory
// jimport org.allbinary.game.configuration.GameSpeed
// jimport org.allbinary.game.displayable.canvas.DemoCanvas
// jimport org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.paint.ColorFillPaintableFactory
// jimport org.allbinary.game.score.BasicHighScoresFactory
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.graphics.form.FormPaintable
// jimport org.allbinary.graphics.paint.NullInitUpdatePaintable
// jimport org.allbinary.graphics.paint.NullPaintable
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

// jclass GDGameStartCanvas extends DemoCanvas
// jfield GDGameStartCanvas WAIT
GDGameStartCanvas__sinit: i64 = 0;
GDGameStartCanvas__clinit :: proc() -> i64 {
    if GDGameStartCanvas__sinit != 0 { return jr_classInitAgain(GDGameStartCanvas__sinit, "org.allbinary.game.canvas.GDGameStartCanvas"); }
    GDGameStartCanvas__sinit = 1;
    DemoCanvas__clinit();
    if jexc != 0 { GDGameStartCanvas__sinit = 2; }
    return 0;
}
GDGameStartCanvas__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
    GDGameStartCanvas__uset_WAIT(this, (jishr((ji(jm_getDelay_0((jx(GameSpeed__s_getInstance_0()) or_break jbody)) * 3)), 1)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameStartCanvas__init_2 :: proc(this: i64, p_abeClientInformation: i64, p_commandListener: i64) -> i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
    l_commandListener: i64 = p_commandListener;
    jfm := jr_enter();
    jbody: {
        DemoCanvas__init_7(this, l_abeClientInformation, l_commandListener, (jx(BasicHighScoresFactory__new_2(l_abeClientInformation, (jx(GDGameSoftwareInfo__s_getInstance_0()) or_break jbody))) or_break jbody), (jx(NullPaintable__s_getInstance_0()) or_break jbody), (jx(NullInitUpdatePaintable__s_getInstance_0()) or_break jbody), (jx(GDGameStaticInitializerFactory__new_0()) or_break jbody), 0);
        if jexc != 0 { return 0; }
        GDGameStartCanvas__initFields(this);
        if jexc != 0 { return 0; }
        jr_tpop(jfm);
        jm_setWait_1(this, GDGameStartCanvas__uget_WAIT(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GD0SpecialAnimation__s_getInstance_2(this, (jx(AllBinaryGameLayerManager__s_getNullInstance_0()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameStartCanvas__new_2 :: proc(p_abeClientInformation: i64, p_commandListener: i64) -> i64 {
    if GDGameStartCanvas__sinit != 1 { GDGameStartCanvas__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameStartCanvas, jsize_GDGameStartCanvas);
    GDGameStartCanvas__init_2(this, p_abeClientInformation, p_commandListener);
    if jexc != 0 { return 0; }
    return this;
}
GDGameStartCanvas__m_initPostPaint_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_setBasicGameDemoPaintable_1(this, (jx(GDGameMenuPaintable__new_1((jx(FormPaintable__new_1((jx(jm_getMenuForm_0(this)) or_break jbody))) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setSpecialAnimationInterface_1(this, (jx(GD0SpecialAnimation__s_getInstance_0()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setDefaultPaintableInterface_1(this, (jx(jm_getInstance_2((jx(ColorFillPaintableFactory__s_getInstance_0()) or_break jbody), (jx(jgetf_RED(BasicColorFactory__s_getInstance_0())) or_break jbody), 0)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameStartCanvas__m_getNextRandom_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        PreLogUtil__s_put_3(jr_str("******************Demo Next Random Is Always 1"), this, jr_str("getNextRandom"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 1; }
    return 0;
}
GDGameStartCanvas__m_createGameLayerManager_1 :: proc(this: i64, p_randomValue: i64) -> i64 {
    l_randomValue: i64 = p_randomValue;
    jfm := jr_enter();
    jbody: {
        l_gameInfo: i64 = jr_own(GameInfo__new_5((jx(jgetf_BOT(GameTypeFactory__s_getInstance_0())) or_break jbody), (jx(GameMode__sget_SERVER()) or_break jbody), (jx(jgetf_PLAYER_TYPE_ONE(PlayerTypesFactory__s_getInstance_0())) or_break jbody), (jx(GDGameLayerManager__sget_MAX_LEVEL()) or_break jbody), l_randomValue)); defer jr_ldrop(&l_gameInfo);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_basicColorFactory: i64 = jr_own(BasicColorFactory__s_getInstance_0()); defer jr_ldrop(&l_basicColorFactory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(GDGameLayerManager__new_3(jgetf_NULL_COLOR(l_basicColorFactory), (jx(jgetf_NULL_COLOR(l_basicColorFactory)) or_break jbody), l_gameInfo), jfm); }
    }
    return 0;
}
GDGameStartCanvas__m_createRunnable_1 :: proc(this: i64, p_randomValue: i64) -> i64 {
    l_randomValue: i64 = p_randomValue;
    jfm := jr_enter();
    jbody: {
        { return jr_ret(GDGameGameCanvas__new_3(GDGameStartCanvas__uget_abeClientInformation(this), (jx(NullCommandListener__sget_NULL_COMMAND_LISTENER()) or_break jbody), (jx(jm_createGameLayerManager_1(this, (jx(jm_getNextRandom_0(this)) or_break jbody))) or_break jbody)), jfm); }
    }
    return 0;
}

