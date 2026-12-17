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

[<JavaTypeName("org.allbinary.game.canvas.GDGameStartCanvas")>]
[<AllowNullLiteral>]
type GDGameStartCanvas =
    inherit DemoCanvas
    [<DefaultValue(false)>] val mutable WAIT : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameStartCanvas.jclinitDone then
            GDGameStartCanvas.jclinitDone <- true
            GDGameStartCanvas.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDGameStartCanvas() : unit =
        this.WAIT <- ((GameSpeed.getInstance().getDelay() * 3) >>> 1)
        ()
    
    new (abeClientInformation: AbeClientInformationInterface, commandListener: CommandListener) as this =
        { inherit DemoCanvas(abeClientInformation, commandListener, (new BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo.getInstance())), NullPaintable.getInstance(), NullInitUpdatePaintable.getInstance(), (new GDGameStaticInitializerFactory()), false) }
        then JR.javaConstructor(this, typeof<GDGameStartCanvas>, fun () ->
            this.jfields_GDGameStartCanvas()
            this.jctor1(abeClientInformation, commandListener)
            ())
    member this.jctor1(abeClientInformation: AbeClientInformationInterface, commandListener: CommandListener) : unit =
        ()
        this.setWait(this.WAIT)
        ignore (GD0SpecialAnimation.getInstance(this, AllBinaryGameLayerManager.getNullInstance()))
        ()
    
    override this.initPostPaint() : unit =
        this.setBasicGameDemoPaintable((new GDGameMenuPaintable((new FormPaintable(this.getMenuForm())))))
        this.setSpecialAnimationInterface(GD0SpecialAnimation.getInstance())
        this.setDefaultPaintableInterface(ColorFillPaintableFactory.getInstance_jstatic().getInstance(BasicColorFactory.getInstance().RED, false))
        ()
    
    override this.getNextRandom() : int =
        PreLogUtil.put("******************Demo Next Random Is Always 1", this, "getNextRandom")
        1
    
    override this.createGameLayerManager(randomValue: int) : AllBinaryGameLayerManager =
        let mutable gameInfo : GameInfo = (new GameInfo(GameTypeFactory.getInstance().BOT, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, GDGameLayerManager.MAX_LEVEL, randomValue))
        let mutable basicColorFactory : BasicColorFactory = BasicColorFactory.getInstance()
        (new GDGameLayerManager(basicColorFactory.NULL_COLOR, basicColorFactory.NULL_COLOR, gameInfo))
    
    override this.createRunnable(randomValue: int) : GameCanvasRunnableInterface =
        (new GDGameGameCanvas(this.abeClientInformation, NullCommandListener.NULL_COMMAND_LISTENER, this.createGameLayerManager(this.getNextRandom())))


