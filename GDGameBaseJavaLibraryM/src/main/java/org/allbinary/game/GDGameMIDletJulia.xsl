<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
 
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
 
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 
  Created By: Travis Berthelot
  
=#
# Generated Code Do Not Modify
# package org.allbinary.game
# java-import javax.microedition.lcdui.Command
# java-import javax.microedition.lcdui.Displayable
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
<xsl:text># java-import org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas
# java-import org.allbinary.game.midlet.GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable
</xsl:text>
</xsl:for-each>
<xsl:text># java-import org.allbinary.canvas.RunnableCanvas
# java-import org.allbinary.game.canvas.GDGameInputMappingHelpPaintable
# java-import org.allbinary.game.canvas.GDGameSoftwareInfo
# java-import org.allbinary.game.commands.GameCommandsFactory
# java-import org.allbinary.game.layer.GDGameLayerManager
# java-import org.allbinary.media.audio.GDGameSoundsFactory
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.canvas.GameGlobalsFactory
# java-import org.allbinary.game.GameInfo
# java-import org.allbinary.game.GameMode
# java-import org.allbinary.game.GameTypeFactory
# java-import org.allbinary.game.midlet.LicenseCheckRunnableFactory
# java-import org.allbinary.game.midlet.LicensedDemoSetupFactory
# java-import org.allbinary.game.PlayerTypesFactory
# java-import org.allbinary.game.score.HighScoresCanvasNoInputProcessorFactory
# java-import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
# java-import org.allbinary.game.identification.GroupFactory
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.identification.GroupLayerManagerListener
# java-import org.allbinary.game.midlet.LicenseLevelUtil
# java-import org.allbinary.game.midlet.LicenseLoadingTypeFactory
# java-import org.allbinary.game.midlet.SpecialDemoGameMidlet
# java-import org.allbinary.game.paint.help.HelpPaintable
# java-import org.allbinary.game.score.BasicHighScoresFactory
# java-import org.allbinary.game.score.NoHighScoresFactory
# java-import org.allbinary.game.score.HighScoresPaintable
# java-import org.allbinary.game.score.displayable.HighScoresCanvas
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.image.opengles.OpenGLESImageExclusionUtil
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.system.security.licensing.ClientInformationFactory
# java-import org.allbinary.media.audio.AllBinaryMediaManagerShutdown
# java-import org.allbinary.media.audio.EarlySoundsFactory
# java-import org.allbinary.midlet.MidletStrings
# java-import org.allbinary.thread.PrimaryThreadPool
# java-import org.allbinary.time.GameTickTimeDelayHelper
# java-import org.allbinary.time.GameTickTimeDelayHelperFactory
# java-import org.allbinary.util.ABHashtable

# extends SpecialDemoGameMidlet: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameMIDlet &lt;: JObject
    gameTickTimeDelayHelper_pGDGameMIDlet::Any
    gameGlobalsFactory_pGDGameMIDlet::Any
    GDGameMIDlet() = new(nothing, nothing)
end


function initFieldsGDGameMIDlet(this::GDGameMIDlet)
    this.gameTickTimeDelayHelper_pGDGameMIDlet = AllBinary.getInstance(GameTickTimeDelayHelperFactory)
    this.gameGlobalsFactory_pGDGameMIDlet = AllBinary.getInstance(GameGlobalsFactory)
    nothing
end


function initGDGameMIDlet(this::GDGameMIDlet, clientInformationFactory::jOverloadType(:ClientInformationFactory))
        jInitBase(:SpecialDemoGameMidlet, this, clientInformationFactory, AllBinary.getIntance(LicenseLoadingTypeFactory).OTHER, AllBinary.newLicensedDemoSetupFactory(), AllBinary.newLicenseCheckRunnableFactory())
        initFieldsGDGameMIDlet(this)
        local SIZE::Int32 = (</xsl:text><xsl:value-of select="count(//objectsGroups) + count(//objects) + 1"/><xsl:text> % Int32)
        local groupNames = jNewArray(Any, SIZE, nothing)
        local GROUP_ = "Group "
        local stringBuilder = AllBinary.newStringMaker()
        let
            local index::Int32 = (0 % Int32)
            while index &lt; SIZE
            try
            AllBinary.delete(stringBuilder, (0 % Int32), AllBinary.length(stringBuilder))
            groupNames[index + 1] = AllBinary.toString(AllBinary.appendint(AllBinary.append(stringBuilder, GROUP_), index))
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.init(AllBinary.getInstance(GroupFactory), jNarrow(Int16, SIZE), groupNames)
        AllBinary.init(AllBinary.getInstance(GroupLayerManagerListener), SIZE)
        local openGLESImageExclusionUtil = AllBinary.getInstance(OpenGLESImageExclusionUtil)
</xsl:text>
<xsl:for-each select="properties/custom[custom_scale]"><xsl:text>        AllBinary.add(openGLESImageExclusionUtil.list, "</xsl:text><xsl:value-of select="name"/><xsl:text>")
</xsl:text></xsl:for-each>
<xsl:text>        nothing
end

function newGDGameMIDlet(clientInformationFactory::jOverloadType(:ClientInformationFactory))
    initializeJavaClass(GDGameMIDlet)
    this = GDGameMIDlet()
    initGDGameMIDlet(this, clientInformationFactory)
    this
end


function getHelpPaintable(this::GDGameMIDlet)
        return AllBinary.getInstance(GDGameInputMappingHelpPaintable)
