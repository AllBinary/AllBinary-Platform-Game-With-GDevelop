namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 *)

[<AllowNullLiteral>]
type GDTiledLayerFactory =
    [<DefaultValue(false)>] val mutable tileLayer : TileLayer
    [<DefaultValue(false)>] val mutable map : TiledMap
    [<DefaultValue(false)>] val mutable tileSetImage : Image
    [<DefaultValue(false)>] val mutable debugColor : BasicColor
    [<DefaultValue(false)>] val mutable useAsMiniAllBinaryTiledLayerLateInit : AllBinaryTiledLayer
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDTiledLayerFactory.jclinitDone then
            GDTiledLayerFactory.jclinitDone <- true
            GDTiledLayerFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (tileLayer: TileLayer, cellTypeIdToGeographicMapCellType: int[], map: TiledMap, tileSetImage: Image, debugColor: BasicColor) as this =
        {  }
        then
            this.jctor1(tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, debugColor)
    member this.jctor1(tileLayer: TileLayer, cellTypeIdToGeographicMapCellType: int[], map: TiledMap, tileSetImage: Image, debugColor: BasicColor) : unit =
        this.tileLayer <- tileLayer
        this.map <- map
        this.tileSetImage <- tileSetImage
        this.debugColor <- debugColor
        ()
    
    abstract getInstance : raceTrackInfo: RaceTrackInfo * raceTrackData: RaceTrackData -> AllBinaryTiledLayer
    default this.getInstance(raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData) : AllBinaryTiledLayer =
        this.useAsMiniAllBinaryTiledLayerLateInit <- (new PlacementAllBinaryJ2METiledLayer(SmallIntegerSingletonFactory.getInstance().getAt(-1), (new TiledLayer(this.map.getWidth(), this.map.getHeight(), this.tileSetImage, (this.map.getTileWidth()), (this.map.getTileHeight()))), this.tileLayer.getMapArray(), this.debugColor.intValue()))
        this.useAsMiniAllBinaryTiledLayerLateInit
    
    abstract getMiniInstance : raceTrackData: RaceTrackData -> AllBinaryTiledLayer
    default this.getMiniInstance(raceTrackData: RaceTrackData) : AllBinaryTiledLayer =
        this.useAsMiniAllBinaryTiledLayerLateInit
    interface AllBinaryTiledLayerFactoryInterface with
        member this.getInstance(jp0: RaceTrackInfo, jp1: RaceTrackData) : AllBinaryTiledLayer = this.getInstance(jp0, jp1)
        member this.getMiniInstance(jp0: RaceTrackData) : AllBinaryTiledLayer = this.getMiniInstance(jp0)


