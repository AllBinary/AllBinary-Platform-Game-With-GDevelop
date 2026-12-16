/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.game.canvas.GDGameSoftwareInfo
import _root_.org.allbinary.game.canvas.GDGameMenuPaintable
import _root_.javax.microedition.lcdui.CommandListener
import _root_.javax.microedition.lcdui.NullCommandListener
import _root_.org.allbinary.game.init.GDGameStaticInitializerFactory
import _root_.org.allbinary.game.layer.GDGameLayerManager
import _root_.org.allbinary.logic.communication.log.PreLogUtil
import _root_.org.allbinary.game.GameInfo
import _root_.org.allbinary.game.GameMode
import _root_.org.allbinary.game.GameTypeFactory
import _root_.org.allbinary.game.PlayerTypesFactory
import _root_.org.allbinary.game.configuration.GameSpeed
import _root_.org.allbinary.game.displayable.canvas.DemoCanvas
import _root_.org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
import _root_.org.allbinary.game.layer.AllBinaryGameLayerManager
import _root_.org.allbinary.game.paint.ColorFillPaintableFactory
import _root_.org.allbinary.game.score.BasicHighScoresFactory
import _root_.org.allbinary.graphics.color.BasicColorFactory
import _root_.org.allbinary.graphics.form.FormPaintable
import _root_.org.allbinary.graphics.paint.NullInitUpdatePaintable
import _root_.org.allbinary.graphics.paint.NullPaintable
import _root_.org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

class GDGameStartCanvas(param_abeClientInformation : AbeClientInformationInterface, param_commandListener : CommandListener) extends DemoCanvas(param_abeClientInformation, param_commandListener, new BasicHighScoresFactory(param_abeClientInformation, GDGameSoftwareInfo.getInstance()), NullPaintable.getInstance(), NullInitUpdatePaintable.getInstance(), new GDGameStaticInitializerFactory(), false) {
    import _root_.org.allbinary.game.canvas.GDGameStartCanvas.*

    private val WAIT : Int = ((GameSpeed.getInstance().getDelay() * 3) >> 1)

    //Constructor
    {
        val abeClientInformation : AbeClientInformationInterface = param_abeClientInformation
        val commandListener : CommandListener = param_commandListener
        this.setWait(this.WAIT)
        GD0SpecialAnimation.getInstance(this, AllBinaryGameLayerManager.getNullInstance())
    }

    override def initPostPaint() : Unit = {
        this.setBasicGameDemoPaintable(new GDGameMenuPaintable(new FormPaintable(this.getMenuForm())))
        this.setSpecialAnimationInterface(GD0SpecialAnimation.getInstance())
        this.setDefaultPaintableInterface(ColorFillPaintableFactory.getInstance().getInstance(BasicColorFactory.getInstance().RED, false))
    }

    override def getNextRandom() : Int = {
        PreLogUtil.put("******************Demo Next Random Is Always 1", this, "getNextRandom")
        // return MyRandom.getAbsoluteNextInt(Integer.MAX_VALUE / 10) + 1;
        return 1
    }

    override def createGameLayerManager(randomValue : Int) : AllBinaryGameLayerManager = {
        var gameInfo : GameInfo = new GameInfo(GameTypeFactory.getInstance().BOT, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, GDGameLayerManager.MAX_LEVEL, randomValue)
        val basicColorFactory : BasicColorFactory = BasicColorFactory.getInstance()
        return new GDGameLayerManager(basicColorFactory.NULL_COLOR, basicColorFactory.NULL_COLOR, gameInfo)
    }

    override def createRunnable(randomValue : Int) : GameCanvasRunnableInterface = {
        return new GDGameGameCanvas(this.abeClientInformation, NullCommandListener.NULL_COMMAND_LISTENER, this.createGameLayerManager(this.getNextRandom()))
    }

}

object GDGameStartCanvas {
    export DemoCanvas.{*}
}


