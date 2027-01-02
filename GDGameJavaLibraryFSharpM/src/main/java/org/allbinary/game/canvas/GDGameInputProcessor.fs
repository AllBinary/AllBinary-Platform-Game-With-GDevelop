namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

[<AllowNullLiteral>]
type GDGameInputProcessor =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable gameInputStrings : GameInputStrings
    [<DefaultValue(false)>] val mutable heldLetters : bool[]
    [<DefaultValue(false)>] val mutable currentLetters : ConcurrentLinkedQueue
    [<DefaultValue(false)>] val mutable digitEvents : GameKeyEvent[]
    [<DefaultValue(false)>] val mutable physicalSpace : GameKeyEvent
    [<DefaultValue(false)>] val mutable physicalControl : GameKeyEvent
    [<DefaultValue(false)>] val mutable gameKeyEventList : BasicArrayList
    [<DefaultValue(false)>] val mutable removalGameKeyEventList : BasicArrayList
    [<DefaultValue(false)>] val mutable keyEventList : BasicArrayList
    [<DefaultValue(false)>] val mutable removalKeyEventList : BasicArrayList
    [<DefaultValue(false)>] val mutable playerGameInput : PlayerGameInput
    [<DefaultValue(false)>] static val mutable private jcell_LETTER_SCENES : WeakHashMap
    static member LETTER_SCENES with get() : WeakHashMap = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_LETTER_SCENES) and set (jvalue: WeakHashMap) = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_LETTER_SCENES <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_NO_LETTERS : ConcurrentLinkedQueue
    static member NO_LETTERS with get() : ConcurrentLinkedQueue = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_NO_LETTERS) and set (jvalue: ConcurrentLinkedQueue) = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_NO_LETTERS <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_activeLetters : ConcurrentLinkedQueue
    static member activeLetters with get() : ConcurrentLinkedQueue = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_activeLetters) and set (jvalue: ConcurrentLinkedQueue) = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_activeLetters <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_boundLetters : int
    static member boundLetters with get() : int = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_boundLetters) and set (jvalue: int) = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_boundLetters <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_SPACE : PhysicalKey
    static member SPACE with get() : PhysicalKey = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_SPACE) and set (jvalue: PhysicalKey) = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_SPACE <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_CONTROL : PhysicalKey
    static member CONTROL with get() : PhysicalKey = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_CONTROL) and set (jvalue: PhysicalKey) = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_CONTROL <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_RETURN : PhysicalKey
    static member RETURN with get() : PhysicalKey = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_RETURN) and set (jvalue: PhysicalKey) = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_RETURN <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_DIGITS : PhysicalKey[]
    static member DIGITS with get() : PhysicalKey[] = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_DIGITS) and set (jvalue: PhysicalKey[]) = (GDGameInputProcessor.jclinit(); GDGameInputProcessor.jcell_DIGITS <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameInputProcessor.jclinitDone then GDGameInputProcessor.jclinitRun()
    static member private jclinitRun() : unit =
        GDGameInputProcessor.jclinitDone <- true
        try GDGameInputProcessor.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDGameInputProcessor.jcell_LETTER_SCENES <- (new WeakHashMap())
        GDGameInputProcessor.jcell_NO_LETTERS <- (new ConcurrentLinkedQueue())
        GDGameInputProcessor.jcell_activeLetters <- GDGameInputProcessor.NO_LETTERS
        GDGameInputProcessor.jcell_SPACE <- (new PhysicalKey(32))
        GDGameInputProcessor.jcell_CONTROL <- (new PhysicalKey(17))
        GDGameInputProcessor.jcell_RETURN <- (new PhysicalKey(Canvas.KEY_NUM0))
        GDGameInputProcessor.jcell_DIGITS <- GDGameInputProcessor.createDigitKeys()
        ()
    new () as this =
        GDGameInputProcessor.jclinit()
        {  }
        then
            this.jfields_GDGameInputProcessor()
    member this.jfields_GDGameInputProcessor() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.gameInputStrings <- GameInputStrings.getInstance()
        this.heldLetters <- (Array.zeroCreate<bool> (26))
        this.currentLetters <- GDGameInputProcessor.NO_LETTERS
        this.digitEvents <- this.createDigitEvents()
        this.physicalSpace <- GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.SPACE.code)
        this.physicalControl <- GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.CONTROL.code)
        this.gameKeyEventList <- (new BasicArrayListD())
        this.removalGameKeyEventList <- (new BasicArrayListD())
        this.keyEventList <- (new BasicArrayListD())
        this.removalKeyEventList <- (new BasicArrayListD())
        this.playerGameInput <- (new PlayerInput(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0))
        ()
    
    static member enqueueBoundLetter(letter: int, down: bool) : bool =
        GDGameInputProcessor.jclinit()
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if ((letter < int ('A')) || (letter > int ('Z'))) || ((GDGameInputProcessor.boundLetters &&& (1 <<< (letter - int ('A')))) = 0) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            jret <- GDGameInputProcessor.enqueueLetter(letter, down)
            jflow <- 1
        jret
    
    static member registerLetterInput(scene: GDSceneGlobals) : unit =
        GDGameInputProcessor.jclinit()
        lock (GDGameInputProcessor.LETTER_SCENES) (fun () ->
            if not (GDGameInputProcessor.LETTER_SCENES.containsKey(scene)) then
                ignore (GDGameInputProcessor.LETTER_SCENES.put(scene, (new ConcurrentLinkedQueue()))))
    
    static member enqueueLetter(letter: int, down: bool) : bool =
        GDGameInputProcessor.jclinit()
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable events : ConcurrentLinkedQueue = GDGameInputProcessor.activeLetters
        if (((JR.same(events, GDGameInputProcessor.NO_LETTERS))) || (letter < int ('A'))) || (letter > int ('Z')) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            ignore (events.offer(Integer.valueOf((if down then letter else -(letter)))))
            jret <- true
            jflow <- 1
        jret
    
    member this.processLetters(globals: GDSceneGlobals, manager: AllBinaryLayerManager) : unit =
        let mutable jflow = 0
        let mutable events : ConcurrentLinkedQueue = null
        let mutable polled : int = globals.instructions.polledLetterMask()
        lock (GDGameInputProcessor.LETTER_SCENES) (fun () ->
            if (polled <> 0) && (not (GDGameInputProcessor.LETTER_SCENES.containsKey(globals))) then
                GDGameInputProcessor.registerLetterInput(globals)
            if not (GDGameInputProcessor.LETTER_SCENES.containsKey(globals)) then
                let mutable key : int = int ('a')
                while jflow = 0 && ((key <= int ('z')) && (key < globals.inputProcessorArray.Length)) do
                    if (box (globals.inputProcessorArray.[key]) :? GDRGameInputProcessor) then
                        GDGameInputProcessor.registerLetterInput(globals)
                        jflow <- 100001
                    if jflow = 200001 then jflow <- 0
                    if jflow = 0 then key <- key + 1
                if jflow = 100001 then jflow <- 0
            if jflow = 0 then
                events <- (box (GDGameInputProcessor.LETTER_SCENES.getOrDefault(globals, GDGameInputProcessor.NO_LETTERS)) :?> ConcurrentLinkedQueue))
        if jflow = 0 then
            if not (JR.same(this.currentLetters, events)) then
                let mutable i : int = 0
                while i < this.heldLetters.Length do
                    this.heldLetters.[i] <- false
                    i <- i + 1
                this.currentLetters <- events
            GDGameInputProcessor.activeLetters <- events
            if (JR.same(events, GDGameInputProcessor.NO_LETTERS)) then
                GDGameInputProcessor.boundLetters <- 0
                jflow <- 1
            if jflow = 0 then
                let mutable edge : Integer = (box (events.poll()) :?> Integer)
                if not (JR.same(edge, null)) then
                    let mutable letter : int = JMath.abs((edge).intValue())
                    globals.instructions.key(letter, ((edge).intValue() > 0))
                    this.heldLetters.[letter - int ('A')] <- (edge).intValue() > 0
                let mutable bindings : int = polled
                let mutable i : int = 0
                while jflow = 0 && (i < this.heldLetters.Length) do
                    let mutable code : int = int ('a') + i
                    if (code >= globals.inputProcessorArray.Length) || (not (((box (globals.inputProcessorArray.[code]) :? GDRGameInputProcessor)))) then
                        jflow <- 200003
                    if jflow = 0 then
                        bindings <- bindings ||| (1 <<< i)
                        let mutable released : bool = (not (JR.same(edge, null))) && ((edge).intValue() = (-((int ('A') + i))))
                        if (not (this.heldLetters.[i])) && (not (released)) then
                            jflow <- 200003
                        if jflow = 0 then
                            let mutable key : GameKeyEvent = GameKeyEvent.createEvent(this, 0, code)
                            if released then
                                globals.inputProcessorArray.[code].processReleasedEvent(manager, key)
                            else
                                globals.inputProcessorArray.[code].processEvent(manager, key)
                    if jflow = 200003 then jflow <- 0
                    if jflow = 0 then i <- i + 1
                if jflow = 100003 then jflow <- 0
                if jflow = 0 then
                    GDGameInputProcessor.boundLetters <- bindings
    
    static member createDigitKeys() : PhysicalKey[] =
        let mutable keys : PhysicalKey[] = (Array.zeroCreate<PhysicalKey> (10))
        keys.[0] <- GDGameInputProcessor.RETURN
        let mutable digit : int = 1
        while digit < keys.Length do
            keys.[digit] <- (new PhysicalKey((Canvas.KEY_NUM0 + digit)))
            digit <- digit + 1
        keys
    
    member this.createDigitEvents() : GameKeyEvent[] =
        let mutable events : GameKeyEvent[] = (Array.zeroCreate<GameKeyEvent> (GDGameInputProcessor.DIGITS.Length))
        let mutable digit : int = 0
        while digit < events.Length do
            events.[digit] <- GameKeyEvent.createEvent(this, 0, GDGameInputProcessor.DIGITS.[digit].code)
            digit <- digit + 1
        events
    
    static member enqueueDigit(digit: int, down: bool) : bool =
        GDGameInputProcessor.jclinit()
        GDGameInputProcessor.DIGITS.[digit].enqueue(down)
    
    static member enqueueControl(down: bool) : bool =
        GDGameInputProcessor.jclinit()
        GDGameInputProcessor.CONTROL.enqueue(down)
    
    static member enqueueSpace(down: bool) : bool =
        GDGameInputProcessor.jclinit()
        GDGameInputProcessor.SPACE.enqueue(down)
    
    static member enqueueReturn(down: bool) : bool =
        GDGameInputProcessor.jclinit()
        GDGameInputProcessor.RETURN.enqueue(down)
    
    abstract process_ : allbinaryLayerManager: AllBinaryLayerManager * specialAnimation: Animation -> unit
    default this.process_(allbinaryLayerManager: AllBinaryLayerManager, specialAnimation: Animation) : unit =
        let mutable jflow = 0
        if (JR.same(specialAnimation, SpecialAnimation.getInstance())) then
            jflow <- 1
        if jflow = 0 then
            let mutable globals : GDSceneGlobals = ((box (specialAnimation) :?> GDSpecialAnimation)).getGlobals()
            this.processLetters(globals, allbinaryLayerManager)
            GDGameInputProcessor.SPACE.process_(globals, allbinaryLayerManager, this.physicalSpace)
            GDGameInputProcessor.CONTROL.process_(globals, allbinaryLayerManager, this.physicalControl)
            let mutable digit : int = 0
            while digit < GDGameInputProcessor.DIGITS.Length do
                GDGameInputProcessor.DIGITS.[digit].process_(globals, allbinaryLayerManager, this.digitEvents.[digit])
                digit <- digit + 1
            let mutable gameKeyEvent : GameKeyEvent = null
            let mutable size : int = this.gameKeyEventList.size()
            let mutable index : int = 0
            while index < size do
                gameKeyEvent <- (box (this.gameKeyEventList.get(index)) :?> GameKeyEvent)
                globals.instructions.key(gameKeyEvent.getKey(), true)
                globals.inputProcessorArray.[gameKeyEvent.getKey()].processEvent(allbinaryLayerManager, gameKeyEvent)
                index <- index + 1
            let mutable size2 : int = this.removalGameKeyEventList.size()
            let mutable index : int = 0
            while index < size2 do
                gameKeyEvent <- (box (this.removalGameKeyEventList.get(index)) :?> GameKeyEvent)
                globals.instructions.key(gameKeyEvent.getKey(), false)
                globals.inputProcessorArray.[gameKeyEvent.getKey()].processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                index <- index + 1
            let mutable keyAsInteger : Integer = null
            let mutable size3 : int = this.keyEventList.size()
            if size3 > 0 then
                keyAsInteger <- (box (this.keyEventList.get(0)) :?> Integer)
                globals.anyKeyProcessorArray.[0].process_(allbinaryLayerManager, keyAsInteger)
            let mutable index : int = 0
            while index < size3 do
                keyAsInteger <- (box (this.keyEventList.get(index)) :?> Integer)
                globals.unmappedInputProcessorArray.[keyAsInteger.intValue()].process_(allbinaryLayerManager, keyAsInteger)
                index <- index + 1
            let mutable size4 : int = this.removalKeyEventList.size()
            let mutable index : int = 0
            while index < size4 do
                keyAsInteger <- (box (this.removalKeyEventList.get(index)) :?> Integer)
                globals.unmappedInputProcessorArray.[keyAsInteger.intValue()].processReleased(allbinaryLayerManager, keyAsInteger)
                index <- index + 1
            this.processInput(allbinaryLayerManager)
        ()
    
    abstract processInput : allbinaryLayerManager: AllBinaryLayerManager -> unit
    default this.processInput(allbinaryLayerManager: AllBinaryLayerManager) : unit =
        try
            this.playerGameInput.update()
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
                this.logUtil.putF(commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT)
            | _ -> reraise ()
    
    abstract getPlayerGameInput : unit -> PlayerGameInput
    default this.getPlayerGameInput() : PlayerGameInput =
        this.playerGameInput
    
    abstract getGameKeyEventList : unit -> BasicArrayList
    default this.getGameKeyEventList() : BasicArrayList =
        this.gameKeyEventList


