namespace rec AllBinary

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

[<JavaTypeName("org.allbinary.game.canvas.GDGameGameCanvas")>]
[<AllowNullLiteral>]
type GDGameGameCanvas =
    inherit AllBinaryGameCanvas
    [<DefaultValue(false)>] val mutable WAIT : int
    [<DefaultValue(false)>] val mutable portion : int
    [<DefaultValue(false)>] val mutable abeClientInformation : AbeClientInformationInterface
    [<DefaultValue(false)>] val mutable gamePerformanceInitUpdatePaintable : GamePerformanceInitUpdatePaintable
    [<DefaultValue(false)>] val mutable gyroOrientationSensor : AllBinaryOrientationSensor
    [<DefaultValue(false)>] val mutable accelerometerOrientationSensor : AllBinaryOrientationSensor
    [<DefaultValue(false)>] val mutable playerTimeDelayHelper : TimeDelayHelper
    [<DefaultValue(false)>] val mutable primaryPlayerQueue : PlayerQueue
    [<DefaultValue(false)>] val mutable secondaryPlayerQueue : PlayerQueue
    [<DefaultValue(false)>] val mutable features : Features
    [<DefaultValue(false)>] val mutable soundGameFeature : GameFeature
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameGameCanvas.jclinitDone then
            GDGameGameCanvas.jclinitDone <- true
            GDGameGameCanvas.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDGameGameCanvas() : unit =
        this.WAIT <- GameSpeed.getInstance().getDelay()
        this.portion <- 4
        this.gamePerformanceInitUpdatePaintable <- (new GamePerformanceInitUpdatePaintable())
        this.gyroOrientationSensor <- GyroSensorFactory.getInstance()
        this.accelerometerOrientationSensor <- AccelerometerSensorFactory.getInstance()
        this.playerTimeDelayHelper <- (new TimeDelayHelper(2000))
        this.primaryPlayerQueue <- PrimaryPlayerQueueFactory.getInstance()
        this.secondaryPlayerQueue <- SecondaryPlayerQueueFactory.getInstance()
        this.features <- Features.getInstance()
        this.soundGameFeature <- GameFeatureFactory.getInstance().SOUND
        ()
    
    new (abeClientInformation: AbeClientInformationInterface, commandListener: CommandListener, allBinaryGameLayerManager: AllBinaryGameLayerManager) as this =
        { inherit AllBinaryGameCanvas(commandListener, allBinaryGameLayerManager, (new BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo.getInstance())), (new GDGameStaticInitializerFactory()), false) }
        then JR.javaConstructor(this, typeof<GDGameGameCanvas>, fun () ->
            this.jfields_GDGameGameCanvas()
            this.jctor1(abeClientInformation, commandListener, allBinaryGameLayerManager)
            ())
    member this.jctor1(abeClientInformation: AbeClientInformationInterface, commandListener: CommandListener, allBinaryGameLayerManager: AllBinaryGameLayerManager) : unit =
        ()
        this.abeClientInformation <- abeClientInformation
        ()
    
    override this.initSpecialPaint() : unit =
        base.initSpecialPaint()
        () (* Java local class GDStartIntermissionPaintable is not converted *)
        this.setStartIntermissionPaintable((new GDStartIntermissionPaintable(this)))
        ()
    
    override this.mediaInit() : unit =
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit")
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance())
        ()
    
    override this.updateTouch() : unit =
        let mutable gameInfo : GameInfo = this.gameLayerManager.getGameInfo()
        if not (JR.same(gameInfo.getGameType(), GameTypeFactory.getInstance().BOT)) then
            let mutable nextTouchInputFactory : BaseTouchInput = GDGameTouchButtonsBuilder.getInstance(this.getSensorGameUpdateProcessor())
            if Features.getInstance().isFeature(TouchFeatureFactory.getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS) then
                if (gameInfo.getCurrentLevel() - this.getStartLevel()) >= 1 then
                    nextTouchInputFactory <- GDGameNeededTouchButtonsBuilder.getInstance(this.getSensorGameUpdateProcessor())
            this.updateCurrentTouchInputFactory(nextTouchInputFactory)
    
    override this.initConfigurable(abeClientInformation: AbeClientInformationInterface) : unit =
        let mutable jflow = 0
        try
            let mutable progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance()
            if ChangedGameFeatureListener.getInstance().isChanged() then
                base.initConfigurable(abeClientInformation)
                progressCanvas.addNormalPortion(this.portion, "Group Manager")
                GroupLayerManagerListener.getInstance().init(3)
                AllBinaryVibration.init()
                ChangedGameFeatureListener.getInstance().setChanged(false)
                if not (this.isRunning()) then
                    jflow <- 1
            else
                progressCanvas.addNormalPortion(4, "Skipping Configurable")
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e)
            | _ -> reraise ()
    
    override this.threadInit() : unit =
        let mutable jflow = 0
        try
            let mutable portion : int = 60
            base.initApp(this.abeClientInformation)
            if not (this.isRunning()) then
                jflow <- 1
            if jflow = 0 then
                if not (this.isInitialized()) then
                    if not (this.isRunning()) then
                        jflow <- 1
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
                        if features.isFeature(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR) then
                            ignore (list_.add((new OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer())))
                        if features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR) then
                            ignore (list_.add((new OptimizedTickableLayerProcessor())))
                        this.gameLayerManager.setLayerProcessorList(list_)
                        progressCanvas.addNormalPortion(this.portion, "Initializing Game")
                if jflow = 0 then
                    this.buildGameInit(false)
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e)
            | _ -> reraise ()
    
    override this.buildGameInit(isProgress: bool) : unit =
        let mutable jflow = 0
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel())
        let mutable progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance()
        let mutable portion : int = 30
        if isProgress && this.isMainCanvas() then
            progressCanvas.start()
            this.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            portion <- 4
        PrimaryPlayerQueueFactory.getInstance().clear()
        SecondaryPlayerQueueFactory.getInstance().clear()
        this.gameLayerManager.cleanup()
        if not (this.isRunning()) then
            jflow <- 1
        if jflow = 0 then
            progressCanvas.addNormalPortion(this.portion, "Building Game Level")
            progressCanvas.addNormalPortion(this.portion, "Set Background")
            if not (this.isRunning()) then
                jflow <- 1
            if jflow = 0 then
                ignore (this.gameLayerManager.append((new PlayerGameInputGameLayer(0))))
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
        this.gameLayerManager.paint(graphics, 0, 0)
        ignore (this.nonBotPaintable.paint(graphics))
        ignore (this.gameSpecificPaintable.paint(graphics))
        ignore (this.gamePerformanceInitUpdatePaintable.paint(graphics))
        ignore (this.touchPaintable.paint(graphics))
        this.screenCapture.saveFrame()
        let mutable halfHeight : int = GameTickDisplayInfoSingleton.getInstance().getLastHalfHeight()
        graphics.drawString(this.gyroOrientationSensor.ToString(), 0, ((halfHeight + 30) + 60), 0)
        graphics.drawString(this.accelerometerOrientationSensor.ToString(), 0, ((halfHeight + 30) + 75), 0)
        ignore (this.getTouchPaintableP().paint(graphics))
        ()
    
    override this.processGame() : unit =
        if this.playerTimeDelayHelper.isTimeTNT() then
            if this.features.isFeature(this.soundGameFeature) then
                ()
        base.processGame()
        ignore (this.gamePerformanceInitUpdatePaintable.update())
        ()


[<AllowNullLiteral>]
type GDStartIntermissionPaintable =
    inherit StartIntermissionPaintable
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDStartIntermissionPaintable.jclinitDone then
            GDStartIntermissionPaintable.jclinitDone <- true
            GDStartIntermissionPaintable.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (combatGameCanvas: AllBinaryGameCanvas) as this =
        { inherit StartIntermissionPaintable(combatGameCanvas, ([| StringUtil.getInstance().EMPTY_STRING |] : string[]), BasicColorFactory.getInstance().RED, Font.getDefaultFont()) }
        then
            this.jctor1(combatGameCanvas)
    member this.jctor1(combatGameCanvas: AllBinaryGameCanvas) : unit =
        ()
        this.lineYOffsetArray <- ([| 0 |] : int[])
        ()


