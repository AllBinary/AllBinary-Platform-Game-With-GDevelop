<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">Scala desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
<xsl:text>/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary * * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. * * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. * * Created By: Travis Berthelot * */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.javax.microedition.lcdui.CommandListener
import _root_.javax.microedition.lcdui.Font
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.J2MEUtil
import _root_.org.allbinary.game.init.GDGameStaticInitializerFactory
import _root_.org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder
import _root_.org.allbinary.input.accelerometer.AccelerometerSensorFactory
import _root_.org.allbinary.input.gyro.AllBinaryOrientationSensor
import _root_.org.allbinary.input.gyro.GyroSensorFactory
import _root_.org.allbinary.media.audio.GDGameSoundsFactory
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
import _root_.org.allbinary.animation.special.SpecialAnimation
import _root_.org.allbinary.game.GameInfo
import _root_.org.allbinary.game.GameTypeFactory
import _root_.org.allbinary.game.IntermissionFactory
import _root_.org.allbinary.canvas.FullScreenUtil
import _root_.org.allbinary.debug.DebugFactory
import _root_.org.allbinary.debug.NoDebug
import _root_.org.allbinary.game.GDGameCommandFactory
import _root_.org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
import _root_.org.allbinary.game.configuration.GameSpeed
import _root_.org.allbinary.game.configuration.event.ChangedGameFeatureListener
import _root_.org.allbinary.game.configuration.feature.Features
import _root_.org.allbinary.game.configuration.feature.GameFeature
import _root_.org.allbinary.game.configuration.feature.GameFeatureFactory
import _root_.org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import _root_.org.allbinary.game.combat.canvas.CombatGameCanvas
import _root_.org.allbinary.game.commands.GameCommandsFactory
import _root_.org.allbinary.game.displayable.canvas.BaseMenuBehavior
import _root_.org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
import _root_.org.allbinary.game.displayable.canvas.StartIntermissionPaintable
import _root_.org.allbinary.game.identification.GroupFactory
import _root_.org.allbinary.game.input.PlayerGameInput
import _root_.org.allbinary.game.input.event.DownKeyEventHandler
import _root_.org.allbinary.game.input.event.UpKeyEventHandler
import _root_.org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
import _root_.org.allbinary.game.layer.AllBinaryGameLayerManager
import _root_.org.allbinary.game.layer.PaintableLayerComposite
import _root_.org.allbinary.game.layer.PlayerGameInputGameLayer
import _root_.org.allbinary.game.layer.identification.GroupLayerManagerListener
import _root_.org.allbinary.game.layout.BaseGDNodeStats
import _root_.org.allbinary.game.layout.GDNodeStatsFactory
import _root_.org.allbinary.game.map.GDGeographicMap
import _root_.org.allbinary.game.gd.resource.GDResources
import _root_.org.allbinary.game.gd.resource.GDLazyResources
import _root_.org.allbinary.game.score.BasicHighScoresFactory
import _root_.org.allbinary.game.score.NoHighScoresFactory
import _root_.org.allbinary.game.state.GameState
import _root_.org.allbinary.game.tick.OptimizedTickableLayerProcessor
import _root_.org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
import _root_.org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import _root_.org.allbinary.graphics.color.BasicColor
import _root_.org.allbinary.graphics.color.BasicColorFactory
import _root_.org.allbinary.graphics.color.SmallBasicColorCacheFactory
import _root_.org.allbinary.graphics.color.BasicColorUtil
import _root_.org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import _root_.org.allbinary.graphics.displayable.command.MyCommandsFactory
import _root_.org.allbinary.media.audio.music.MusicManagerFactory
import _root_.org.allbinary.game.layer.hud.event.GameNotificationEventHandler
import _root_.org.allbinary.graphics.opengles.CurrentDisplayableFactory
import _root_.org.allbinary.graphics.opengles.OpenGLFeatureFactory
import _root_.org.allbinary.graphics.paint.NullPaintable
import _root_.org.allbinary.graphics.paint.InitUpdatePaintable
import _root_.org.allbinary.graphics.paint.NullInitUpdatePaintable
import _root_.org.allbinary.graphics.paint.Paintable
import _root_.org.allbinary.graphics.paint.PaintableInterface
import _root_.org.allbinary.image.ImageCache
import _root_.org.allbinary.image.ImageCacheFactory
import _root_.org.allbinary.layer.event.LayerManagerEventHandler
import _root_.org.allbinary.logic.math.SmallIntegerSingletonFactory
import _root_.org.allbinary.media.AllBinaryVibration
import _root_.org.allbinary.media.audio.AllBinaryMediaManager
import _root_.org.allbinary.game.displayable.canvas.GameProcessor
import _root_.org.allbinary.game.displayable.canvas.InitGameProcessor
import _root_.org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
import _root_.org.allbinary.media.audio.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory
import _root_.org.allbinary.media.audio.PlayerQueue
import _root_.org.allbinary.media.audio.PrimaryPlayerQueueFactory
import _root_.org.allbinary.media.audio.SecondaryPlayerQueueFactory
import _root_.org.allbinary.media.audio.Sound
import _root_.org.allbinary.media.audio.music.MusicManager
import _root_.org.allbinary.media.graphics.geography.map.BasicGeographicMap
import _root_.org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import _root_.org.allbinary.time.TimeDelayHelper
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas(param_abeClientInformation : AbeClientInformationInterface, param_commandListener : CommandListener, param_allBinaryGameLayerManager : AllBinaryGameLayerManager) extends CombatGameCanvas(param_commandListener, param_allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), new GDGameStaticInitializerFactory(), false) {
    import _root_.org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.*

    private val basicColorUtil : BasicColorUtil = BasicColorUtil.getInstance()

    private val smallBasicColorCacheFactory : SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()

    private val imageCache : ImageCache = ImageCacheFactory.getInstance()

    private val GD_LAYOUT_COLOR : String = "GDLayout</xsl:text><xsl:value-of select="position()"/><xsl:text>Color"

    private val WAIT : Int = GameSpeed.getInstance().getDelay()

    private val portion : Int = 4

    private val gdResources : GDResources = GDResources.getInstance()

    private val gdNodeStatsFactory : BaseGDNodeStats = GDNodeStatsFactory.getInstance()

    private val stringBuilder : StringMaker = new StringMaker()

    private var specialAnimation : SpecialAnimation = SpecialAnimation.getInstance()

    private var tileLayerPaintable : PaintableInterface = NullPaintable.getInstance()

    private val gdGameInputProcessor : GDGameInputProcessor = new GDGameInputProcessor()

    private val downKeyEventHandler : DownKeyEventHandler = DownKeyEventHandler.getInstance()

    private val upKeyEventHandler : UpKeyEventHandler = UpKeyEventHandler.getInstance()

    private val smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()

    private var musicManager : MusicManager = scala.compiletime.uninitialized

    private var abeClientInformation : AbeClientInformationInterface = scala.compiletime.uninitialized

    private val initGameProcessor : InitGameProcessor = new InitGameProcessor(this)

    //    };
    private val gamePerformanceInitUpdatePaintable : InitUpdatePaintable = new GamePerformanceInitUpdatePaintable()

    private val gyroOrientationSensor : AllBinaryOrientationSensor = GyroSensorFactory.getInstance()

    private val accelerometerOrientationSensor : AllBinaryOrientationSensor = AccelerometerSensorFactory.getInstance()

    private var playerTimeDelayHelper : TimeDelayHelper = new TimeDelayHelper(2000)

    //890);
    private val primaryPlayerQueue : PlayerQueue = PrimaryPlayerQueueFactory.getInstance()

    private val secondaryPlayerQueue : PlayerQueue = SecondaryPlayerQueueFactory.getInstance()

    private val features : Features = Features.getInstance()

    private val soundGameFeature : GameFeature = GameFeatureFactory.getInstance().SOUND

    //Constructor
    {
        val abeClientInformation : AbeClientInformationInterface = param_abeClientInformation
        val commandListener : CommandListener = param_commandListener
        val allBinaryGameLayerManager : AllBinaryGameLayerManager = param_allBinaryGameLayerManager
</xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>        this.imageCache.initProgress()
        val resourceStringArray : Array[String] = this.gdResources.resourceStringArray
        this.gdResources.currentLayoutRequiredTotal = resourceStringArray.length
</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>        this.gdResources.currentLayoutRequiredTotal = 0
</xsl:text></xsl:if>
<xsl:text>        this.abeClientInformation = abeClientInformation
        this.musicManager = MusicManagerFactory.createMusicManager(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.getInstance().soundList)
        this.cleanupGame()
        LayerManagerEventHandler.getInstance().addListener(GroupLayerManagerListener.getInstance())
        //Using Layout Color before any - //SceneBackground Action
        val backgroundBasicColor : BasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, </xsl:text><xsl:choose>
    <xsl:when test="events/events/events/actions[type/value = 'SceneBackground']">
        <xsl:for-each select="(events/events/events/actions[type/value = 'SceneBackground'])[1]/parameters">
            <xsl:value-of select="translate(translate(text(), '\&quot;', ''), ';', ',')"/>
        </xsl:for-each>
    </xsl:when>
    <xsl:otherwise><xsl:value-of select="concat(r, ', ', v, ', ', b)"/></xsl:otherwise>
</xsl:choose><xsl:text>))
        //GD_LAYOUT_COLOR
        val foregroundBasicColor : BasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, 255 - backgroundBasicColor.red, 255 - backgroundBasicColor.green, 255 - backgroundBasicColor.blue))
        //GD_LAYOUT_COLOR
        this.gameLayerManager.setBackgroundBasicColor(backgroundBasicColor)
        this.gameLayerManager.setForegroundBasicColor(foregroundBasicColor)
    }

    override def getInGameMenuBehavior() : BaseMenuBehavior = {
        return BaseMenuBehavior.getInstance()
    }

    override def setProcessGameProcessorInit() : Unit = {
        if (ProgressCanvasFactory.getInstance().isInGame()) {
            this.setProcessGameProcessor(new GameProcessor(this))
            if (this.getMainStateProcessor() eq this.initGameProcessor) {
                if (this.getGameState() eq this.gameStateFactory.PLAYING_GAME_STATE) {
                    this.setMainStateProcessor(this.getProcessGameProcessor())
                }
            }
        } else {
            this.setProcessGameProcessor(this.initGameProcessor)
        }
    }

    def setPlayingGameState() : Unit = {
        this.setWait(this.WAIT)
        //super.setPlayingGameState();
        this.setGameSpecificPaintableP(new Paintable {
                val specialAnimation : SpecialAnimation = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance()

                override def paint(graphics : Graphics) : Unit = {
                    this.specialAnimation.paintXY(graphics, 0, 0)
                }

                override def paintThreed(graphics : Graphics) : Unit = {
                    this.specialAnimation.paintThreedXYZ(graphics, 0, 0, 0)
                }

            })
    }

    override def open() : Unit = {
        super.open()
        this.specialAnimation.open()
    }

    override def close() : Unit = {
        super.close()
        this.specialAnimation.close()
    }

    override def initSpecialPaint() : Unit = {
        super.initSpecialPaint()
        GameNotificationEventHandler.getInstance().enabled = false
        this.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance())
    }

    override def mediaInit() : Unit = {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit")
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance())
    }

    //Don't Auto Hide instead update the list
    override def updateTouch() : Unit = {
        var gameInfo : GameInfo = this.gameLayerManager.getGameInfo()
    }

    override def initConfigurable(abeClientInformation : AbeClientInformationInterface) : Unit = this.synchronized {
        try {
            val progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance()
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                super.initConfigurable(abeClientInformation)
                //GroupLayerManagerListener.getInstance().init(SIZE);
                AllBinaryVibration.init()
                super.initConfigurablePortion(this.portion)
                ChangedGameFeatureListener.getInstance().setChanged(false)
                if (!this.isRunning()) {
                    return
                }
            } else {
                progressCanvas.addNormalPortion(4, "Skipping Configurable")
            }
        } catch {
            case e : Exception =&gt; {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e)
            }
        }
    }

    override def threadInit() : Unit = {
        try {
            //this.logUtil.putF(this.commonStrings.START, this, "threadInit");
            val portion : Int = 60
            super.initApp(this.abeClientInformation)
            if (!this.isRunning()) {
                return
            }
            if (!this.isInitialized()) {
                if (!this.isRunning()) {
                    return
                }
                var progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance()
                progressCanvas.addNormalPortion(this.portion, "Main Processors")
                this.setWait(this.WAIT)
                this.loadState()
                var list : BasicArrayList = new BasicArrayListD()
                var features : Features = Features.getInstance()
                var gameFeatureFactory : GameFeatureFactory = GameFeatureFactory.getInstance()
                if (features.isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    list.add(new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer())
                }
                if (features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)) {
                    //list.add(new GDGameInputProcessor());
                    list.add(new OptimizedGameInputLayerProcessorForCollidableLayer())
                }
                //}
                if (features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add(new OptimizedTickableLayerProcessor())
                }
                this.gameLayerManager.setLayerProcessorList(list)
                progressCanvas.addNormalPortion(this.portion, "Initializing Game")
            }
            this.addPlayerGameInput(this.gdGameInputProcessor.getPlayerGameInput())
            this.buildGame(false)
</xsl:text>
<xsl:if test="$layoutIndex = 0"><xsl:text>            FullScreenUtil.getInstance().initOnRun(this, this.getCustomCommandListener())
</xsl:text></xsl:if>
<xsl:text>        } catch {
            case e : Exception =&gt; {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e)
            }
        }
    }

    def buildGame(isProgress : Boolean) : Unit = {
        //this.logUtil.putF(this.commonStrings.START, this, "buildGame");
        this.specialAnimation = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance(this, this.gameLayerManager)
        this.setPlayingGameState()
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel())
        val progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance()
        var portion : Int = 30
        if (isProgress &amp;&amp; this.isMainCanvas()) {
            progressCanvas.start()
            this.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            //progressCanvas.waitUntilDisplayed();
            portion = 4
        }
        //this.cleanupGame();
        PrimaryPlayerQueueFactory.getInstance().clear()
        SecondaryPlayerQueueFactory.getInstance().clear()
        if (!this.isRunning()) {
            return
        }
        //Some games update intermission here
        progressCanvas.addNormalPortion(this.portion, "Building Game Level")
        val layerManager : AllBinaryGameLayerManager = this.getLayerManager()
        new GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder(layerManager).build()
        progressCanvas.addNormalPortion(this.portion, "Set Background")
        //DestroyedEventHandler.getInstance().addListener((EventListenerInterface) playerLayer);
        if (!this.isRunning()) {
            return
        }
        //this.gameLayerManager.append(new PlayerGameInputGameLayer(0));
        progressCanvas.addNormalPortion(this.portion, "Ending Custom Build")
        if (this.gameLayerManager.getGameInfo().getGameType() ne GameTypeFactory.getInstance().BOT) {
        }
        super.buildGame(this.portion)
        this.getStartIntermissionInterface().setEnabled(true)
        this.getEndLevelIntermissionInterface().setEnabled(false)
        // democanvas
        this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE)
    }

    override def setGameState(gameState : GameState) : Unit = {
        super.setGameState(gameState)
        var intermissionFactory : IntermissionFactory = IntermissionFactory.getInstance()
        if (this.getGameState() eq this.gameStateFactory.PLAYING_GAME_STATE) {
            this.setMainStateProcessor(this.getProcessGameProcessor())
        } else if (((this.getGameState() eq intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE) || (this.getGameState() eq intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE)) || (this.getGameState() eq intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)) {
        } else {
            // Game plays in non intermission and after death
            this.setMainStateProcessor(this.getProcessGameProcessor())
        }
    }

    //private final String DRAW = "draw";
    override def draw(graphics : Graphics) : Unit = {
        //}
        this.clear(graphics)
        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor())
        //graphics.drawString(soundQueue, 0, halfHeight + 15, 0);
        this.tileLayerPaintable.paint(graphics)
        this.gameLayerManager.paint(graphics, 0, 0)
        this.nonBotPaintable.paint(graphics)
        this.gameSpecificPaintable.paint(graphics)
        //this.paintable.paint(graphics);
        this.touchPaintable.paint(graphics)
        this.screenCapture.saveFrame()
        this.getTouchPaintableP().paint(graphics)
    }

    override def processGame() : Unit = {
        if (this.playerTimeDelayHelper.isTimeTNT()) {
            if (this.features.isFeature(this.soundGameFeature)) {
            }
        }
        super.processGame()
        //soundQueue = this.primaryPlayerQueue.toString();
        this.gamePerformanceInitUpdatePaintable.update()
    }

    override def processPlayingGame() : Unit = {
        this.gdNodeStatsFactory.reset()
        this.musicManager.process()
        this.gdGameInputProcessor.process(this.gameLayerManager, this.specialAnimation)
        super.processPlayingGame()
        this.specialAnimation.process()
        this.gdNodeStatsFactory.log(this.stringBuilder, this)
    }

    override def nextSong(nextSongSound : Sound, leftVolume : Int, rightVolume : Int) : Unit = {
        this.musicManager.nextSong(nextSongSound, leftVolume, rightVolume)
    }

    override def endGameThread() : Unit = {
        super.endGameThread()
        this.musicManager.stop()
    }

    override def addCommands() : Unit = {
        val gdGameCommandFactory : GDGameCommandFactory = GDGameCommandFactory.getInstance()
        val gameCommandsFactory : GameCommandsFactory = GameCommandsFactory.getInstance()
        val myCommandsFactory : MyCommandsFactory = MyCommandsFactory.getInstance()
        if (DebugFactory.getInstance() ne NoDebug.getInstance()) {
            this.addCommand(gameCommandsFactory.START_TRACE)
        }
        this.addCommand(gameCommandsFactory.RESTART_COMMAND)
        this.addCommand(myCommandsFactory.PAUSE_COMMAND)
        this.addCommand(gameCommandsFactory.QUIT_COMMAND)
</xsl:text>
<xsl:for-each select="../layouts[contains(name, 'in_game_options')]"><xsl:text>        this.addCommand(gdGameCommandFactory.</xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT);
</xsl:text></xsl:for-each>
<xsl:text>    }

    override def handleRawKey(keyCode : Int, deviceId : Int, repeated : Boolean) : Unit = {
    }

    override def addKeyInputListener(playerGameInput : PlayerGameInput) : Unit = {
        super.addKeyInputListener(playerGameInput)
        this.downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
        this.upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
    }

    //Do not remove on build for this layout
</xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>    override def removeAllGameKeyInputListenersOnBuild() : Unit = {
    }
</xsl:text></xsl:if>
<xsl:text>
    override def removeKeyInputListener(playerGameInput : PlayerGameInput) : Unit = {
        super.removeKeyInputListener(playerGameInput)
        this.downKeyEventHandler.removeListener(playerGameInput)
        this.upKeyEventHandler.removeListener(playerGameInput)
    }

    override def setRunning(running : Boolean) : Unit = {
        super.setRunning(running)
        try {
            val features : Features = Features.getInstance()
            //If game thread is not actually running
            if ((features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL) || J2MEUtil.isHTML()) &amp;&amp; !running) {
                val currentDisplayableFactory : CurrentDisplayableFactory = CurrentDisplayableFactory.getInstance()
                currentDisplayableFactory.clearRunnable()
                this.end()
            }
        } catch {
            case e : Exception =&gt; {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, SET_RUNNING, e)
            }
        }
    }

    //Special end2 case for GDevelop
    override def end2() : Unit = {
    }

    //Special end case for GDevelop
    override def end() : Unit = {
        try {
            super.end()
            this.musicManager.stop()
            this.cleanupManager()
            this.specialAnimation.reset()
            //GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance().clear();
            GDGameGlobals.getInstance().reset()
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.END)
        } catch {
            case e : Exception =&gt; {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END, e)
            }
        }
    }

}

object GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas {
    export CombatGameCanvas.{*}
}


</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
