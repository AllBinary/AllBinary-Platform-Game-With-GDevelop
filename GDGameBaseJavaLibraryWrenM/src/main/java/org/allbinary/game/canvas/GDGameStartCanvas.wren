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

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/game/displayable/canvas/DemoCanvas" for DemoCanvas

class GDGameStartCanvas is DemoCanvas {
  javaClassName { "org.allbinary.game.canvas.GDGameStartCanvas" }

  WAIT { _WAIT }
  WAIT=(value) { _WAIT = value }

  initZeroes_GDGameStartCanvas() {
    _WAIT = 0
  }
  initFields_GDGameStartCanvas() {
        _WAIT = (JR.shr(((GameSpeed.getInstance().getDelay() * 3)), 1))
  }
    
    construct new(abeClientInformation, commandListener) {
    initZeroes_GDGameStartCanvas()
        super(abeClientInformation, commandListener, BasicHighScoresFactory.new(abeClientInformation, GDGameSoftwareInfo.getInstance()), NullPaintable.getInstance(), NullInitUpdatePaintable.getInstance(), GDGameStaticInitializerFactory.new(), false)
        initFields_GDGameStartCanvas()
        this.setWait(_WAIT)
        GD0SpecialAnimation.getInstance(this, AllBinaryGameLayerManager.getNullInstance())
    }
    

    initPostPaint() {
        this.setBasicGameDemoPaintable(GDGameMenuPaintable.new(FormPaintable.new(this.getMenuForm())))
        this.setSpecialAnimationInterface(GD0SpecialAnimation.getInstance())
        this.setDefaultPaintableInterface(ColorFillPaintableFactory.getInstance().getInstance(BasicColorFactory.getInstance().RED, false))
    }
    

    getNextRandom() {
        PreLogUtil.put("******************Demo Next Random Is Always 1", this, "getNextRandom")
        return 1
    }
    

    createGameLayerManager(randomValue) {
        var gameInfo = GameInfo.new(GameTypeFactory.getInstance().BOT, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, GDGameLayerManager.MAX_LEVEL, randomValue)
        var basicColorFactory = BasicColorFactory.getInstance()
        return GDGameLayerManager.new(basicColorFactory.NULL_COLOR, basicColorFactory.NULL_COLOR, gameInfo)
    }
    

    createRunnable(randomValue) {
        return GDGameGameCanvas.new(this.abeClientInformation, NullCommandListener.NULL_COMMAND_LISTENER, this.createGameLayerManager(this.getNextRandom()))
    }
}

import "../../../../org/allbinary/game/canvas/GDGameSoftwareInfo" for GDGameSoftwareInfo
import "../../../../org/allbinary/game/canvas/GDGameMenuPaintable" for GDGameMenuPaintable
import "../../../../javax/microedition/lcdui/NullCommandListener" for NullCommandListener
import "../../../../org/allbinary/game/init/GDGameStaticInitializerFactory" for GDGameStaticInitializerFactory
import "../../../../org/allbinary/game/layer/GDGameLayerManager" for GDGameLayerManager
import "../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../org/allbinary/game/GameInfo" for GameInfo
import "../../../../org/allbinary/game/GameMode" for GameMode
import "../../../../org/allbinary/game/GameTypeFactory" for GameTypeFactory
import "../../../../org/allbinary/game/PlayerTypesFactory" for PlayerTypesFactory
import "../../../../org/allbinary/game/configuration/GameSpeed" for GameSpeed
import "../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../org/allbinary/game/paint/ColorFillPaintableFactory" for ColorFillPaintableFactory
import "../../../../org/allbinary/game/score/BasicHighScoresFactory" for BasicHighScoresFactory
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/graphics/form/FormPaintable" for FormPaintable
import "../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable" for NullInitUpdatePaintable
import "../../../../org/allbinary/graphics/paint/NullPaintable" for NullPaintable
import "./GD0SpecialAnimation" for GD0SpecialAnimation
import "./GDGameGameCanvas" for GDGameGameCanvas

