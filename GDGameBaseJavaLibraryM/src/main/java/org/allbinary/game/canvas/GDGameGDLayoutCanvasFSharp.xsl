<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">FSharp desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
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
 *)

[&lt;JavaTypeName("org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas")&gt;]
[&lt;AllowNullLiteral&gt;]
type GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas =
    inherit CombatGameCanvas
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorUtil
    [&lt;DefaultValue(false)&gt;] val mutable smallBasicColorCacheFactory : SmallBasicColorCacheFactory
    [&lt;DefaultValue(false)&gt;] val mutable imageCache : ImageCache
    [&lt;DefaultValue(false)&gt;] val mutable GD_LAYOUT_COLOR : string
    [&lt;DefaultValue(false)&gt;] val mutable WAIT : int
    [&lt;DefaultValue(false)&gt;] val mutable portion : int
    [&lt;DefaultValue(false)&gt;] val mutable gdResources : GDResources
    [&lt;DefaultValue(false)&gt;] val mutable gdNodeStatsFactory : BaseGDNodeStats
    [&lt;DefaultValue(false)&gt;] val mutable stringBuilder : StringMaker
    [&lt;DefaultValue(false)&gt;] val mutable specialAnimation : SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable tileLayerPaintable : PaintableInterface
    [&lt;DefaultValue(false)&gt;] val mutable gdGameInputProcessor : GDGameInputProcessor
    [&lt;DefaultValue(false)&gt;] val mutable downKeyEventHandler : DownKeyEventHandler
    [&lt;DefaultValue(false)&gt;] val mutable upKeyEventHandler : UpKeyEventHandler
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable musicManager : MusicManager
    [&lt;DefaultValue(false)&gt;] val mutable abeClientInformation : AbeClientInformationInterface
    [&lt;DefaultValue(false)&gt;] val mutable initGameProcessor : InitGameProcessor
    [&lt;DefaultValue(false)&gt;] val mutable gamePerformanceInitUpdatePaintable : InitUpdatePaintable
    [&lt;DefaultValue(false)&gt;] val mutable gyroOrientationSensor : AllBinaryOrientationSensor
    [&lt;DefaultValue(false)&gt;] val mutable accelerometerOrientationSensor : AllBinaryOrientationSensor
    [&lt;DefaultValue(false)&gt;] val mutable playerTimeDelayHelper : TimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable primaryPlayerQueue : PlayerQueue
    [&lt;DefaultValue(false)&gt;] val mutable secondaryPlayerQueue : PlayerQueue
    [&lt;DefaultValue(false)&gt;] val mutable features : Features
    [&lt;DefaultValue(false)&gt;] val mutable soundGameFeature : GameFeature
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.jclinitDone then
            GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.jclinitDone &lt;- true
            GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas() : unit =
        this.basicColorUtil &lt;- BasicColorUtil.getInstance()
        this.smallBasicColorCacheFactory &lt;- SmallBasicColorCacheFactory.getInstance()
        this.imageCache &lt;- ImageCacheFactory.getInstance()
        this.GD_LAYOUT_COLOR &lt;- "GDLayout</xsl:text><xsl:value-of select="position()"/><xsl:text>Color"
        this.WAIT &lt;- GameSpeed.getInstance().getDelay()
        this.portion &lt;- 4
        this.gdResources &lt;- GDResources.getInstance()
        this.gdNodeStatsFactory &lt;- GDNodeStatsFactory.getInstance()
        this.stringBuilder &lt;- (new StringMaker())
        this.specialAnimation &lt;- SpecialAnimation.getInstance()
        this.tileLayerPaintable &lt;- NullPaintable.getInstance()
        this.gdGameInputProcessor &lt;- (new GDGameInputProcessor())
        this.downKeyEventHandler &lt;- DownKeyEventHandler.getInstance()
        this.upKeyEventHandler &lt;- UpKeyEventHandler.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.initGameProcessor &lt;- (new InitGameProcessor(this))
        this.gamePerformanceInitUpdatePaintable &lt;- (new GamePerformanceInitUpdatePaintable())
        this.gyroOrientationSensor &lt;- GyroSensorFactory.getInstance()
        this.accelerometerOrientationSensor &lt;- AccelerometerSensorFactory.getInstance()
        this.playerTimeDelayHelper &lt;- (new TimeDelayHelper(2000))
        this.primaryPlayerQueue &lt;- PrimaryPlayerQueueFactory.getInstance()
        this.secondaryPlayerQueue &lt;- SecondaryPlayerQueueFactory.getInstance()
        this.features &lt;- Features.getInstance()
        this.soundGameFeature &lt;- GameFeatureFactory.getInstance().SOUND
        ()
    
    new (abeClientInformation: AbeClientInformationInterface, commandListener: CommandListener, allBinaryGameLayerManager: AllBinaryGameLayerManager) as this =
        { inherit CombatGameCanvas(commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), (new GDGameStaticInitializerFactory()), false) }
        then JR.javaConstructor(this, typeof&lt;GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas&gt;, fun () -&gt;
            this.jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas()
            this.jctor1(abeClientInformation, commandListener, allBinaryGameLayerManager)
            ())
    member this.jctor1(abeClientInformation: AbeClientInformationInterface, commandListener: CommandListener, allBinaryGameLayerManager: AllBinaryGameLayerManager) : unit =
        ()
</xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>        this.imageCache.initProgress()
        let mutable resourceStringArray : string[] = this.gdResources.resourceStringArray
        this.gdResources.currentLayoutRequiredTotal &lt;- resourceStringArray.Length
</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>        this.gdResources.currentLayoutRequiredTotal &lt;- 0
</xsl:text></xsl:if>
<xsl:text>        this.abeClientInformation &lt;- abeClientInformation
        this.musicManager &lt;- MusicManagerFactory.createMusicManager(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.getInstance().soundList)
        this.cleanupGame()
        LayerManagerEventHandler.getInstance().addListener(GroupLayerManagerListener.getInstance())
        let mutable backgroundBasicColor : BasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, </xsl:text><xsl:choose>
    <xsl:when test="events/events/events/actions[type/value = 'SceneBackground']">
        <xsl:for-each select="(events/events/events/actions[type/value = 'SceneBackground'])[1]/parameters">
            <xsl:value-of select="translate(translate(text(), '\&quot;', ''), ';', ',')"/>
        </xsl:for-each>
    </xsl:when>
    <xsl:otherwise><xsl:value-of select="concat(r, ', ', v, ', ', b)"/></xsl:otherwise>
</xsl:choose><xsl:text>))
        let mutable foregroundBasicColor : BasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, (255 - int (int (backgroundBasicColor.red))), (255 - int (int (backgroundBasicColor.green))), (255 - int (int (backgroundBasicColor.blue)))))
        this.gameLayerManager.setBackgroundBasicColor(backgroundBasicColor)
        this.gameLayerManager.setForegroundBasicColor(foregroundBasicColor)
        ()
    
    override this.getInGameMenuBehavior() : BaseMenuBehavior =
        BaseMenuBehavior.getInstance()
    
    override this.setProcessGameProcessorInit() : unit =
        if ProgressCanvasFactory.getInstance().isInGame() then
            this.setProcessGameProcessor((new GameProcessor(this)))
            if (JR.same(this.getMainStateProcessor(), this.initGameProcessor)) then
                if (JR.same(this.getGameState(), this.gameStateFactory.PLAYING_GAME_STATE)) then
                    this.setMainStateProcessor(this.getProcessGameProcessor())
        else
            this.setProcessGameProcessor(this.initGameProcessor)
    
    abstract setPlayingGameState : unit -&gt; unit
    default this.setPlayingGameState() : unit =
        this.setWait(this.WAIT)
        this.setGameSpecificPaintableP((new GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_jAnon1(this)))
        ()
    
    override this.open_() : unit =
        base.open_()
        this.specialAnimation.open_()
        ()
    
    override this.close() : unit =
        base.close()
        this.specialAnimation.close()
        ()
    
    override this.initSpecialPaint() : unit =
        base.initSpecialPaint()
        GameNotificationEventHandler.getInstance().enabled &lt;- false
        this.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance())
        ()
    
    override this.mediaInit() : unit =
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit")
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance())
        ()
    
    override this.updateTouch() : unit =
        let mutable gameInfo : GameInfo = this.gameLayerManager.getGameInfo()
        ()
    
    override this.initConfigurable(abeClientInformation: AbeClientInformationInterface) : unit =
        let mutable jflow = 0
        try
            let mutable progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance()
            if ChangedGameFeatureListener.getInstance().isChanged() then
                base.initConfigurable(abeClientInformation)
                AllBinaryVibration.init()
                base.initConfigurablePortion(this.portion)
                ChangedGameFeatureListener.getInstance().setChanged(false)
                if not (this.isRunning()) then
                    jflow &lt;- 1
            else
                progressCanvas.addNormalPortion(4, "Skipping Configurable")
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e)
            | _ -&gt; reraise ()
    
    override this.threadInit() : unit =
        let mutable jflow = 0
        try
            let mutable portion : int = 60
            base.initApp(this.abeClientInformation)
            if not (this.isRunning()) then
                jflow &lt;- 1
            if jflow = 0 then
                if not (this.isInitialized()) then
                    if not (this.isRunning()) then
                        jflow &lt;- 1
                    if jflow = 0 then
                        let mutable progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance()
                        progressCanvas.addNormalPortion(this.portion, "Main Processors")
                        this.setWait(this.WAIT)
                        this.loadState()
                        let mutable list_ : BasicArrayList = (new BasicArrayListD())
                        let mutable features : Features = Features.getInstance()
                        let mutable gameFeatureFactory : GameFeatureFactory = GameFeatureFactory.getInstance()
                        if features.isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR) then
                            ignore (list_.add((new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer())))
                        if features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR) then
                            ignore (list_.add((new OptimizedGameInputLayerProcessorForCollidableLayer())))
                        if features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR) then
                            ignore (list_.add((new OptimizedTickableLayerProcessor())))
                        this.gameLayerManager.setLayerProcessorList(list_)
                        progressCanvas.addNormalPortion(this.portion, "Initializing Game")
                if jflow = 0 then
                    this.addPlayerGameInput(this.gdGameInputProcessor.getPlayerGameInput())
                    this.buildGame(false)
