namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
[<JavaTypeName("GDGameDesktopMIDlet")>]
type GDGameDesktopMIDlet =
    inherit GDGameMIDlet
    [<DefaultValue(false)>] val mutable DEVICE_ID : int
    [<DefaultValue(false)>] val mutable motionRecognizer : AllMotionRecognizer
    [<DefaultValue(false)>] val mutable dragged : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameDesktopMIDlet.jclinitDone then
            GDGameDesktopMIDlet.jclinitDone <- true
            GDGameDesktopMIDlet.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDGameDesktopMIDlet() : unit =
        this.DEVICE_ID <- 0
        this.motionRecognizer <- (new AllMotionRecognizer())
        this.dragged <- false
        ()
    
    new () as this =
        { inherit GDGameMIDlet(GDGameClientInformationInterfaceFactory.getFactoryInstance()) }
        then JR.javaConstructor(this, typeof<GDGameDesktopMIDlet>, fun () ->
            this.jfields_GDGameDesktopMIDlet()
            this.jctor1())
    member this.jctor1() : unit =
        ()
        GDGameSoftwareInfo.setTempClientInformation(GDGameClientInformationInterfaceFactory.getFactoryInstance().getInstance())
        let mutable motionGesturesHandler : BasicMotionGesturesHandler = this.motionRecognizer.getMotionGestureRecognizer().getMotionGesturesHandler()
        motionGesturesHandler.addListenerInterface((new GameMotionGestureListener(MotionGestureReceiveInterfaceFactory.getInstance())))
        motionGesturesHandler.addListenerInterface((new GDGameMotionGestureListener()))
        ignore ((new DefaultGameInitializationListener()))
        ()
    
    override this.init() : unit =
        try
            let mutable logUtil : LogUtil = LogUtil.getInstance()
            logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT)
            ResourceUtil.getInstance().setClassLoader(ClassLoader.getSystemClassLoader())
            let mutable features : Features = Features.getInstance()
            let mutable gameFeatureFactory : GameFeatureFactory = GameFeatureFactory.getInstance()
            let mutable inputFeatureFactory : InputFeatureFactory = InputFeatureFactory.getInstance()
            let mutable graphicsFeatureFactory : GraphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
            let mutable sensorFeatureFactory : SensorFeatureFactory = SensorFeatureFactory.getInstance()
            features.removeDefault(sensorFeatureFactory.ORIENTATION_SENSORS)
            features.addDefault(sensorFeatureFactory.NO_ORIENTATION)
            features.addDefault(graphicsFeatureFactory.IMAGE_GRAPHICS)
            features.addDefault(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
            features.addDefault(gameFeatureFactory.HEALTH_BARS)
            features.addDefault(gameFeatureFactory.DAMAGE_FLOATERS)
            features.addDefault(gameFeatureFactory.DROPPED_ITEMS)
            features.addDefault(gameFeatureFactory.SOUND)
            features.addDefault(inputFeatureFactory.MULTI_KEY_PRESS)
            features.addDefault(inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES)
            let mutable gameConfigurationCentral : GameConfigurationCentral = GameConfigurationCentral.getInstance()
            let mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
            gameConfigurationCentral.VIBRATION.setDefaultValue(smallIntegerSingletonFactory.getAt(0))
            gameConfigurationCentral.VIBRATION.setDefault()
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefaultValue(smallIntegerSingletonFactory.getAt(4))
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefault()
            gameConfigurationCentral.SPEED.setDefaultValue(smallIntegerSingletonFactory.getAt(9))
            gameConfigurationCentral.SPEED.setDefault()
            gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefaultValue(smallIntegerSingletonFactory.getAt(0))
            gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefault()
            gameConfigurationCentral.SCALE.setDefaultValue(smallIntegerSingletonFactory.getAt(3))
            gameConfigurationCentral.SCALE.setDefault()
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -> reraise ()
    
    override this.stopAll() : unit =
        try
            (new Sounds(EarlySoundsFactory.getInstance())).stopAll()
            (new Sounds(GDGameSoundsFactory.getInstance())).stopAll()
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "stopAll", e)
            | _ -> reraise ()
    
    override this.mouseClicked(x: int, y: int, button: int) : unit =
        ()
    
    override this.mousePressed(x: int, y: int, button: int) : unit =
        try
            this.motionRecognizer.processStartMotionEvent(x, y, this.DEVICE_ID, button)
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "mousePressed", e)
            | _ -> reraise ()
    
    override this.mouseReleased(x: int, y: int, button: int) : unit =
        try
            this.dragged <- false
            this.motionRecognizer.processEndMotionEvent(x, y, this.DEVICE_ID, button)
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseReleased", e)
            | _ -> reraise ()
    
    
    
    override this.mouseMoved(x: int, y: int, button: int) : unit =
        try
            if this.dragged then
                this.motionRecognizer.processDraggedMotionEvent(x, y, this.DEVICE_ID, button)
            else
                this.motionRecognizer.processMovedMotionEvent(x, y, this.DEVICE_ID, button)
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e)
            | _ -> reraise ()
    
    override this.mouseDragged(x: int, y: int, button: int) : unit =
        try
            this.dragged <- true
            this.motionRecognizer.processDraggedMotionEvent(x, y, this.DEVICE_ID, button)
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseDragged", e)
            | _ -> reraise ()
    
    override this.mouseWheelMoved(x: int, y: int, button: int) : unit =
        try
            this.motionRecognizer.processScrolledMotionEvent(x, y, this.DEVICE_ID, button)
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseWheelMoved", e)
            | _ -> reraise ()
    interface MidletJOGLInterface with
        member this.initView() : unit = this.initView()
