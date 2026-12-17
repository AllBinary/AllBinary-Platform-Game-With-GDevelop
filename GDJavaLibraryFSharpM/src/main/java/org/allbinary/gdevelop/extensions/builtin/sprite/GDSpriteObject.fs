namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDSpriteObject =
    inherit GDObject
    [<DefaultValue(false)>] val mutable animationList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSpriteObject.jclinitDone then
            GDSpriteObject.jclinitDone <- true
            GDSpriteObject.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDSpriteObject() : unit =
        this.animationList <- (new BasicArrayListD())
        ()
    
    new (type_: string, jsonObject: JSONObject) as this =
        { inherit GDObject(type_, jsonObject) }
        then
            this.jfields_GDSpriteObject()
            this.jctor1(type_, jsonObject)
    member this.jctor1(type_: string, jsonObject: JSONObject) : unit =
        ()
        let mutable projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        let mutable jsonArray : JSONArray = jsonObject.getJSONArray(projectStrings.ANIMATIONS)
        let mutable size : int = jsonArray.length()
        let mutable index : int = 0
        while index < size do
            ignore (this.animationList.add((new GDAnimation(jsonArray.getJSONObject(index)))))
            index <- index + 1
        ()


