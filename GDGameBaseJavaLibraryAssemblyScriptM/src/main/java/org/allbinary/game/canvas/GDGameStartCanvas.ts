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
// package org.allbinary.game.canvas
// import org.allbinary.game.canvas.GDGameSoftwareInfo
// import org.allbinary.game.canvas.GDGameMenuPaintable
// import javax.microedition.lcdui.CommandListener
// import javax.microedition.lcdui.NullCommandListener
// import org.allbinary.game.init.GDGameStaticInitializerFactory
// import org.allbinary.game.layer.GDGameLayerManager
// import org.allbinary.logic.communication.log.PreLogUtil
// import org.allbinary.game.GameInfo
// import org.allbinary.game.GameMode
// import org.allbinary.game.GameTypeFactory
// import org.allbinary.game.PlayerTypesFactory
// import org.allbinary.game.configuration.GameSpeed
// import org.allbinary.game.displayable.canvas.DemoCanvas
// import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.paint.ColorFillPaintableFactory
// import org.allbinary.game.score.BasicHighScoresFactory
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.graphics.form.FormPaintable
// import org.allbinary.graphics.paint.NullInitUpdatePaintable
// import org.allbinary.graphics.paint.NullPaintable
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

@global export class GDGameStartCanvas extends DemoCanvas {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGameStartCanvas";
    }
    WAIT: i32 = 0;

    jfields_GDGameStartCanvas(): void {
    this.WAIT = ((jnp(GameSpeed.getInstance()).getDelay() * 3) >> 1);
    }
    

    jinit_GDGameStartCanvas_2(abeClientInformation: AbeClientInformationInterface | null, commandListener: CommandListener | null): GDGameStartCanvas {
        if (JThrowable.pending !== null) return this;
        super.jinit_DemoCanvas_7(abeClientInformation, commandListener, new BasicHighScoresFactory().jinit_BasicHighScoresFactory_2(abeClientInformation, GDGameSoftwareInfo.getInstance()), NullPaintable.getInstance(), NullInitUpdatePaintable.getInstance(), new GDGameStaticInitializerFactory().jinit_GDGameStaticInitializerFactory_0(), false);
        this.jfields_GDGameStartCanvas(); if (JThrowable.pending !== null) return this;
        this.setWait(this.WAIT); if (JThrowable.pending !== null) return this;
        GD0SpecialAnimation.getInstance2(this, AllBinaryGameLayerManager.getNullInstance()); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    initPostPaint(): void {
        if (JThrowable.pending !== null) return;
        this.setBasicGameDemoPaintable(new GDGameMenuPaintable().jinit_GDGameMenuPaintable_1(new FormPaintable().jinit_FormPaintable_1(this.getMenuForm()))); if (JThrowable.pending !== null) return;
        this.setSpecialAnimationInterface(GD0SpecialAnimation.getInstance()); if (JThrowable.pending !== null) return;
        this.setDefaultPaintableInterface(jnp(ColorFillPaintableFactory.getInstance()).getInstance2(jnp(BasicColorFactory.getInstance()).RED, false)); if (JThrowable.pending !== null) return;
    }
    

    getNextRandom(): i32 {
        if (JThrowable.pending !== null) return 0;
        PreLogUtil.put("******************Demo Next Random Is Always 1", this, "getNextRandom"); if (JThrowable.pending !== null) return 0;
        return 1;
    }
    

    createGameLayerManager(randomValue: i32): AllBinaryGameLayerManager | null {
        if (JThrowable.pending !== null) return null;
        let gameInfo: GameInfo | null = new GameInfo().jinit_GameInfo_5(jnp(GameTypeFactory.getInstance()).BOT, GameMode.SERVER, jnp(PlayerTypesFactory.getInstance()).PLAYER_TYPE_ONE, GDGameLayerManager.MAX_LEVEL, randomValue); if (JThrowable.pending !== null) return null;
        let basicColorFactory: BasicColorFactory | null = BasicColorFactory.getInstance(); if (JThrowable.pending !== null) return null;
        return new GDGameLayerManager().jinit_GDGameLayerManager_3(basicColorFactory!.NULL_COLOR, basicColorFactory!.NULL_COLOR, gameInfo);
    }
    

    createRunnable(randomValue: i32): GameCanvasRunnableInterface | null {
        if (JThrowable.pending !== null) return null;
        return new GDGameGameCanvas().jinit_GDGameGameCanvas_3(this.abeClientInformation, NullCommandListener.NULL_COMMAND_LISTENER, this.createGameLayerManager(this.getNextRandom()));
    }
}

