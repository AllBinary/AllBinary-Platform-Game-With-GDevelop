namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDProjectBehaviorsSharedData =
    [<DefaultValue(false)>] val mutable type_ : string
    [<DefaultValue(false)>] static val mutable private jcell_NULL_GDBEHAVIORSHAREDDATA : GDProjectBehaviorsSharedData
    static member NULL_GDBEHAVIORSHAREDDATA with get() : GDProjectBehaviorsSharedData = (GDProjectBehaviorsSharedData.jclinit(); GDProjectBehaviorsSharedData.jcell_NULL_GDBEHAVIORSHAREDDATA) and set (jvalue: GDProjectBehaviorsSharedData) = (GDProjectBehaviorsSharedData.jclinit(); GDProjectBehaviorsSharedData.jcell_NULL_GDBEHAVIORSHAREDDATA <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDProjectBehaviorsSharedData.jclinitDone then
            GDProjectBehaviorsSharedData.jclinitDone <- true
            GDProjectBehaviorsSharedData.jclinitBody()
    static member private jclinitBody() : unit =
        GDProjectBehaviorsSharedData.jcell_NULL_GDBEHAVIORSHAREDDATA <- (new GDProjectBehaviorsSharedData(StringUtil.getInstance().NULL_STRING))
        ()
    
    new (type_: string) as this =
        {  }
        then
            this.jctor1(type_)
    member this.jctor1(type_: string) : unit =
        this.type_ <- type_
        ()


