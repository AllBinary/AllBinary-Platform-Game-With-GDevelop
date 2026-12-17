namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDDirection =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable looping : bool
    [<DefaultValue(false)>] val mutable timeBetweenFrames : int
    [<DefaultValue(false)>] val mutable spriteList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDDirection.jclinitDone then
            GDDirection.jclinitDone <- true
            GDDirection.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDDirection() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.spriteList <- (new BasicArrayListD())
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jfields_GDDirection()
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.looping <- jsonObject.getBoolean(projectStrings.LOOPING)
        this.timeBetweenFrames <- jsonObject.getInt(projectStrings.TIME_BETWEEN_FRAMES)
        let mutable jsonArray : JSONArray = jsonObject.getJSONArray(projectStrings.SPRITES)
        let mutable size : int = jsonArray.length()
        let mutable index : int = 0
        while index < size do
            ignore (this.spriteList.add((new GDSprite(jsonArray.getJSONObject(index)))))
            index <- index + 1
        ()


