namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDExpression =
    [<DefaultValue(false)>] val mutable plainString : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDExpression.jclinitDone then
            GDExpression.jclinitDone <- true
            GDExpression.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (plainString: string) as this =
        {  }
        then
            this.jctor1(plainString)
    member this.jctor1(plainString: string) : unit =
        this.plainString <- plainString
        ()
    
    override this.ToString() : string =
        this.plainString


