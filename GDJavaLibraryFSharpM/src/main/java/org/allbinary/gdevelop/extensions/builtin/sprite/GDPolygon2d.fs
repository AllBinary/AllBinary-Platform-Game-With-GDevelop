namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDPolygon2d =
    [<DefaultValue(false)>] val mutable pointList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPolygon2d.jclinitDone then
            GDPolygon2d.jclinitDone <- true
            GDPolygon2d.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDPolygon2d() : unit =
        this.pointList <- (new BasicArrayListD())
        ()
    
    new (jsonArray: JSONArray) as this =
        {  }
        then
            this.jfields_GDPolygon2d()
            this.jctor1(jsonArray)
    member this.jctor1(jsonArray: JSONArray) : unit =
        let mutable pointFactory : PointFactory = PointFactory.getInstance()
        let mutable projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        let mutable size : int = jsonArray.length()
        let mutable jsonObject : JSONObject = null
        let mutable index : int = 0
        while index < size do
            jsonObject <- jsonArray.getJSONObject(index)
            ignore (this.pointList.add(pointFactory.createXY(jsonObject.getInt(projectStrings.X), jsonObject.getInt(projectStrings.Y))))
            index <- index + 1
        ()


