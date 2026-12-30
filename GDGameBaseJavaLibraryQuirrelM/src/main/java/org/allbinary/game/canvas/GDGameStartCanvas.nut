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

::GDGameStartCanvas <- class(::DemoCanvas) {
    static jclassname = "GDGameStartCanvas";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    WAIT = 0;

    function initFields_GDGameStartCanvas() {
        this.WAIT = (((::jint(::GameSpeed.getInstance_0().getDelay_0() * 3)) >> (1 & 31)));
    }
    

    function jinit_GDGameStartCanvas_2(abeClientInformation, commandListener) {
        ::DemoCanvas.jinit_DemoCanvas_7.call(this, abeClientInformation, commandListener, ::BasicHighScoresFactory().jinit_BasicHighScoresFactory_2(abeClientInformation, ::GDGameSoftwareInfo.getInstance_0()), ::NullPaintable.getInstance_0(), ::NullInitUpdatePaintable.getInstance_0(), ::GDGameStaticInitializerFactory().jinit_GDGameStaticInitializerFactory_0(), false);
        this.initFields_GDGameStartCanvas();
        this.setWait_1(this.WAIT);
        ::GD0SpecialAnimation.getInstance_2(this, ::AllBinaryGameLayerManager.getNullInstance_0());
        return this;
    }
    

    function initPostPaint_0() {
        this.setBasicGameDemoPaintable_1(::GDGameMenuPaintable().jinit_GDGameMenuPaintable_1(::FormPaintable().jinit_FormPaintable_1(this.getMenuForm_0())));
        this.setSpecialAnimationInterface_1(::GD0SpecialAnimation.getInstance_0());
        this.setDefaultPaintableInterface_1(::ColorFillPaintableFactory.getInstance_0().getInstance_2(::BasicColorFactory.getInstance_0().RED, false));
    }
    

    function getNextRandom_0() {
        ::PreLogUtil.put_3("******************Demo Next Random Is Always 1", this, "getNextRandom");
        return 1;
    }
    

    function createGameLayerManager_1(randomValue) {
        local gameInfo = ::GameInfo().jinit_GameInfo_5(::GameTypeFactory.getInstance_0().BOT, ::GameMode.staticGet_SERVER(), ::PlayerTypesFactory.getInstance_0().PLAYER_TYPE_ONE, ::GDGameLayerManager.staticGet_MAX_LEVEL(), randomValue);
        local basicColorFactory = ::BasicColorFactory.getInstance_0();
        return ::GDGameLayerManager().jinit_GDGameLayerManager_3(basicColorFactory.NULL_COLOR, basicColorFactory.NULL_COLOR, gameInfo);
    }
    

    function createRunnable_1(randomValue) {
        return ::GDGameGameCanvas().jinit_GDGameGameCanvas_3(this.abeClientInformation, ::NullCommandListener.staticGet_NULL_COMMAND_LISTENER(), this.createGameLayerManager_1(this.getNextRandom_0()));
    }
}


