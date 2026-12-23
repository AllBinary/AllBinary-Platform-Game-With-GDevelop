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

using System;
using System.Linq;
using DemoGameMidlet = org.allbinary.game.midlet.DemoGameMidlet;
using DemoGameMidletEvent = org.allbinary.game.midlet.DemoGameMidletEvent;
using DemoGameMidletEventHandler = org.allbinary.game.midlet.DemoGameMidletEventHandler;
using DemoGameMidletStateFactory = org.allbinary.game.midlet.DemoGameMidletStateFactory;
using CommonStrings = org.allbinary.@string.CommonStrings;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using ProgressCanvasFactory = org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
using MyCommandsFactory = org.allbinary.graphics.displayable.command.MyCommandsFactory;
using CommonLabels = org.allbinary.@string.CommonLabels;

namespace org.allbinary.game;

//Similar to DemoRunnable
public class StartRunnable : global::java.lang.Runnable
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly CommonStrings commonStrings = CommonStrings.getInstance();
    private readonly DemoGameMidlet demoGameMidlet;
    private readonly DemoGameMidletEvent startDemoGameMidletEvent;
    public StartRunnable(DemoGameMidlet demoGameMidlet)
    {
        this.demoGameMidlet = demoGameMidlet;
        this.startDemoGameMidletEvent = new DemoGameMidletEvent(this.demoGameMidlet, DemoGameMidletStateFactory.getInstance().START_DEMO);
    }

    public virtual void run()
    {
        try {
            this.logUtil.putF(JavaText.of(CommonLabels.getInstance().START_LABEL) + "GameCanvasRunnableInterface", this, this.commonStrings.RUN);
            this.demoGameMidlet.commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, ProgressCanvasFactory.getInstance());
            this.demoGameMidlet.setGameCanvasRunnableInterface(this.demoGameMidlet.createDemoGameCanvasRunnableInterface());
            this.demoGameMidlet.demoSetup();
            DemoGameMidletEventHandler.getInstance().fireEvent(this.startDemoGameMidletEvent);
            this.demoGameMidlet.startGameCanvasRunnableInterface();
            this.demoGameMidlet.postDemoSetup();
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        } catch (Exception e) when (e.isException()) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
    }

}

