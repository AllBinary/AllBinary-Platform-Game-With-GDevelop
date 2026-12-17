namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDBitmapFontResource =
    inherit GDResource
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDBitmapFontResource.jclinitDone then
            GDBitmapFontResource.jclinitDone <- true
            GDBitmapFontResource.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (kind: string, jsonObject: JSONObject) =
        { inherit GDResource(kind, jsonObject) }


