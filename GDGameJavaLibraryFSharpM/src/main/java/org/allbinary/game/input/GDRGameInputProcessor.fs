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
type GDRGameInputProcessor =
    inherit GameInputProcessor
    [<DefaultValue(false)>] val mutable releasedGameInputProcessor : GameInputProcessor
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDRGameInputProcessor.jclinitDone then
            GDRGameInputProcessor.jclinitDone <- true
            GDRGameInputProcessor.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        { inherit GameInputProcessor() }
        then
            this.jfields_GDRGameInputProcessor()
    member this.jfields_GDRGameInputProcessor() : unit =
        this.releasedGameInputProcessor <- GameInputProcessor.getInstance()
        ()
    
    override this.processReleasedEvent(allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) : unit =
        ()