</xsl:text>
<xsl:if test="$layoutIndex = 0"><xsl:text>                    FullScreenUtil.getInstance().initOnRun(this, this.getCustomCommandListener())
</xsl:text></xsl:if>
<xsl:text>        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e)
            | _ -&gt; reraise ()
    
    abstract buildGame : isProgress: bool -&gt; unit
    default this.buildGame(isProgress: bool) : unit =
        let mutable jflow = 0
        this.specialAnimation &lt;- GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance(this, this.gameLayerManager)
        this.setPlayingGameState()
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel())
        let mutable progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance()
        let mutable portion : int = 30
        if isProgress &amp;&amp; this.isMainCanvas() then
            progressCanvas.start()
            this.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            portion &lt;- 4
        PrimaryPlayerQueueFactory.getInstance().clear()
        SecondaryPlayerQueueFactory.getInstance().clear()
        if not (this.isRunning()) then
            jflow &lt;- 1
        if jflow = 0 then
            progressCanvas.addNormalPortion(this.portion, "Building Game Level")
            let mutable layerManager : AllBinaryGameLayerManager = this.getLayerManager()
            (new GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder(layerManager)).build()
            progressCanvas.addNormalPortion(this.portion, "Set Background")
            if not (this.isRunning()) then
                jflow &lt;- 1
            if jflow = 0 then
                progressCanvas.addNormalPortion(this.portion, "Ending Custom Build")
                if not (JR.same(this.gameLayerManager.getGameInfo().getGameType(), GameTypeFactory.getInstance().BOT)) then
                    ()
                base.buildGame(this.portion)
                this.getStartIntermissionInterface().setEnabled(true)
                this.getEndLevelIntermissionInterface().setEnabled(false)
                this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE)
        ()
    
    override this.setGameState(gameState: GameState) : unit =
        base.setGameState(gameState)
        let mutable intermissionFactory : IntermissionFactory = IntermissionFactory.getInstance()
        if (JR.same(this.getGameState(), this.gameStateFactory.PLAYING_GAME_STATE)) then
            this.setMainStateProcessor(this.getProcessGameProcessor())
        elif (((JR.same(this.getGameState(), intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE))) || ((JR.same(this.getGameState(), intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE)))) || ((JR.same(this.getGameState(), intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE))) then
            ()
        else
            this.setMainStateProcessor(this.getProcessGameProcessor())
    
    override this.draw(graphics: Graphics) : unit =
        this.clear(graphics)
        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor())
        ignore (this.tileLayerPaintable.paint(graphics))
        this.gameLayerManager.paint(graphics, 0, 0)
        ignore (this.nonBotPaintable.paint(graphics))
        ignore (this.gameSpecificPaintable.paint(graphics))
        ignore (this.touchPaintable.paint(graphics))
        this.screenCapture.saveFrame()
        ignore (this.getTouchPaintableP().paint(graphics))
        ()
    
    override this.processGame() : unit =
        if this.playerTimeDelayHelper.isTimeTNT() then
            if this.features.isFeature(this.soundGameFeature) then
                ()
        base.processGame()
        ignore (this.gamePerformanceInitUpdatePaintable.update())
        ()
    
    override this.processPlayingGame() : unit =
        this.gdNodeStatsFactory.reset()
        ignore (this.musicManager.process_())
        this.gdGameInputProcessor.process_(this.gameLayerManager, this.specialAnimation)
        base.processPlayingGame()
        ignore (this.specialAnimation.process_())
        this.gdNodeStatsFactory.log(this.stringBuilder, this)
        ()
    
    override this.nextSong(nextSongSound: Sound, leftVolume: int, rightVolume: int) : unit =
        this.musicManager.nextSong(nextSongSound, leftVolume, rightVolume)
        ()
    
    override this.endGameThread() : unit =
        base.endGameThread()
        this.musicManager.stop()
        ()
    
    override this.addCommands() : unit =
        let mutable gdGameCommandFactory : GDGameCommandFactory = GDGameCommandFactory.getInstance()
        let mutable gameCommandsFactory : GameCommandsFactory = GameCommandsFactory.getInstance()
        let mutable myCommandsFactory : MyCommandsFactory = MyCommandsFactory.getInstance()
        if DebugFactory.getInstance() &lt;&gt; NoDebug.getInstance() then
            this.addCommand(gameCommandsFactory.START_TRACE)
        this.addCommand(gameCommandsFactory.RESTART_COMMAND)
        this.addCommand(myCommandsFactory.PAUSE_COMMAND)
        this.addCommand(gameCommandsFactory.QUIT_COMMAND)
