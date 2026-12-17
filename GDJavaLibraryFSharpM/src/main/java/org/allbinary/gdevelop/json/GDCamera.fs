namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDCamera =
    [<DefaultValue(false)>] val mutable defaultSize : bool
    [<DefaultValue(false)>] val mutable defaultViewport : bool
    [<DefaultValue(false)>] val mutable x1 : float
    [<DefaultValue(false)>] val mutable y1 : float
    [<DefaultValue(false)>] val mutable x2 : float
    [<DefaultValue(false)>] val mutable y2 : float
    [<DefaultValue(false)>] val mutable width : float
    [<DefaultValue(false)>] val mutable height : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDCamera.jclinitDone then
            GDCamera.jclinitDone <- true
            GDCamera.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.defaultSize <- jsonObject.getBoolean(gdProjectStrings.DEFAULT_SIZE)
        this.defaultViewport <- jsonObject.getBoolean(gdProjectStrings.DEFAULT_VIEWPORT)
        this.width <- jsonObject.getDouble(gdProjectStrings.WIDTH)
        this.height <- jsonObject.getDouble(gdProjectStrings.HEIGHT)
        this.x1 <- jsonObject.getDouble(gdProjectStrings.VIEWPORT_LEFT)
        this.y1 <- jsonObject.getDouble(gdProjectStrings.VIEWPORT_TOP)
        this.x2 <- jsonObject.getDouble(gdProjectStrings.VIEWPORT_RIGHT)
        this.y2 <- jsonObject.getDouble(gdProjectStrings.VIEWPORT_BOTTOM)
        ()


