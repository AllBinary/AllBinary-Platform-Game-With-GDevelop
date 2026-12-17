namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 *Copyright (c) 2006 All Binary 
 *All Rights Reserved. 
 *Don't Duplicate or Distributed. 
 *Trade Secret Information 
 *For Internal Use Only 
 *Confidential 
 *Unpublished 
 * 
 *Created By: Travis Berthelot 
 *Date: August 6, 2006 
 * 
 * 
 *Modified By         When       ? 
 *  
 *)

[<JavaTypeName("org.allbinary.game.map.GDGeographicMap")>]
[<AllowNullLiteral>]
type GDGeographicMap =
    inherit RaceTrackGeographicMap
    [<DefaultValue(false)>] val mutable map : TiledMap
    [<DefaultValue(false)>] val mutable animationTileIndexArray : int[]
    [<DefaultValue(false)>] val mutable startTimeFrameArray : int64[]
    [<DefaultValue(false)>] val mutable currentFrameArray : int[]
    [<DefaultValue(false)>] val mutable animationArray : Animation[]
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGeographicMap.jclinitDone then
            GDGeographicMap.jclinitDone <- true
            GDGeographicMap.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (tiledLayerFactoryInterface: AllBinaryTiledLayerFactoryInterface, tileLayer: TileLayer, cellTypeIdToGeographicMapCellType: int[], map: TiledMap, tileSetImage: Image, geographicMapCellTypeFactory: GeographicMapCellTypeFactory, foregroundColor: BasicColor, backgroundColor: BasicColor, debugColor: BasicColor, customMapGeneratorBaseFactory: CustomMapGeneratorBaseFactory) as this =
        { inherit RaceTrackGeographicMap((new RaceTrackInfo(SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId()), SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId()).ToString(), (new RaceTrackFrictionProperties(0, 0)), foregroundColor, backgroundColor, 0, 0, 0)), (new RaceTrackData(SmallIntegerSingletonFactory.getInstance().getAt(0), map.getTileWidth(), map.getTileHeight(), (map.getTileWidth() / 4), (map.getTileHeight() / 4), cellTypeIdToGeographicMapCellType, tileLayer.getMapArray())), tiledLayerFactoryInterface, (new SimpleGeographicMapCellPositionFactory()), (new GeographicMapCellPositionBaseFactory()), geographicMapCellTypeFactory, customMapGeneratorBaseFactory) }
        then JR.javaConstructor(this, typeof<GDGeographicMap>, fun () ->
            this.jctor1(tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory)
            ())
    member this.jctor1(tiledLayerFactoryInterface: AllBinaryTiledLayerFactoryInterface, tileLayer: TileLayer, cellTypeIdToGeographicMapCellType: int[], map: TiledMap, tileSetImage: Image, geographicMapCellTypeFactory: GeographicMapCellTypeFactory, foregroundColor: BasicColor, backgroundColor: BasicColor, debugColor: BasicColor, customMapGeneratorBaseFactory: CustomMapGeneratorBaseFactory) : unit =
        ()
        this.map <- map
        let mutable tileList : BasicArrayList = (new BasicArrayListD())
        this.createAnimationTiles(tileList)
        let mutable size : int = tileList.size()
        this.animationTileIndexArray <- (Array.zeroCreate<int> (size))
        this.startTimeFrameArray <- (Array.zeroCreate<int64> (size))
        this.currentFrameArray <- (Array.zeroCreate<int> (size))
        this.animationArray <- (Array.zeroCreate<Animation> (size))
        this.setAnimations(tileList)
        ()
    
    abstract getMap : unit -> TiledMap
    default this.getMap() : TiledMap =
        this.map
    
    abstract createAnimationTiles : tileList: BasicArrayList -> unit
    default this.createAnimationTiles(tileList: BasicArrayList) : unit =
        let mutable tileSetList : BasicArrayList = this.map.getTileSets()
        let mutable size : int = tileSetList.size()
        if size > 0 then
            let mutable tileSet : TileSet = null
            let mutable tile : Tile = null
            let mutable animation : Animation = null
            let mutable tileCount : int = 0
            let mutable index : int = 0
            while index < size do
                tileSet <- (box (tileSetList.get(index)) :?> TileSet)
                tileCount <- tileSet.getTilecount()
                let mutable index2 : int = 0
                while index2 < tileCount do
                    tile <- tileSet.getTile(index2)
                    animation <- tile.getAnimation()
                    if not (JR.same(animation, Animation.NULL_ANIMATION)) then
                        ignore (tileList.add(tile))
                    index2 <- index2 + 1
                index <- index + 1
    
    abstract setAnimations : tileList: BasicArrayList -> unit
    default this.setAnimations(tileList: BasicArrayList) : unit =
        let mutable jflow = 0
        let mutable features : Features = Features.getInstance()
        let mutable openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D) then
            jflow <- 1
        if jflow = 0 then
            let mutable size : int = tileList.size()
            let mutable animationTileIndex : int = 0
            let mutable CREATING_ANIMATION_TILE : string = "Creating AnimationTile: "
            let mutable tile : Tile = null
            let mutable animation : Animation = null
            let mutable allBinaryJ2METiledLayer : AllBinaryJ2METiledLayer = (box (this.getAllBinaryTiledLayer()) :?> AllBinaryJ2METiledLayer)
            let mutable tiledLayer : TiledLayer = allBinaryJ2METiledLayer.getTiledLayer()
            let mutable index : int = 0
            while index < size do
                tile <- (box (tileList.get(index)) :?> Tile)
                animationTileIndex <- tiledLayer.createAnimatedTile(tile.getId())
                this.logUtil.putF((JR.nn(CREATING_ANIMATION_TILE) + JR.str(animationTileIndex)), this, this.commonStrings.PROCESS)
                animation <- tile.getAnimation()
                this.animationArray.[index] <- animation
                this.animationTileIndexArray.[index] <- animationTileIndex
                allBinaryJ2METiledLayer.updateCells(((box (this.map.getLayer(0)) :?> TileLayer)).getMapArray(), ((box (animation.getFrame().get(0)) :?> Frame)).getTileid(), animationTileIndex)
                index <- index + 1
    
    abstract update : unit -> unit
    default this.update() : unit =
        let mutable jflow = 0
        let mutable features : Features = Features.getInstance()
        let mutable openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D) then
            jflow <- 1
        if jflow = 0 then
            let mutable startTime : int64 = GameTickTimeDelayHelperFactory.getInstance().startTime
            let mutable size : int = this.animationArray.Length
            let mutable animation : Animation = null
            let mutable frame : Frame = null
            let mutable tiledLayer : TiledLayer = ((box (this.getAllBinaryTiledLayer()) :?> AllBinaryJ2METiledLayer)).getTiledLayer()
            let mutable index : int = 0
            while index < size do
                animation <- (box (this.animationArray.[index]) :?> Animation)
                frame <- (box (animation.getFrame().get(this.currentFrameArray.[index])) :?> Frame)
                if (startTime - this.startTimeFrameArray.[index]) > int64 (int64 (frame.getDuration())) then
                    this.startTimeFrameArray.[index] <- startTime
                    tiledLayer.setAnimatedTile(this.animationTileIndexArray.[index], frame.getTileid())
                    if (this.currentFrameArray.[index] + 1) < animation.getFrame().size() then
                        this.currentFrameArray.[index] <- this.currentFrameArray.[index] + 1
                    else
                        this.currentFrameArray.[index] <- 0
                index <- index + 1
    
    override this.reset() : unit =
        let mutable allBinaryTiledLayer : AllBinaryTiledLayer = this.getAllBinaryTiledLayer()
        let mutable lastHeight : int = GameTickDisplayInfoSingleton.getInstance().getLastHeight()
        let mutable y : int = (-(lastHeight)) + allBinaryTiledLayer.getHeight()
        allBinaryTiledLayer.setPosition(0, -(y), allBinaryTiledLayer.getZP())
        ()
    
    override this.getCellPositionAtXY(x: int, y: int) : GeographicMapCellPosition =
        let mutable allBinaryTiledLayer : AllBinaryTiledLayer = this.getAllBinaryTiledLayer()
        base.getCellPositionAtXY((x + allBinaryTiledLayer.getXP()), (y + allBinaryTiledLayer.getYP()))
    
    override this.getCellPositionAtXYNoThrow(x: int, y: int) : GeographicMapCellPosition =
        let mutable allBinaryTiledLayer : AllBinaryTiledLayer = this.getAllBinaryTiledLayer()
        base.getCellPositionAtXYNoThrow((x + allBinaryTiledLayer.getXP()), (y + allBinaryTiledLayer.getYP()))