</xsl:text>
<xsl:for-each select="../layouts[contains(name, 'in_game_options')]"><xsl:text>        this.addCommand(gdGameCommandFactory.</xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT);
</xsl:text></xsl:for-each>
<xsl:text>        ()
    
    override this.handleRawKey(keyCode: int, deviceId: int, repeated: bool) : unit =
        ()
    
    override this.addKeyInputListener(playerGameInput: PlayerGameInput) : unit =
        base.addKeyInputListener(playerGameInput)
        this.downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
        this.upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
        ()
    
</xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>    override this.removeAllGameKeyInputListenersOnBuild() : unit =
        ()
</xsl:text></xsl:if>
<xsl:text>    
    override this.removeKeyInputListener(playerGameInput: PlayerGameInput) : unit =
        base.removeKeyInputListener(playerGameInput)
        this.downKeyEventHandler.removeListener(playerGameInput)
        this.upKeyEventHandler.removeListener(playerGameInput)
        ()
    
    override this.setRunning(running: bool) : unit =
        base.setRunning(running)
        try
            let mutable features : Features = Features.getInstance()
            if (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL) || J2MEUtil.isHTML()) &amp;&amp; (not (running)) then
                let mutable currentDisplayableFactory : CurrentDisplayableFactory = CurrentDisplayableFactory.getInstance()
                currentDisplayableFactory.clearRunnable()
                this.end_()
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.SET_RUNNING, e)
            | _ -&gt; reraise ()
    
    override this.end2() : unit =
        ()
    
    override this.end_() : unit =
        try
            base.end_()
            this.musicManager.stop()
            this.cleanupManager()
            this.specialAnimation.reset()
            GDGameGlobals.getInstance().reset()
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.END)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END, e)
            | _ -&gt; reraise ()


[&lt;AllowNullLiteral&gt;]
type GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_jAnon1 =
    inherit Paintable
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas
    [&lt;DefaultValue(false)&gt;] val mutable specialAnimation : SpecialAnimation
    new (jouter: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas) as this =
        { inherit Paintable() }
        then
            this.jouter &lt;- jouter
            this.specialAnimation &lt;- GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance()
            ()
    override this.paint(graphics: Graphics) : unit =
        this.specialAnimation.paintXY(graphics, 0, 0)
        ()
    override this.paintThreed(graphics: Graphics) : unit =
        this.specialAnimation.paintThreedXYZ(graphics, 0, 0, 0)
        ()


</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