[<AllowNullLiteral>]
type PhysicalKey =
    [<DefaultValue(false)>] val mutable code : int
    [<DefaultValue(false)>] val mutable edges : ConcurrentLinkedQueue
    [<DefaultValue(false)>] val mutable bound : bool
    [<DefaultValue(false)>] val mutable held : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not PhysicalKey.jclinitDone then
            PhysicalKey.jclinitDone <- true
            PhysicalKey.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_PhysicalKey() : unit =
        this.edges <- (new ConcurrentLinkedQueue())
        ()
    
    new (code: int) as this =
        {  }
        then
            this.jfields_PhysicalKey()
            this.jctor1(code)
    member this.jctor1(code: int) : unit =
        this.code <- code
        ()
    
    member this.enqueue(down: bool) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (this.bound) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            ignore (this.edges.offer(Boolean.valueOf(down)))
            jret <- true
            jflow <- 1
        jret
    
    member this.process_(globals: GDSceneGlobals, manager: AllBinaryLayerManager, key: GameKeyEvent) : unit =
        let mutable jflow = 0
        let mutable hasHandler : bool = (box (globals.inputProcessorArray.[this.code]) :? GDRGameInputProcessor)
        if (not (hasHandler)) && (not (globals.instructions.pollsPhysicalKey(this.code))) then
            if this.bound then
                this.bound <- false
                this.edges.clear()
            this.held <- false
            jflow <- 1
        if jflow = 0 then
            this.bound <- true
            let mutable edge : Boolean = (box (this.edges.poll()) :?> Boolean)
            if not (JR.same(edge, null)) then
                this.held <- (edge).booleanValue()
                globals.instructions.key(this.code, this.held)
                if (not (this.held)) && hasHandler then
                    globals.inputProcessorArray.[this.code].processReleasedEvent(manager, key)
            if this.held && hasHandler then
                globals.inputProcessorArray.[this.code].processEvent(manager, key)


