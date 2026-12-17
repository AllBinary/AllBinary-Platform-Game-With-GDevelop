namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDSprite =
    [<DefaultValue(false)>] val mutable hasCustomCollisionMask : bool
    [<DefaultValue(false)>] val mutable imageAsString : string
    [<DefaultValue(false)>] val mutable pointList : BasicArrayList
    [<DefaultValue(false)>] val mutable originPoint : GDPoint
    [<DefaultValue(false)>] val mutable centerPoint : GDPoint
    [<DefaultValue(false)>] val mutable polygon2dList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSprite.jclinitDone then
            GDSprite.jclinitDone <- true
            GDSprite.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDSprite() : unit =
        this.pointList <- (new BasicArrayListD())
        this.polygon2dList <- (new BasicArrayListD())
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jfields_GDSprite()
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.hasCustomCollisionMask <- jsonObject.getBoolean(projectStrings.HAS_CUSTOM_COLLISION_MASK)
        this.imageAsString <- jsonObject.getString(projectStrings.IMAGE)
        let mutable jsonArray : JSONArray = jsonObject.getJSONArray(projectStrings.POINTS)
        let mutable size : int = jsonArray.length()
        let mutable index : int = 0
        while index < size do
            ignore (this.pointList.add((new GDPoint(jsonArray.getJSONObject(index)))))
            index <- index + 1
        this.originPoint <- (new GDPoint(jsonObject.getJSONObject(projectStrings.ORIGIN_POINTS)))
        this.centerPoint <- (new GDPoint(jsonObject.getJSONObject(projectStrings.CENTER_POINTS)))
        let mutable polygon2dJSONArray : JSONArray = jsonObject.getJSONArray(projectStrings.CUSTOM_COLLISION_MASK)
        let mutable size2 : int = polygon2dJSONArray.length()
        let mutable index : int = 0
        while index < size2 do
            ignore (this.polygon2dList.add((new GDPolygon2d(polygon2dJSONArray.getJSONArray(index)))))
            index <- index + 1
        ()


