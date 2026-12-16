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

class GDGameStartCanvas : DemoCanvas
{
    int WAIT_GDGameStartCanvas;

    // Java field initializers run after the super constructor
    void jfields_GDGameStartCanvas()
    {
    this.WAIT_GDGameStartCanvas = ((GameSpeed::getInstance().getDelay() * 3) >>> 1);
    }
    

    GDGameStartCanvas@ jinit_GDGameStartCanvas(AbeClientInformationInterface@ abeClientInformation, CommandListener@ commandListener)
    {
        this.jinit_DemoCanvas(abeClientInformation, commandListener, BasicHighScoresFactory().jinit_BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo::getInstance()), NullPaintable::getInstance(), NullInitUpdatePaintable::getInstance(), GDGameStaticInitializerFactory().jinit_GDGameStaticInitializerFactory(), false);
        this.jfields_GDGameStartCanvas();
        this.setWait(this.WAIT_GDGameStartCanvas);
        GD0SpecialAnimation::getInstance(this, AllBinaryGameLayerManager::getNullInstance());
        return this;
    }
    

    void initPostPaint()
    {
        this.setBasicGameDemoPaintable(GDGameMenuPaintable().jinit_GDGameMenuPaintable(FormPaintable().jinit_FormPaintable(this.getMenuForm())));
        this.setSpecialAnimationInterface(GD0SpecialAnimation::getInstance());
        this.setDefaultPaintableInterface(ColorFillPaintableFactory::getInstance_jstatic().getInstance(BasicColorFactory::getInstance().RED, false));
    }
    

    int getNextRandom()
    {
        PreLogUtil::put("******************Demo Next Random Is Always 1", this, "getNextRandom");
        return 1;
    }
    

    AllBinaryGameLayerManager@ createGameLayerManager(int randomValue)
    {
        GameInfo@ gameInfo = GameInfo().jinit_GameInfo(GameTypeFactory::getInstance().BOT, GameMode::SERVER, PlayerTypesFactory::getInstance().PLAYER_TYPE_ONE, GDGameLayerManager::MAX_LEVEL, randomValue);
        BasicColorFactory@ basicColorFactory = BasicColorFactory::getInstance();
        return GDGameLayerManager().jinit_GDGameLayerManager(basicColorFactory.NULL_COLOR, basicColorFactory.NULL_COLOR, gameInfo);
    }
    

    GameCanvasRunnableInterface@ createRunnable(int randomValue)
    {
        return GDGameGameCanvas().jinit_GDGameGameCanvas(this.abeClientInformation, NullCommandListener::NULL_COMMAND_LISTENER, this.createGameLayerManager(this.getNextRandom()));
    }
}

