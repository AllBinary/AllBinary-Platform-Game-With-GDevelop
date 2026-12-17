namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDAnimation =
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable useMultipleDirections : bool
    [<DefaultValue(false)>] val mutable directionList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDAnimation.jclinitDone then
            GDAnimation.jclinitDone <- true
            GDAnimation.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDAnimation() : unit =
        this.directionList <- (new BasicArrayListD())
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jfields_GDAnimation()
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.name <- jsonObject.getString(projectStrings.NAME)
        this.useMultipleDirections <- jsonObject.getBoolean(projectStrings.USE_MULTIPLE_DIRECTIONS)
        let mutable jsonArray : JSONArray = jsonObject.getJSONArray(projectStrings.DIRECTIONS)
        let mutable size : int = jsonArray.length()
        let mutable index : int = 0
        while index < size do
            ignore (this.directionList.add((new GDDirection(jsonArray.getJSONObject(index)))))
            index <- index + 1
        ()


