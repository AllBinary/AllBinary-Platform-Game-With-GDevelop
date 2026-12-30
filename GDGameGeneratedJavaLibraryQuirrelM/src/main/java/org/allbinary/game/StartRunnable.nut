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
// package org.allbinary.game

//Similar to DemoRunnable
::StartRunnable <- class(::JObject) {
    static jclassname = "StartRunnable";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " Runnable ";
    logUtil = null;
    commonStrings = null;
    demoGameMidlet = null;
    startDemoGameMidletEvent = null;

    function initFields_StartRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
    }
    

    function jinit_StartRunnable_1(demoGameMidlet) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StartRunnable();
        this.demoGameMidlet = demoGameMidlet;
        this.startDemoGameMidletEvent = ::DemoGameMidletEvent().jinit_DemoGameMidletEvent_2(this.demoGameMidlet, ::DemoGameMidletStateFactory.getInstance_0().START_DEMO);
        return this;
    }
    

    function run_0() {
        try {
            this.logUtil.putF_3((::CommonLabels.getInstance_0().START_LABEL + "GameCanvasRunnableInterface"), this, this.commonStrings.RUN);
            this.demoGameMidlet.commandAction_2(::MyCommandsFactory.getInstance_0().SET_DISPLAYABLE, ::ProgressCanvasFactory.getInstance_0());
            this.demoGameMidlet.setGameCanvasRunnableInterface_1(this.demoGameMidlet.createDemoGameCanvasRunnableInterface_0());
            this.demoGameMidlet.demoSetup_0();
            ::DemoGameMidletEventHandler.getInstance_0().fireEvent_1(this.startDemoGameMidletEvent);
            this.demoGameMidlet.startGameCanvasRunnableInterface_0();
            this.demoGameMidlet.postDemoSetup_0();
            this.logUtil.putF_3(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


