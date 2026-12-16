#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.game.canvas.GDGameSoftwareInfo
# java-import org.allbinary.game.canvas.GDGameMenuPaintable
# java-import javax.microedition.lcdui.CommandListener
# java-import javax.microedition.lcdui.NullCommandListener
# java-import org.allbinary.game.init.GDGameStaticInitializerFactory
# java-import org.allbinary.game.layer.GDGameLayerManager
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.game.GameInfo
# java-import org.allbinary.game.GameMode
# java-import org.allbinary.game.GameTypeFactory
# java-import org.allbinary.game.PlayerTypesFactory
# java-import org.allbinary.game.configuration.GameSpeed
# java-import org.allbinary.game.displayable.canvas.DemoCanvas
# java-import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.paint.ColorFillPaintableFactory
# java-import org.allbinary.game.score.BasicHighScoresFactory
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.form.FormPaintable
# java-import org.allbinary.graphics.paint.NullInitUpdatePaintable
# java-import org.allbinary.graphics.paint.NullPaintable
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

# extends DemoCanvas: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameStartCanvas <: JObject
    WAIT_pGDGameStartCanvas::Int32
    GDGameStartCanvas() = new(Int32(0))
end


function initFieldsGDGameStartCanvas(this::GDGameStartCanvas)
    this.WAIT_pGDGameStartCanvas = ((AllBinary.getDelay(AllBinary.getInstance(GameSpeed)) * (3 % Int32)) >> (1 % Int32))
    nothing
end


function initGDGameStartCanvas(this::GDGameStartCanvas, abeClientInformation::jOverloadType(:AbeClientInformationInterface), commandListener::jOverloadType(:CommandListener))
        jInitBase(:DemoCanvas, this, abeClientInformation, commandListener, AllBinary.newBasicHighScoresFactory(abeClientInformation, AllBinary.getInstance(GDGameSoftwareInfo)), AllBinary.getInstance(NullPaintable), AllBinary.getInstance(NullInitUpdatePaintable), AllBinary.newGDGameStaticInitializerFactory(), false)
        initFieldsGDGameStartCanvas(this)
        AllBinary.setWait(this, this.WAIT_pGDGameStartCanvas)
        AllBinary.getInstance(GD0SpecialAnimation, this, AllBinary.getNullInstance(AllBinaryGameLayerManager))
        nothing
end

function newGDGameStartCanvas(abeClientInformation::jOverloadType(:AbeClientInformationInterface), commandListener::jOverloadType(:CommandListener))
    initializeJavaClass(GDGameStartCanvas)
    this = GDGameStartCanvas()
    initGDGameStartCanvas(this, abeClientInformation, commandListener)
    this
end


function initPostPaint(this::GDGameStartCanvas)
        AllBinary.setBasicGameDemoPaintable(this, AllBinary.newGDGameMenuPaintable(AllBinary.newFormPaintable(AllBinary.getMenuForm(this))))
        AllBinary.setSpecialAnimationInterface(this, AllBinary.getInstance(GD0SpecialAnimation))
        AllBinary.setDefaultPaintableInterface(this, AllBinary.getInstance(AllBinary.getInstance(ColorFillPaintableFactory), AllBinary.getInstance(BasicColorFactory).RED, false))
        nothing
end


function getNextRandom(this::GDGameStartCanvas)
        AllBinary.put(PreLogUtil, "******************Demo Next Random Is Always 1", this, "getNextRandom")
        return (1 % Int32)
end


function createGameLayerManager(this::GDGameStartCanvas, randomValue)
        local gameInfo = AllBinary.newGameInfo(AllBinary.getInstance(GameTypeFactory).BOT, staticGet_SERVER(GameMode), AllBinary.getInstance(PlayerTypesFactory).PLAYER_TYPE_ONE, staticGet_MAX_LEVEL(GDGameLayerManager), randomValue)
        local basicColorFactory = AllBinary.getInstance(BasicColorFactory)
        return AllBinary.newGDGameLayerManager(basicColorFactory.NULL_COLOR, basicColorFactory.NULL_COLOR, gameInfo)
end


function createRunnable(this::GDGameStartCanvas, randomValue)
        return AllBinary.newGDGameGameCanvas(this.abeClientInformation, staticGet_NULL_COMMAND_LISTENER(NullCommandListener), AllBinary.createGameLayerManager(this, AllBinary.getNextRandom(this)))
end

