namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDEffect =
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable effectType : string
    [<DefaultValue(false)>] val mutable doubleParameterMap : ABHashMap
    [<DefaultValue(false)>] val mutable stringParameterMap : ABHashMap
    [<DefaultValue(false)>] val mutable booleanParameterMap : ABHashMap
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDEffect.jclinitDone then
            GDEffect.jclinitDone <- true
            GDEffect.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDEffect() : unit =
        this.doubleParameterMap <- (new ABHashMap())
        this.stringParameterMap <- (new ABHashMap())
        this.booleanParameterMap <- (new ABHashMap())
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jfields_GDEffect()
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.name <- jsonObject.getString(gdProjectStrings.NAME)
        this.effectType <- jsonObject.getString(gdProjectStrings.EFFECT_TYPE)
        ()


