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
type TempGameLayerUtil =
    [<DefaultValue(false)>] val mutable gameLayerArray : CollidableCompositeLayer[]
    [<DefaultValue(false)>] static val mutable private jcell_instance : TempGameLayerUtil
    static member instance with get() : TempGameLayerUtil = (TempGameLayerUtil.jclinit(); TempGameLayerUtil.jcell_instance) and set (jvalue: TempGameLayerUtil) = (TempGameLayerUtil.jclinit(); TempGameLayerUtil.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not TempGameLayerUtil.jclinitDone then TempGameLayerUtil.jclinitRun()
    static member private jclinitRun() : unit =
        TempGameLayerUtil.jclinitDone <- true
        try TempGameLayerUtil.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        TempGameLayerUtil.jcell_instance <- (new TempGameLayerUtil())
        ()
    new () as this =
        TempGameLayerUtil.jclinit()
        {  }
        then
            this.jfields_TempGameLayerUtil()
    member this.jfields_TempGameLayerUtil() : unit =
        this.gameLayerArray <- (Array.zeroCreate<CollidableCompositeLayer> (5))
        ()
    
    static member getInstance() : TempGameLayerUtil =
        TempGameLayerUtil.jclinit()
        TempGameLayerUtil.instance
    
    abstract clear : unit -> unit
    default this.clear() : unit =
        let mutable index : int = 0
        while index < 5 do
            this.gameLayerArray.[index] <- null
            index <- index + 1
    
    abstract clear2 : unit -> unit
    default this.clear2() : unit =
        this.clear()
        ()


