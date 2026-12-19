<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/><xsl:param name="GD_CURRENT_INDEX" select="0"/><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/><xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/><xsl:template match="/game">
<xsl:text>/*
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

import "../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../org/allbinary/game/midlet/SpecialDemoGameMidlet" for SpecialDemoGameMidlet

class GDGameMIDlet is SpecialDemoGameMidlet {
  javaClassName { "org.allbinary.game.GDGameMIDlet" }

  gameTickTimeDelayHelper { _gameTickTimeDelayHelper }
  gameTickTimeDelayHelper=(value) { _gameTickTimeDelayHelper = value }
  gameGlobalsFactory { _gameGlobalsFactory }
  gameGlobalsFactory=(value) { _gameGlobalsFactory = value }

  initZeroes_GDGameMIDlet() {
    _gameTickTimeDelayHelper = null
    _gameGlobalsFactory = null
  }
  initFields_GDGameMIDlet() {
        _gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        _gameGlobalsFactory = GameGlobalsFactory.getInstance()
  }
    
    construct new(clientInformationFactory) {
    initZeroes_GDGameMIDlet()
        super(clientInformationFactory, LicenseLoadingTypeFactory.getIntance().OTHER, LicensedDemoSetupFactory.new(), LicenseCheckRunnableFactory.new())
        initFields_GDGameMIDlet()
        var SIZE = 26
        var groupNames = List.filled(SIZE, null)
        var GROUP_ = "Group "
        var stringBuilder = StringMaker.new()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; SIZE))) break
            stringBuilder.delete(0, JR.length(stringBuilder))
            groupNames[index] = JR.objectString(stringBuilder.append(GROUP_).appendint(index))
            }
        }
        GroupFactory.getInstance().init(JR.i16(SIZE), groupNames)
        GroupLayerManagerListener.getInstance().init(SIZE)
        var openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance()
    }
    

    getHelpPaintable() {
        return GDGameInputMappingHelpPaintable.getInstance()
    }
    

    createDemoGameCanvasRunnableInterface() {
        return this.createGDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>CanvasRunnableInterface()
    }
    

    createGDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>CanvasRunnableInterface() {
        return GDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>Canvas.new(this.abeClientInformation, this, this.createGameLayerManager())
    }
    

    createGDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>CanvasRunnableInterface(allBinaryGameLayerManager) {
        return GDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>Canvas.new(this.abeClientInformation, this, allBinaryGameLayerManager)
    }
    

    setGDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>CanvasRunnableInterface() {
        this.logUtil.putF(this.commonStrings.START, this, "setGDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>Canvas")
        ProgressCanvasFactory.getInstance().start()
        var hashtable = this.getStartStateHashtable()
        this.setStartStateHashtable(StdUtil.getInstance().NULL_TABLE)
        PrimaryThreadPool.getInstance().runTask(GDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>CanvasRunnable.new(this, hashtable))
    }
    

    createGameCanvasRunnable(allBinaryGameLayerManager) {
        return this.createGDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>CanvasRunnableInterface(allBinaryGameLayerManager)
    }
    

    createGDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>CanvasRunnableInterface() {
        return GDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>Canvas.new(this.abeClientInformation, this, this.createGameLayerManager())
    }
    

    createGDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>CanvasRunnableInterface(allBinaryGameLayerManager) {
        return GDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>Canvas.new(this.abeClientInformation, this, allBinaryGameLayerManager)
    }
    

    setGDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>CanvasRunnableInterface() {
        this.logUtil.putF(this.commonStrings.START, this, "setGDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>Canvas")
        ProgressCanvasFactory.getInstance().start()
        var hashtable = this.getStartStateHashtable()
        this.setStartStateHashtable(StdUtil.getInstance().NULL_TABLE)
        PrimaryThreadPool.getInstance().runTask(GDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>CanvasRunnable.new(this, hashtable))
    }
    

    createHighScoresCanvas() {
        var layerManager = this.createGameLayerManager()
        return HighScoresCanvas.new(this, layerManager, layerManager.getGameInfo(), HighScoresPaintable.new(), NoHighScoresFactory.getInstance(), HighScoresCanvasNoInputProcessorFactory.new())
    }
    

    getHighestLevel() {
        PreLogUtil.put("******************Demo Level Limited To: 6", this, "getMaxLevel")
        return LicenseLevelUtil.getInstance().getMaxLevel(GDGameLayerManager.MAX_LEVEL, 6)
    }
    

    createGameLayerManager() {
        var gameInfo = GameInfo.new(GameTypeFactory.getInstance().SINGLE_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, this.getHighestLevel(), 1)
        var basicColorFactory = BasicColorFactory.getInstance()
        var backgroundBasicColor = basicColorFactory.BLACK
        var foregroundBasicColor = basicColorFactory.WHITE
        return GDGameLayerManager.new(backgroundBasicColor, foregroundBasicColor, gameInfo)
    }
    

    mediaShutdown() {
        this.logUtil.putF(this.commonStrings.START, this, "mediaShutdown - postStopGameCanvasRunnableInterface")
        AllBinaryMediaManagerShutdown.shutdown(EarlySoundsFactory.getInstance())
        AllBinaryMediaManagerShutdown.shutdown(GDGameSoundsFactory.getInstance())
        this.logUtil.putF(this.commonStrings.END, this, "mediaShutdown - postStopGameCanvasRunnableInterface")
    }
    

    setDisplay(newDisplay) {
        _gameGlobalsFactory.newDisplaybleTime = JR.currentTimeMillis()
        super.setDisplay(newDisplay)
    }
    

    startGameCanvasRunnableInterface() {
        _gameGlobalsFactory.newCanvas = true
        super.startGameCanvasRunnableInterface()
    }
    

    commandAction(command, displayable2) {
        var jerror0 = Fiber.new {
            var gdGameCommandFactory = GDGameCommandFactory.getInstance()
            var displayable = this.getCurrentDisplayable()
            if ((displayable is RunnableCanvas)) {
                var runnableCanvas = displayable
                runnableCanvas.end2()
            }
            if (JR.objectEquals(command, gdGameCommandFactory.</xsl:text><xsl:value-of select="translate(layouts[1]/name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT)) {
                if (this.gameStartTimeHelper.isTimeTNT()) {
                    this.setGDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>CanvasRunnableInterface()
                } else {
                    this.logUtil.putF("Starting Game Too Often", this, MidletStrings.getInstance().COMMAND_ACTION)
                }
            } else if (JR.objectEquals(command, gdGameCommandFactory.</xsl:text><xsl:value-of select="translate(layouts[2]/name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT)) {
                if (this.gameStartTimeHelper.isTimeTNT()) {
                    this.setGDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>CanvasRunnableInterface()
                } else {
                    this.logUtil.putF("Starting Game Too Often", this, MidletStrings.getInstance().COMMAND_ACTION)
                }
            } else {
                super.commandAction(command, displayable2)
            }
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, MidletStrings.getInstance().COMMAND_ACTION, e)
            if ((command != GameCommandsFactory.getInstance().EXIT_COMMAND)) {
                this.exitProgress(false)
            }
        }
    }
}

import "../../../org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>Canvas" for GDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>Canvas
import "../../../org/allbinary/game/midlet/GDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>CanvasRunnable" for GDGame</xsl:text><xsl:value-of select="translate(layouts[1]/name,' _','')"/><xsl:text>CanvasRunnable
import "../../../org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>Canvas" for GDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>Canvas
import "../../../org/allbinary/game/midlet/GDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>CanvasRunnable" for GDGame</xsl:text><xsl:value-of select="translate(layouts[2]/name,' _','')"/><xsl:text>CanvasRunnable
import "../../../org/allbinary/canvas/RunnableCanvas" for RunnableCanvas
import "../../../org/allbinary/game/canvas/GDGameInputMappingHelpPaintable" for GDGameInputMappingHelpPaintable
import "../../../org/allbinary/game/commands/GameCommandsFactory" for GameCommandsFactory
import "../../../org/allbinary/game/layer/GDGameLayerManager" for GDGameLayerManager
import "../../../org/allbinary/media/audio/GDGameSoundsFactory" for GDGameSoundsFactory
import "../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../org/allbinary/canvas/GameGlobalsFactory" for GameGlobalsFactory
import "../../../org/allbinary/game/GameInfo" for GameInfo
import "../../../org/allbinary/game/GameMode" for GameMode
import "../../../org/allbinary/game/GameTypeFactory" for GameTypeFactory
import "../../../org/allbinary/game/midlet/LicenseCheckRunnableFactory" for LicenseCheckRunnableFactory
import "../../../org/allbinary/game/midlet/LicensedDemoSetupFactory" for LicensedDemoSetupFactory
import "../../../org/allbinary/game/PlayerTypesFactory" for PlayerTypesFactory
import "../../../org/allbinary/game/score/HighScoresCanvasNoInputProcessorFactory" for HighScoresCanvasNoInputProcessorFactory
import "../../../org/allbinary/game/identification/GroupFactory" for GroupFactory
import "../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" for GroupLayerManagerListener
import "../../../org/allbinary/game/midlet/LicenseLevelUtil" for LicenseLevelUtil
import "../../../org/allbinary/game/midlet/LicenseLoadingTypeFactory" for LicenseLoadingTypeFactory
import "../../../org/allbinary/game/score/NoHighScoresFactory" for NoHighScoresFactory
import "../../../org/allbinary/game/score/HighScoresPaintable" for HighScoresPaintable
import "../../../org/allbinary/game/score/displayable/HighScoresCanvas" for HighScoresCanvas
import "../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" for ProgressCanvasFactory
import "../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../org/allbinary/image/opengles/OpenGLESImageExclusionUtil" for OpenGLESImageExclusionUtil
import "../../../org/allbinary/logic/StdUtil" for StdUtil
import "../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../org/allbinary/media/audio/AllBinaryMediaManagerShutdown" for AllBinaryMediaManagerShutdown
import "../../../org/allbinary/media/audio/EarlySoundsFactory" for EarlySoundsFactory
import "../../../org/allbinary/midlet/MidletStrings" for MidletStrings
import "../../../org/allbinary/thread/PrimaryThreadPool" for PrimaryThreadPool
import "../../../org/allbinary/time/GameTickTimeDelayHelperFactory" for GameTickTimeDelayHelperFactory
import "./GDGameCommandFactory" for GDGameCommandFactory

</xsl:text>
</xsl:template></xsl:stylesheet>
