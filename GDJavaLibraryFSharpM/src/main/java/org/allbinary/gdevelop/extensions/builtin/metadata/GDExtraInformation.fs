namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDExtraInformation =
    [<DefaultValue(false)>] val mutable type_ : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDExtraInformation.jclinitDone then
            GDExtraInformation.jclinitDone <- true
            GDExtraInformation.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDExtraInformation()
    member this.jfields_GDExtraInformation() : unit =
        this.type_ <- StringUtil.getInstance().NULL_STRING
        ()
    
    abstract setManipulatedType : type_: string -> unit
    default this.setManipulatedType(type_: string) : unit =
        this.type_ <- type_


