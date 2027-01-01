namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDLayer =
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable isVisible : bool
    [<DefaultValue(false)>] val mutable isLightingLayer : bool
    [<DefaultValue(false)>] val mutable followBaseLayerCamera : bool
    [<DefaultValue(false)>] val mutable ambientLightBasicColor : BasicColor
    [<DefaultValue(false)>] val mutable cameraList : BasicArrayList
    [<DefaultValue(false)>] val mutable effectsList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDLayer.jclinitDone then
            GDLayer.jclinitDone <- true
            GDLayer.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDLayer() : unit =
        this.cameraList <- (new BasicArrayListD())
        this.effectsList <- (new BasicArrayListD())
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jfields_GDLayer()
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        let mutable name : string = null
        if jsonObject.has(gdProjectStrings.NAME) then
            name <- jsonObject.getString(gdProjectStrings.NAME)
        else
            name <- Integer.toHexString(JR.hashCode(this))
        this.name <- name
        let mutable isVisible : bool = false
        if jsonObject.has(gdProjectStrings.VISIBILITY) then
            isVisible <- jsonObject.getBoolean(gdProjectStrings.VISIBILITY)
        else
            isVisible <- false
        this.isVisible <- isVisible
        let mutable isLightingLayer : bool = false
        if jsonObject.has(gdProjectStrings.IS_LIGHTING_LAYER) then
            isLightingLayer <- jsonObject.getBoolean(gdProjectStrings.IS_LIGHTING_LAYER)
        else
            isLightingLayer <- false
        this.isLightingLayer <- isLightingLayer
        let mutable followBaseLayerCamera : bool = false
        if jsonObject.has(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA) then
            followBaseLayerCamera <- jsonObject.getBoolean(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)
        else
            followBaseLayerCamera <- false
        this.followBaseLayerCamera <- followBaseLayerCamera
        let mutable ambientLightBasicColor : BasicColor = null
        if jsonObject.has(gdProjectStrings.AMBIENT_LIGHT_COLOR_R) then
            ambientLightBasicColor <- BasicColorFactory.getInstance().createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_R), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_G), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_B), this.name)
        else
            ambientLightBasicColor <- BasicColorFactory.getInstance().BLACK
        this.ambientLightBasicColor <- ambientLightBasicColor
        if jsonObject.has(gdProjectStrings.CAMERAS) then
            let mutable camerasJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.CAMERAS)
            let mutable size : int = camerasJSONArray.length()
            let mutable nextJSONObject : JSONObject = null
            let mutable index : int = 0
            while index < size do
                nextJSONObject <- camerasJSONArray.getJSONObject(index)
                ignore (this.cameraList.add((new GDLayer(nextJSONObject))))
                index <- index + 1
        ()


