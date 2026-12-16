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
class StartRunnable : JObjectBase, Runnable
{
    LogUtil@ logUtil;
    CommonStrings@ commonStrings_StartRunnable;
    DemoGameMidlet@ demoGameMidlet_StartRunnable;
    DemoGameMidletEvent@ startDemoGameMidletEvent_StartRunnable;

    // Java field initializers run after the super constructor
    void jfields_StartRunnable()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonStrings_StartRunnable = CommonStrings::getInstance();
    
    
    }
    

    StartRunnable@ jinit_StartRunnable(DemoGameMidlet@ demoGameMidlet)
    {
        this.jfields_StartRunnable();
        @this.demoGameMidlet_StartRunnable = demoGameMidlet;
        @this.startDemoGameMidletEvent_StartRunnable = DemoGameMidletEvent().jinit_DemoGameMidletEvent(this.demoGameMidlet_StartRunnable, DemoGameMidletStateFactory::getInstance().START_DEMO);
        return this;
    }
    

    void run()
    {
        try {
            this.logUtil.putF(jstr(CommonLabels::getInstance().START_LABEL) + "GameCanvasRunnableInterface", this, this.commonStrings_StartRunnable.RUN);
            this.demoGameMidlet_StartRunnable.commandAction(MyCommandsFactory::getInstance().SET_DISPLAYABLE, ProgressCanvasFactory::getInstance());
            this.demoGameMidlet_StartRunnable.setGameCanvasRunnableInterface(this.demoGameMidlet_StartRunnable.createDemoGameCanvasRunnableInterface());
            this.demoGameMidlet_StartRunnable.demoSetup();
            DemoGameMidletEventHandler::getInstance().fireEvent(this.startDemoGameMidletEvent_StartRunnable);
            this.demoGameMidlet_StartRunnable.startGameCanvasRunnableInterface();
            this.demoGameMidlet_StartRunnable.postDemoSetup();
            this.logUtil.putF(this.commonStrings_StartRunnable.END_RUNNABLE, this, this.commonStrings_StartRunnable.RUN);
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings_StartRunnable.EXCEPTION, this, this.commonStrings_StartRunnable.RUN, e);
            }
            else { jthrow(jex0); }
        }
    }
}

