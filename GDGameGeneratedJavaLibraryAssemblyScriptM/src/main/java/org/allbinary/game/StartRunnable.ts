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
// import org.allbinary.game.midlet.DemoGameMidlet
// import org.allbinary.game.midlet.DemoGameMidletEvent
// import org.allbinary.game.midlet.DemoGameMidletEventHandler
// import org.allbinary.game.midlet.DemoGameMidletStateFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// import org.allbinary.graphics.displayable.command.MyCommandsFactory
// import org.allbinary.string.CommonLabels

//Similar to DemoRunnable
@global export class StartRunnable extends JObject implements JRunnable {

    jclassName(): string {
        return "org.allbinary.game.StartRunnable";
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    demoGameMidlet: DemoGameMidlet | null = null;
    startDemoGameMidletEvent: DemoGameMidletEvent | null = null;

    jfields_StartRunnable(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    
    
    }
    

    jinit_StartRunnable_1(demoGameMidlet: DemoGameMidlet | null): StartRunnable {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_StartRunnable();
        this.demoGameMidlet = demoGameMidlet;
        { const jt = new DemoGameMidletEvent().jinit_DemoGameMidletEvent_2(this.demoGameMidlet, jnp(DemoGameMidletStateFactory.getInstance()).START_DEMO); if (JThrowable.pending !== null) return this; this.startDemoGameMidletEvent = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
    

    run(): void {
        if (JThrowable.pending !== null) return;
        do {
            { const jarg1 = jstr(jnn(CommonLabels.getInstance()).START_LABEL) + jstr("GameCanvasRunnableInterface"); if (JThrowable.pending !== null) break; jnn(this.logUtil).putF(jarg1, this, jnn(this.commonStrings).RUN); } if (JThrowable.pending !== null) break;
            { const jarg1 = jnn(MyCommandsFactory.getInstance()).SET_DISPLAYABLE; const jarg2 = ProgressCanvasFactory.getInstance(); if (JThrowable.pending !== null) break; jnn(this.demoGameMidlet).commandAction(jarg1, jarg2); } if (JThrowable.pending !== null) break;
            { const jarg1 = jnn(this.demoGameMidlet).createDemoGameCanvasRunnableInterface(); if (JThrowable.pending !== null) break; jnn(this.demoGameMidlet).setGameCanvasRunnableInterface(jarg1); } if (JThrowable.pending !== null) break;
            jnn(this.demoGameMidlet).demoSetup(); if (JThrowable.pending !== null) break;
            jnn(DemoGameMidletEventHandler.getInstance()).fireEvent(this.startDemoGameMidletEvent); if (JThrowable.pending !== null) break;
            jnn(this.demoGameMidlet).startGameCanvasRunnableInterface(); if (JThrowable.pending !== null) break;
            jnn(this.demoGameMidlet).postDemoSetup(); if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF(jnn(this.commonStrings).END_RUNNABLE, this, jnn(this.commonStrings).RUN); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.RUN, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

