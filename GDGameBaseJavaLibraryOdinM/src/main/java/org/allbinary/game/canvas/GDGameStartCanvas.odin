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
    if GDGameStartCanvas__sinit != 0 { return 0; }
    GDGameStartCanvas__sinit = 1;
    DemoCanvas__clinit();
    return 0;
}
GDGameStartCanvas__initFields :: proc(this: i64) -> i64 {
    GDGameStartCanvas__uset_WAIT(this, (jishr((ji(jm_getDelay_0(GameSpeed__s_getInstance_0()) * 3)), 1)));
    if jexc != 0 { return 0; }
    return 0;
}
GDGameStartCanvas__init_2 :: proc(this: i64, p_abeClientInformation: i64, p_commandListener: i64) -> i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
    l_commandListener: i64 = p_commandListener;
        DemoCanvas__init_7(this, l_abeClientInformation, l_commandListener, BasicHighScoresFactory__new_2(l_abeClientInformation, GDGameSoftwareInfo__s_getInstance_0()), NullPaintable__s_getInstance_0(), NullInitUpdatePaintable__s_getInstance_0(), GDGameStaticInitializerFactory__new_0(), 0);
        if jexc != 0 { return 0; }
        GDGameStartCanvas__initFields(this);
        jm_setWait_1(this, GDGameStartCanvas__uget_WAIT(this));
        if jexc != 0 { return 0; }
        GD0SpecialAnimation__s_getInstance_2(this, AllBinaryGameLayerManager__s_getNullInstance_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDGameStartCanvas__new_2 :: proc(p_abeClientInformation: i64, p_commandListener: i64) -> i64 {
    GDGameStartCanvas__clinit();
    this := jnew(jcid_GDGameStartCanvas, jsize_GDGameStartCanvas);
    GDGameStartCanvas__init_2(this, p_abeClientInformation, p_commandListener);
    if jexc != 0 { return 0; }
    return this;
}
GDGameStartCanvas__m_initPostPaint_0 :: proc(this: i64) -> i64 {
        jm_setBasicGameDemoPaintable_1(this, GDGameMenuPaintable__new_1(FormPaintable__new_1(jm_getMenuForm_0(this))));
        if jexc != 0 { return 0; }
        jm_setSpecialAnimationInterface_1(this, GD0SpecialAnimation__s_getInstance_0());
        if jexc != 0 { return 0; }
        jm_setDefaultPaintableInterface_1(this, jm_getInstance_2(ColorFillPaintableFactory__s_getInstance_0(), jgetf_RED(BasicColorFactory__s_getInstance_0()), 0));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameStartCanvas__m_getNextRandom_0 :: proc(this: i64) -> i64 {
        PreLogUtil__s_put_3(jr_str("******************Demo Next Random Is Always 1"), this, jr_str("getNextRandom"));
        if jexc != 0 { return 0; }
        { return 1; }
    return 0;
}
GDGameStartCanvas__m_createGameLayerManager_1 :: proc(this: i64, p_randomValue: i64) -> i64 {
    l_randomValue: i64 = p_randomValue;
        l_gameInfo: i64 = GameInfo__new_5(jgetf_BOT(GameTypeFactory__s_getInstance_0()), GameMode__sget_SERVER(), jgetf_PLAYER_TYPE_ONE(PlayerTypesFactory__s_getInstance_0()), GDGameLayerManager__sget_MAX_LEVEL(), l_randomValue);
        if jexc != 0 { return 0; }
        l_basicColorFactory: i64 = BasicColorFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        { return GDGameLayerManager__new_3(jgetf_NULL_COLOR(l_basicColorFactory), jgetf_NULL_COLOR(l_basicColorFactory), l_gameInfo); }
    return 0;
}
GDGameStartCanvas__m_createRunnable_1 :: proc(this: i64, p_randomValue: i64) -> i64 {
    l_randomValue: i64 = p_randomValue;
        { return GDGameGameCanvas__new_3(GDGameStartCanvas__uget_abeClientInformation(this), NullCommandListener__sget_NULL_COMMAND_LISTENER(), jm_createGameLayerManager_1(this, jm_getNextRandom_0(this))); }
    return 0;
}

