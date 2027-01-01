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
module org_allbinary_game_StartRunnable;

import jall;
static import org_allbinary_game_midlet_DemoGameMidlet;
static import org_allbinary_game_midlet_DemoGameMidletEvent;
static import org_allbinary_game_midlet_DemoGameMidletEventHandler;
static import org_allbinary_game_midlet_DemoGameMidletStateFactory;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_graphics_displayable_command_MyCommandsFactory;
static import org_allbinary_string_CommonLabels;

//Similar to DemoRunnable
class StartRunnable : JObjectBase, Runnable
{
    alias DemoGameMidlet = org_allbinary_game_midlet_DemoGameMidlet.DemoGameMidlet;
    alias DemoGameMidletEvent = org_allbinary_game_midlet_DemoGameMidletEvent.DemoGameMidletEvent;
    alias DemoGameMidletEventHandler = org_allbinary_game_midlet_DemoGameMidletEventHandler.DemoGameMidletEventHandler;
    alias DemoGameMidletStateFactory = org_allbinary_game_midlet_DemoGameMidletStateFactory.DemoGameMidletStateFactory;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias MyCommandsFactory = org_allbinary_graphics_displayable_command_MyCommandsFactory.MyCommandsFactory;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    private CommonStrings commonStrings; alias commonStrings_jfield = commonStrings;
    private DemoGameMidlet demoGameMidlet; alias demoGameMidlet_jfield = demoGameMidlet;
    private DemoGameMidletEvent startDemoGameMidletEvent; alias startDemoGameMidletEvent_jfield = startDemoGameMidletEvent;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_StartRunnable()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}
    

    this(DemoGameMidlet demoGameMidlet)
    {
        this.jfields_StartRunnable();
        this.demoGameMidlet = demoGameMidlet;
        this.startDemoGameMidletEvent = new DemoGameMidletEvent(this.demoGameMidlet, DemoGameMidletStateFactory.getInstance().START_DEMO);
    }
    

    void run()
    {
        try { try {
            this.logUtil.putF(jstr(CommonLabels.getInstance().START_LABEL) ~ "GameCanvasRunnableInterface", this, this.commonStrings.RUN);
            this.demoGameMidlet.commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, ProgressCanvasFactory.getInstance());
            this.demoGameMidlet.setGameCanvasRunnableInterface(this.demoGameMidlet.createDemoGameCanvasRunnableInterface());
            this.demoGameMidlet.demoSetup();
            DemoGameMidletEventHandler.getInstance().fireEvent(this.startDemoGameMidletEvent);
            this.demoGameMidlet.startGameCanvasRunnableInterface();
            this.demoGameMidlet.postDemoSetup();
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
    }
}

