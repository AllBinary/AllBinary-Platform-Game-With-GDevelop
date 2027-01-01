namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDAudioResource =
    inherit GDResource
    [<DefaultValue(false)>] val mutable preloadAsSound : bool
    [<DefaultValue(false)>] val mutable preloadAsMusic : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDAudioResource.jclinitDone then
            GDAudioResource.jclinitDone <- true
            GDAudioResource.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (kind: string, jsonObject: JSONObject) as this =
        { inherit GDResource(kind, jsonObject) }
        then
            this.jctor1(kind, jsonObject)
    member this.jctor1(kind: string, jsonObject: JSONObject) : unit =
        ()
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.preloadAsSound <- jsonObject.has(gdProjectStrings.PRELOAD_AS_SOUND) && jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_SOUND)
        this.preloadAsMusic <- jsonObject.has(gdProjectStrings.PRELOAD_AS_MUSIC) && jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_MUSIC)
        ()


