namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDPoint =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable automatic : bool
    [<DefaultValue(false)>] val mutable x : int
    [<DefaultValue(false)>] val mutable y : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPoint.jclinitDone then
            GDPoint.jclinitDone <- true
            GDPoint.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDPoint() : unit =
        this.logUtil <- LogUtil.getInstance()
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jfields_GDPoint()
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.name <- jsonObject.getString(projectStrings.NAME)
        let mutable automatic : bool = false
        if jsonObject.has(projectStrings.AUTOMATIC) then
            automatic <- jsonObject.getBoolean(projectStrings.AUTOMATIC)
        this.automatic <- automatic
        this.x <- jsonObject.getInt(projectStrings.X)
        this.y <- jsonObject.getInt(projectStrings.Y)
        ()


