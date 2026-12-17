namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDProjectBehavior =
    [<DefaultValue(false)>] val mutable type_ : string
    [<DefaultValue(false)>] static val mutable private jcell_NULL_GDBEHAVIOR : GDProjectBehavior
    static member NULL_GDBEHAVIOR with get() : GDProjectBehavior = (GDProjectBehavior.jclinit(); GDProjectBehavior.jcell_NULL_GDBEHAVIOR) and set (jvalue: GDProjectBehavior) = (GDProjectBehavior.jclinit(); GDProjectBehavior.jcell_NULL_GDBEHAVIOR <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDProjectBehavior.jclinitDone then
            GDProjectBehavior.jclinitDone <- true
            GDProjectBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        GDProjectBehavior.jcell_NULL_GDBEHAVIOR <- (new GDProjectBehavior(StringUtil.getInstance().NULL_STRING))
        ()
    
    new (type_: string) as this =
        {  }
        then
            this.jctor1(type_)
    member this.jctor1(type_: string) : unit =
        this.type_ <- type_
        ()


