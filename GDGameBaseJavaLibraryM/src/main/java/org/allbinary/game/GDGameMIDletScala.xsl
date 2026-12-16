<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary * * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. * * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. * * Created By: Travis Berthelot * */
/* Generated Code Do Not Modify */
package org.allbinary.game

import _root_.javax.microedition.lcdui.Command
import _root_.javax.microedition.lcdui.Displayable
</xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text>import _root_.org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas
import _root_.org.allbinary.game.midlet.GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable
</xsl:text>
</xsl:for-each>
<xsl:text>import _root_.org.allbinary.canvas.RunnableCanvas
import _root_.org.allbinary.game.canvas.GDGameInputMappingHelpPaintable
import _root_.org.allbinary.game.canvas.GDGameSoftwareInfo
import _root_.org.allbinary.game.commands.GameCommandsFactory
import _root_.org.allbinary.game.layer.GDGameLayerManager
import _root_.org.allbinary.media.audio.GDGameSoundsFactory
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.communication.log.PreLogUtil
import _root_.org.allbinary.canvas.GameGlobalsFactory
import _root_.org.allbinary.game.GameInfo
import _root_.org.allbinary.game.GameMode
import _root_.org.allbinary.game.GameTypeFactory
import _root_.org.allbinary.game.midlet.LicenseCheckRunnableFactory
import _root_.org.allbinary.game.midlet.LicensedDemoSetupFactory
import _root_.org.allbinary.game.PlayerTypesFactory
import _root_.org.allbinary.game.score.HighScoresCanvasNoInputProcessorFactory
import _root_.org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
import _root_.org.allbinary.game.identification.GroupFactory
import _root_.org.allbinary.game.layer.AllBinaryGameLayerManager
import _root_.org.allbinary.game.layer.identification.GroupLayerManagerListener
import _root_.org.allbinary.game.midlet.LicenseLevelUtil
import _root_.org.allbinary.game.midlet.LicenseLoadingTypeFactory
import _root_.org.allbinary.game.midlet.SpecialDemoGameMidlet
import _root_.org.allbinary.game.paint.help.HelpPaintable
import _root_.org.allbinary.game.score.BasicHighScoresFactory
import _root_.org.allbinary.game.score.NoHighScoresFactory
import _root_.org.allbinary.game.score.HighScoresPaintable
import _root_.org.allbinary.game.score.displayable.HighScoresCanvas
import _root_.org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import _root_.org.allbinary.graphics.color.BasicColor
import _root_.org.allbinary.graphics.color.BasicColorFactory
import _root_.org.allbinary.image.opengles.OpenGLESImageExclusionUtil
import _root_.org.allbinary.logic.StdUtil
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.logic.system.security.licensing.ClientInformationFactory
import _root_.org.allbinary.media.audio.AllBinaryMediaManagerShutdown
import _root_.org.allbinary.media.audio.EarlySoundsFactory
import _root_.org.allbinary.midlet.MidletStrings
import _root_.org.allbinary.thread.PrimaryThreadPool
import _root_.org.allbinary.time.GameTickTimeDelayHelper
import _root_.org.allbinary.time.GameTickTimeDelayHelperFactory
import _root_.org.allbinary.util.ABHashtable

/**  * @author user  */
class GDGameMIDlet(param_clientInformationFactory : ClientInformationFactory) extends SpecialDemoGameMidlet(param_clientInformationFactory, LicenseLoadingTypeFactory.getIntance().OTHER, new LicensedDemoSetupFactory(), new LicenseCheckRunnableFactory()) {

    //DemoGameMidlet
    private val gameTickTimeDelayHelper : GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()

    private val gameGlobalsFactory : GameGlobalsFactory = GameGlobalsFactory.getInstance()

    //Constructor
    {
        val clientInformationFactory : ClientInformationFactory = param_clientInformationFactory
        //objectsGroups count=1 + //object count=24 + 1
        val SIZE : Int = </xsl:text><xsl:value-of select="count(//objectsGroups) + count(//objects) + 1"/><xsl:text>
        val groupNames : Array[String] = new Array[String](SIZE)
        val GROUP_ : String = "Group "
        val stringBuilder : StringMaker = new StringMaker()

        {
            var index : Int = 0
            while (index &lt; SIZE) {
                stringBuilder.delete(0, stringBuilder.length())
                groupNames(index) = stringBuilder.append(GROUP_).appendint(index).toString()
                index += 1
            }
        }
        GroupFactory.getInstance().init(SIZE.toShort, groupNames)
        GroupLayerManagerListener.getInstance().init(SIZE)
        val openGLESImageExclusionUtil : OpenGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance()
</xsl:text>
<xsl:for-each select="properties/custom[custom_scale]"><xsl:text>        openGLESImageExclusionUtil.list.add("</xsl:text><xsl:value-of select="name"/><xsl:text>");
</xsl:text></xsl:for-each>
<xsl:text>    }

