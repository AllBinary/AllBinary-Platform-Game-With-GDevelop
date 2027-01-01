namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDContent =
    [<DefaultValue(false)>] val mutable tilemapJsonFile : string
    [<DefaultValue(false)>] val mutable tilesetJsonFile : string
    [<DefaultValue(false)>] val mutable tilemapAtlasImage : string
    [<DefaultValue(false)>] val mutable displayMode : string
    [<DefaultValue(false)>] val mutable layerIndex : int
    [<DefaultValue(false)>] val mutable levelIndex : int
    [<DefaultValue(false)>] val mutable animationSpeedScale : Number
    [<DefaultValue(false)>] val mutable animationFps : Number
    [<DefaultValue(false)>] val mutable directionList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDContent.jclinitDone then
            GDContent.jclinitDone <- true
            GDContent.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDContent() : unit =
        this.directionList <- (new BasicArrayListD())
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jfields_GDContent()
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable projectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.tilemapJsonFile <- jsonObject.getString(projectStrings.TILEMAP_JSON_FILE)
        this.tilesetJsonFile <- jsonObject.getString(projectStrings.TILESET_JSON_FILE)
        this.tilemapAtlasImage <- jsonObject.getString(projectStrings.TILEMAP_ATLAS_IMAGE)
        this.displayMode <- jsonObject.getString(projectStrings.DISPLAY_MODE)
        this.layerIndex <- jsonObject.getInt(projectStrings.LAYER_INDEX)
        let mutable levelIndex : int = 0
        if jsonObject.has(projectStrings.LEVEL_INDEX) then
            levelIndex <- jsonObject.getInt(projectStrings.LEVEL_INDEX)
        this.levelIndex <- levelIndex
        this.animationSpeedScale <- Double.valueOf(jsonObject.getDouble(projectStrings.ANIMATION_SPEED_SCALE))
        this.animationFps <- Double.valueOf(jsonObject.getDouble(projectStrings.ANIMATION_FPS))
        ()