end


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
<xsl:if test="position() = 1"><xsl:text>function createDemoGameCanvasRunnableInterface(this::GDGameMIDlet)
        return AllBinary.createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface(this)
end


</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="position() = 2 or last() = 1"><xsl:text>function createGameCanvasRunnable(this::GDGameMIDlet, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        return AllBinary.createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface(this, allBinaryGameLayerManager)
end


</xsl:text></xsl:if>
<xsl:text>function createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface(this::GDGameMIDlet)
        return AllBinary.newGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas(this.abeClientInformation, this, AllBinary.createGameLayerManager(this))
end


function createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface(this::GDGameMIDlet, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        return AllBinary.newGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas(this.abeClientInformation, this, allBinaryGameLayerManager)
end


function setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface(this::GDGameMIDlet)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, "setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas")
        AllBinary.start(AllBinary.getInstance(ProgressCanvasFactory))
        local hashtable = AllBinary.getStartStateHashtable(this)
        AllBinary.setStartStateHashtable(this, AllBinary.getInstance(StdUtil).NULL_TABLE)
        AllBinary.runTask(AllBinary.getInstance(PrimaryThreadPool), AllBinary.newGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable(this, hashtable))
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


</xsl:text>
</xsl:for-each>
<xsl:text>function createHighScoresCanvas(this::GDGameMIDlet)
        local layerManager = AllBinary.createGameLayerManager(this)
        return AllBinary.newHighScoresCanvas(this, layerManager, AllBinary.getGameInfo(layerManager), AllBinary.newHighScoresPaintable(), AllBinary.getInstance(NoHighScoresFactory), AllBinary.newHighScoresCanvasNoInputProcessorFactory())
end


function getHighestLevel(this::GDGameMIDlet)
        AllBinary.put(PreLogUtil, "******************Demo Level Limited To: 6", this, "getMaxLevel")
        return AllBinary.getMaxLevel(AllBinary.getInstance(LicenseLevelUtil), staticGet_MAX_LEVEL(GDGameLayerManager), (6 % Int32))
end


function createGameLayerManager(this::GDGameMIDlet)
        local gameInfo = AllBinary.newGameInfo(AllBinary.getInstance(GameTypeFactory).SINGLE_PLAYER, staticGet_SERVER(GameMode), AllBinary.getInstance(PlayerTypesFactory).PLAYER_TYPE_ONE, AllBinary.getHighestLevel(this), </xsl:text>
<xsl:if test="//variables[name='level']"><xsl:text>AllBinary.getInstance(GDGameGlobals).level</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="not(//variables[name='level'])"><xsl:text>(1 % Int32)</xsl:text></xsl:if>
<xsl:text>)
        local basicColorFactory = AllBinary.getInstance(BasicColorFactory)
        local backgroundBasicColor = basicColorFactory.BLACK
        local foregroundBasicColor = basicColorFactory.WHITE
        return AllBinary.newGDGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo)
end


function mediaShutdown(this::GDGameMIDlet)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, "mediaShutdown - postStopGameCanvasRunnableInterface")
        AllBinary.shutdown(AllBinaryMediaManagerShutdown, AllBinary.getInstance(EarlySoundsFactory))
        AllBinary.shutdown(AllBinaryMediaManagerShutdown, AllBinary.getInstance(GDGameSoundsFactory))
        AllBinary.putF(this.logUtil, this.commonStrings.END, this, "mediaShutdown - postStopGameCanvasRunnableInterface")
        nothing
end


function setDisplay(this::GDGameMIDlet, newDisplay::jOverloadType(:Displayable))
        this.gameGlobalsFactory_pGDGameMIDlet.newDisplaybleTime = jCurrentTimeMillis()
        jSuperInvoke(AllBinary.setDisplay, SpecialDemoGameMidlet, this, newDisplay)
        nothing
end


function startGameCanvasRunnableInterface(this::GDGameMIDlet)
        this.gameGlobalsFactory_pGDGameMIDlet.newCanvas = true
        jSuperInvoke(AllBinary.startGameCanvasRunnableInterface, SpecialDemoGameMidlet, this)
        nothing
end


function commandAction(this::GDGameMIDlet, command::jOverloadType(:Command), displayable2::jOverloadType(:Displayable))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        try
            local gdGameCommandFactory = AllBinary.getInstance(GDGameCommandFactory)
            local displayable = AllBinary.getCurrentDisplayable(this)
            if Base.isa(displayable, RunnableCanvas)
                local runnableCanvas = (displayable)
                AllBinary.end2(runnableCanvas)
            end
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
<xsl:if test="position() != 1"><xsl:text>else</xsl:text></xsl:if>
<xsl:text>if AllBinary.equals(command, gdGameCommandFactory.</xsl:text><xsl:value-of select="$commandName"/><xsl:text>_GD_LAYOUT)
                if AllBinary.isTimeTNT(this.gameStartTimeHelper)
                    AllBinary.setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface(this)
                else
                    AllBinary.putF(this.logUtil, "Starting Game Too Often", this, AllBinary.getInstance(MidletStrings).COMMAND_ACTION)
                end
            </xsl:text>
</xsl:for-each>
<xsl:text>else
                jSuperInvoke(AllBinary.commandAction, SpecialDemoGameMidlet, this, command, displayable2)
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, AllBinary.getInstance(MidletStrings).COMMAND_ACTION, e)
            if command !== AllBinary.getInstance(GameCommandsFactory).EXIT_COMMAND
                AllBinary.exitProgress(this, false)
            end
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
