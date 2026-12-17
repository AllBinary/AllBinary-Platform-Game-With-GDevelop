namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDObjectGroups =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDObjectGroups.jclinitDone then
            GDObjectGroups.jclinitDone <- true
            GDObjectGroups.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }


