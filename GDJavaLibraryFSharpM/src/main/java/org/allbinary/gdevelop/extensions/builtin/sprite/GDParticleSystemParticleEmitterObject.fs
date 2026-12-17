namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDParticleSystemParticleEmitterObject =
    inherit GDObject
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDParticleSystemParticleEmitterObject.jclinitDone then
            GDParticleSystemParticleEmitterObject.jclinitDone <- true
            GDParticleSystemParticleEmitterObject.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (type_: string, jsonObject: JSONObject) as this =
        { inherit GDObject(type_, jsonObject) }
        then
            this.jctor1(type_, jsonObject)
    member this.jctor1(type_: string, jsonObject: JSONObject) : unit =
        ()
        let mutable projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        ()
        ()