    override def getHelpPaintable() : HelpPaintable = {
        //return GDGameHelpPaintable.getInstance();
        return GDGameInputMappingHelpPaintable.getInstance()
    }

</xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text></xsl:text>
<xsl:if test="position() = 1"><xsl:text>    override def createDemoGameCanvasRunnableInterface() : GameCanvasRunnableInterface = {
        return this.createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface()
    }

</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="position() = 2 or last() = 1"><xsl:text>    override def createGameCanvasRunnable(allBinaryGameLayerManager : AllBinaryGameLayerManager) : GameCanvasRunnableInterface = {
        return this.createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface(allBinaryGameLayerManager)
    }

</xsl:text></xsl:if>
<xsl:text>    def createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface() : GameCanvasRunnableInterface = {
        return new GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas(this.abeClientInformation, this, this.createGameLayerManager())
    }

    def createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface(allBinaryGameLayerManager : AllBinaryGameLayerManager) : GameCanvasRunnableInterface = {
        return new GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas(this.abeClientInformation, this, allBinaryGameLayerManager)
    }

    def setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface() : Unit = this.synchronized {
        this.logUtil.putF(this.commonStrings.START, this, "setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas")
        ////TWB - Loading Feature Change - Can remove remark after testing
        ProgressCanvasFactory.getInstance().start()
        val hashtable : ABHashtable[Object, Object] = this.getStartStateHashtable()
        this.setStartStateHashtable(StdUtil.getInstance().NULL_TABLE)
        PrimaryThreadPool.getInstance().runTask(new GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable(this, hashtable))
    }

</xsl:text>
</xsl:for-each>
<xsl:text>    override def createHighScoresCanvas() : HighScoresCanvas = {
        val layerManager : AllBinaryGameLayerManager = this.createGameLayerManager()
        return new HighScoresCanvas(this, layerManager, layerManager.getGameInfo(), new HighScoresPaintable(), NoHighScoresFactory.getInstance(), new HighScoresCanvasNoInputProcessorFactory())
    }

    override def getHighestLevel() : Int = {
        PreLogUtil.put("******************Demo Level Limited To: 6", this, "getMaxLevel")
        return LicenseLevelUtil.getInstance().getMaxLevel(GDGameLayerManager.MAX_LEVEL, 6)
    }

    override def createGameLayerManager() : AllBinaryGameLayerManager = {
        val gameInfo : GameInfo = new GameInfo(GameTypeFactory.getInstance().SINGLE_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, this.getHighestLevel(), </xsl:text><xsl:choose><xsl:when test="//variables[name = 'level']">GDGameGlobals.getInstance().level</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>)
        val basicColorFactory : BasicColorFactory = BasicColorFactory.getInstance()
        val backgroundBasicColor : BasicColor = basicColorFactory.BLACK
        val foregroundBasicColor : BasicColor = basicColorFactory.WHITE
        return new GDGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo)
    }

    /*    protected void mediaInit() throws Exception    {    }    */
    override def mediaShutdown() : Unit = {
        //Prethis.logUtil.putF(this.commonStrings.START, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
        this.logUtil.putF(this.commonStrings.START, this, "mediaShutdown - postStopGameCanvasRunnableInterface")
        AllBinaryMediaManagerShutdown.shutdown(EarlySoundsFactory.getInstance())
        AllBinaryMediaManagerShutdown.shutdown(GDGameSoundsFactory.getInstance())
        this.logUtil.putF(this.commonStrings.END, this, "mediaShutdown - postStopGameCanvasRunnableInterface")
    }

    //    }
    override def setDisplay(newDisplay : Displayable) : Unit = {
        this.gameGlobalsFactory.newDisplaybleTime = System.currentTimeMillis()
        //this.logUtil.putF("newDisplaybleTime: " + gameGlobalsFactory.newDisplaybleTime, this, "setDisplay");
        super.setDisplay(newDisplay)
    }

    //private final String NEW_CANVAS = this.commonStrings.START + "newCanvas";
    override def startGameCanvasRunnableInterface() : Unit = {
        //this.logUtil.putF(NEW_CANVAS, this, "startGameCanvasRunnableInterface");
        this.gameGlobalsFactory.newCanvas = true
        super.startGameCanvasRunnableInterface()
    }

    override def commandAction(command : Command, displayable2 : Displayable) : Unit = this.synchronized {
        try {
            //PreLogUtil.put(command.getLabel(), this, "commandAction");
            val gdGameCommandFactory : GDGameCommandFactory = GDGameCommandFactory.getInstance()
            val displayable : Displayable = this.getCurrentDisplayable()
            if (displayable.isInstanceOf[RunnableCanvas]) {
                val runnableCanvas : RunnableCanvas = displayable.asInstanceOf[RunnableCanvas]
                runnableCanvas.end2()
            }
            </xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text>if (command.equals(gdGameCommandFactory.</xsl:text><xsl:value-of select="$commandName"/><xsl:text>_GD_LAYOUT)) {
                if (this.gameStartTimeHelper.isTimeTNT()) {
                    this.setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface()
                } else {
                    this.logUtil.putF("Starting Game Too Often", this, MidletStrings.getInstance().COMMAND_ACTION)
                }
            } else </xsl:text>
</xsl:for-each>
<xsl:text>{
                super.commandAction(command, displayable2)
            }
        } catch {
            case e : Exception =&gt; {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, MidletStrings.getInstance().COMMAND_ACTION, e)
                if (command ne GameCommandsFactory.getInstance().EXIT_COMMAND) {
                    this.exitProgress(false)
                }
            }
        }
    }

}

object GDGameMIDlet {
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
