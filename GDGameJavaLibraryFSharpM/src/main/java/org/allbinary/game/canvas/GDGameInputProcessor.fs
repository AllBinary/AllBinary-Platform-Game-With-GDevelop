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
    [<DefaultValue(false)>] val mutable gameKeyEventList : BasicArrayList
    [<DefaultValue(false)>] val mutable removalGameKeyEventList : BasicArrayList
    [<DefaultValue(false)>] val mutable keyEventList : BasicArrayList
    [<DefaultValue(false)>] val mutable removalKeyEventList : BasicArrayList
    [<DefaultValue(false)>] val mutable playerGameInput : PlayerGameInput
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameInputProcessor.jclinitDone then
            GDGameInputProcessor.jclinitDone <- true
            GDGameInputProcessor.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDGameInputProcessor()
    member this.jfields_GDGameInputProcessor() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.gameInputStrings <- GameInputStrings.getInstance()
        this.gameKeyEventList <- (new BasicArrayListD())
        this.removalGameKeyEventList <- (new BasicArrayListD())
        this.keyEventList <- (new BasicArrayListD())
        this.removalKeyEventList <- (new BasicArrayListD())
        this.playerGameInput <- (new PlayerInput(this.keyEventList, this.removalKeyEventList, this.gameKeyEventList, this.removalGameKeyEventList, 0))
        ()
    
    abstract process_ : allbinaryLayerManager: AllBinaryLayerManager * specialAnimation: Animation -> unit
    default this.process_(allbinaryLayerManager: AllBinaryLayerManager, specialAnimation: Animation) : unit =
        let mutable jflow = 0
        if (JR.same(specialAnimation, SpecialAnimation.getInstance())) then
            jflow <- 1
        if jflow = 0 then
            let mutable globals : GDSceneGlobals = ((box (specialAnimation) :?> GDSpecialAnimation)).getGlobals()
            let mutable gameKeyEvent : GameKeyEvent = null
            let mutable size : int = this.gameKeyEventList.size()
            let mutable index : int = 0
            while index < size do
                gameKeyEvent <- (box (this.gameKeyEventList.get(index)) :?> GameKeyEvent)
                globals.inputProcessorArray.[gameKeyEvent.getKey()].processEvent(allbinaryLayerManager, gameKeyEvent)
                index <- index + 1
            let mutable size2 : int = this.removalGameKeyEventList.size()
            let mutable index : int = 0
            while index < size2 do
                gameKeyEvent <- (box (this.removalGameKeyEventList.get(index)) :?> GameKeyEvent)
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


