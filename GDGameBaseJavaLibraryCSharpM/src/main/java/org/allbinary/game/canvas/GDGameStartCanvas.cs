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
using GDGameSoftwareInfo = org.allbinary.game.canvas.GDGameSoftwareInfo;
using GDGameMenuPaintable = org.allbinary.game.canvas.GDGameMenuPaintable;
using CommandListener = javax.microedition.lcdui.CommandListener;
using NullCommandListener = javax.microedition.lcdui.NullCommandListener;
using GDGameStaticInitializerFactory = org.allbinary.game.init.GDGameStaticInitializerFactory;
using GDGameLayerManager = org.allbinary.game.layer.GDGameLayerManager;
using PreLogUtil = org.allbinary.logic.communication.log.PreLogUtil;
using GameInfo = org.allbinary.game.GameInfo;
using GameMode = org.allbinary.game.GameMode;
using GameTypeFactory = org.allbinary.game.GameTypeFactory;
using PlayerTypesFactory = org.allbinary.game.PlayerTypesFactory;
using GameSpeed = org.allbinary.game.configuration.GameSpeed;
using DemoCanvas = org.allbinary.game.displayable.canvas.DemoCanvas;
using GameCanvasRunnableInterface = org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface;
using AllBinaryGameLayerManager = org.allbinary.game.layer.AllBinaryGameLayerManager;
using ColorFillPaintableFactory = org.allbinary.game.paint.ColorFillPaintableFactory;
using BasicHighScoresFactory = org.allbinary.game.score.BasicHighScoresFactory;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;
using FormPaintable = org.allbinary.graphics.form.FormPaintable;
using NullInitUpdatePaintable = org.allbinary.graphics.paint.NullInitUpdatePaintable;
using NullPaintable = org.allbinary.graphics.paint.NullPaintable;
using AbeClientInformationInterface = org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;

namespace org.allbinary.game.canvas;

public class GDGameStartCanvas : DemoCanvas
{
    private readonly int WAIT;
    public GDGameStartCanvas(AbeClientInformationInterface abeClientInformation, CommandListener commandListener) : base(abeClientInformation, commandListener, new BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo.getInstance()), NullPaintable.getInstance(), NullInitUpdatePaintable.getInstance(), new GDGameStaticInitializerFactory(), false)
    {
        this.WAIT = ((GameSpeed.getInstance().getDelay() * 3) >> 1);
        // Constructor invocation emitted in the initializer.
        this.setWait(this.WAIT);
        GD0SpecialAnimation.getInstance(this, AllBinaryGameLayerManager.getNullInstance());
    }

    // throws Exception
    public override void initPostPaint()
    {
        this.setBasicGameDemoPaintable(new GDGameMenuPaintable(new FormPaintable(this.getMenuForm())));
        this.setSpecialAnimationInterface(GD0SpecialAnimation.getInstance());
        this.setDefaultPaintableInterface(ColorFillPaintableFactory.getInstance().getInstance(BasicColorFactory.getInstance().RED, false));
    }

    public override int getNextRandom()
    {
        PreLogUtil.put("******************Demo Next Random Is Always 1", this, "getNextRandom");
        return 1;
    }

    // throws Exception
    public override AllBinaryGameLayerManager createGameLayerManager(int randomValue)
    {
        GameInfo gameInfo = new GameInfo(GameTypeFactory.getInstance().BOT, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, GDGameLayerManager.MAX_LEVEL, randomValue);
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        return new GDGameLayerManager(basicColorFactory.NULL_COLOR, basicColorFactory.NULL_COLOR, gameInfo);
    }

    // throws Exception
    public override GameCanvasRunnableInterface createRunnable(int randomValue)
    {
        return new GDGameGameCanvas(this.abeClientInformation, NullCommandListener.NULL_COMMAND_LISTENER, this.createGameLayerManager(this.getNextRandom()));
    }

}

