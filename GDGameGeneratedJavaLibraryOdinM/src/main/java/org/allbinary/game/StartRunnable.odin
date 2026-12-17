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
// jpackage org.allbinary.game
// jimport org.allbinary.game.midlet.DemoGameMidlet
// jimport org.allbinary.game.midlet.DemoGameMidletEvent
// jimport org.allbinary.game.midlet.DemoGameMidletEventHandler
// jimport org.allbinary.game.midlet.DemoGameMidletStateFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// jimport org.allbinary.graphics.displayable.command.MyCommandsFactory
// jimport org.allbinary.string.CommonLabels

// jclass StartRunnable extends Object implements Runnable
// jfield StartRunnable logUtil commonStrings demoGameMidlet startDemoGameMidletEvent
StartRunnable__sinit: i64 = 0;
StartRunnable__clinit :: proc() -> i64 {
    if StartRunnable__sinit != 0 { return 0; }
    StartRunnable__sinit = 1;
    Object__clinit();
    return 0;
}
StartRunnable__initFields :: proc(this: i64) -> i64 {
    StartRunnable__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    StartRunnable__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
StartRunnable__init_1 :: proc(this: i64, p_demoGameMidlet: i64) -> i64 {
    l_demoGameMidlet: i64 = p_demoGameMidlet;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    StartRunnable__initFields(this);
        StartRunnable__uset_demoGameMidlet(this, l_demoGameMidlet);
        StartRunnable__uset_startDemoGameMidletEvent(this, DemoGameMidletEvent__new_2(StartRunnable__uget_demoGameMidlet(this), jgetf_START_DEMO(DemoGameMidletStateFactory__s_getInstance_0())));
        if jexc != 0 { return 0; }
    return 0;
}
StartRunnable__new_1 :: proc(p_demoGameMidlet: i64) -> i64 {
    StartRunnable__clinit();
    this := jnew(jcid_StartRunnable, jsize_StartRunnable);
    StartRunnable__init_1(this, p_demoGameMidlet);
    if jexc != 0 { return 0; }
    return this;
}
StartRunnable__m_run_0 :: proc(this: i64) -> i64 {
        for {
            jm_putF_3(StartRunnable__uget_logUtil(this), jr_concat(jr_strOf(jgetf_START_LABEL(CommonLabels__s_getInstance_0())), jr_str("GameCanvasRunnableInterface")), this, jgetf_RUN(StartRunnable__uget_commonStrings(this)));
            if jexc != 0 { break; }
            jm_commandAction_2(StartRunnable__uget_demoGameMidlet(this), jgetf_SET_DISPLAYABLE(MyCommandsFactory__s_getInstance_0()), ProgressCanvasFactory__s_getInstance_0());
            if jexc != 0 { break; }
            jm_setGameCanvasRunnableInterface_1(StartRunnable__uget_demoGameMidlet(this), jm_createDemoGameCanvasRunnableInterface_0(StartRunnable__uget_demoGameMidlet(this)));
            if jexc != 0 { break; }
            jm_demoSetup_0(StartRunnable__uget_demoGameMidlet(this));
            if jexc != 0 { break; }
            jm_fireEvent_1(DemoGameMidletEventHandler__s_getInstance_0(), StartRunnable__uget_startDemoGameMidletEvent(this));
            if jexc != 0 { break; }
            jm_startGameCanvasRunnableInterface_0(StartRunnable__uget_demoGameMidlet(this));
            if jexc != 0 { break; }
            jm_postDemoSetup_0(StartRunnable__uget_demoGameMidlet(this));
            if jexc != 0 { break; }
            jm_putF_3(StartRunnable__uget_logUtil(this), jgetf_END_RUNNABLE(StartRunnable__uget_commonStrings(this)), this, jgetf_RUN(StartRunnable__uget_commonStrings(this)));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(StartRunnable__uget_logUtil(this), jgetf_EXCEPTION(StartRunnable__uget_commonStrings(this)), this, jgetf_RUN(StartRunnable__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}

