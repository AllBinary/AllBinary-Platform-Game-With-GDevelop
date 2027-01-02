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
type GDNodeStatsFactory =
    inherit BaseGDNodeStats
    [<DefaultValue(false)>] val mutable callCountGDNodeStats : CallCountGDNodeStats
    [<DefaultValue(false)>] val mutable callStackGDNodeStats : CallStackGDNodeStats
    [<DefaultValue(false)>] static val mutable private jcell_instance : BaseGDNodeStats
    static member instance with get() : BaseGDNodeStats = (GDNodeStatsFactory.jclinit(); GDNodeStatsFactory.jcell_instance) and set (jvalue: BaseGDNodeStats) = (GDNodeStatsFactory.jclinit(); GDNodeStatsFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDNodeStatsFactory.jclinitDone then GDNodeStatsFactory.jclinitRun()
    static member private jclinitRun() : unit =
        GDNodeStatsFactory.jclinitDone <- true
        try GDNodeStatsFactory.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDNodeStatsFactory.jcell_instance <- (new BaseGDNodeStats())
        ()
    new () as this =
        GDNodeStatsFactory.jclinit()
        { inherit BaseGDNodeStats() }
        then
            this.jfields_GDNodeStatsFactory()
    member this.jfields_GDNodeStatsFactory() : unit =
        this.callCountGDNodeStats <- (new CallCountGDNodeStats())
        this.callStackGDNodeStats <- (new CallStackGDNodeStats())
        ()
    
    static member getInstance() : BaseGDNodeStats =
        GDNodeStatsFactory.jclinit()
        GDNodeStatsFactory.instance
    
    override this.reset() : unit =
        this.callCountGDNodeStats.reset()
        this.callStackGDNodeStats.reset()
        ()
    
    override this.push(index: int, name: int) : unit =
        this.callCountGDNodeStats.push(index, name)
        this.callStackGDNodeStats.push(index, name)
        ()
    
    override this.log(stringBuilder: StringMaker, anyType: obj) : unit =
        this.callCountGDNodeStats.log(stringBuilder)
        this.callStackGDNodeStats.log(stringBuilder, anyType)
        ()


