namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
type GeographicMapTopViewMaskGameLayerBehavior =
    inherit GeographicMapTopViewLayerBehavior
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable gravityUtil : GravityUtil
    [<DefaultValue(false)>] val mutable geographicMapBehavior : MultiGeographicMapBehavior
    [<DefaultValue(false)>] val mutable unsafeGeographicMapCellPositionList : BasicArrayList
    [<DefaultValue(false)>] val mutable unsafePossibleGeographicMapCellPositionList : BasicArrayList
    [<DefaultValue(false)>] val mutable autoStepBlocks : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GeographicMapTopViewMaskGameLayerBehavior.jclinitDone then
            GeographicMapTopViewMaskGameLayerBehavior.jclinitDone <- true
            GeographicMapTopViewMaskGameLayerBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GeographicMapTopViewMaskGameLayerBehavior() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.gravityUtil <- GravityUtil.getInstance()
        this.geographicMapBehavior <- (new MultiGeographicMapBehavior())
        this.unsafeGeographicMapCellPositionList <- (new BasicArrayListD())
        this.unsafePossibleGeographicMapCellPositionList <- (new BasicArrayListD())
        ()
    
    new (maxGravityActionIndex: int, autoStepBlocks: bool, offsetY: int) as this =
        { inherit GeographicMapTopViewLayerBehavior(maxGravityActionIndex) }
        then
            this.jfields_GeographicMapTopViewMaskGameLayerBehavior()
            this.jctor1(maxGravityActionIndex, autoStepBlocks, offsetY)
    member this.jctor1(maxGravityActionIndex: int, autoStepBlocks: bool, offsetY: int) : unit =
        ()
        this.autoStepBlocks <- autoStepBlocks
        ()
    
    override this.gravity(velocityProperties: VelocityProperties, geographicMapInterfaceArray: BasicGeographicMap[], geographicMapCellTypeArray: GeographicMapCellType[], geographicMapCellPosition: GeographicMapCellPosition) : unit =
        if not (JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) then
            ignore (this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition))
            let mutable hasSolidBlock : bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            if not (hasSolidBlock) then
                this.gravityUtil.process_(velocityProperties, this.gravityUtil.GAME_GRAVITY_VELOCITY)
                velocityProperties.limitXYToForwardAndReverseMaxVelocity()
                this.gravity()
            else
                ()
    
    member this.get(geographicMapInterfaceArray: BasicGeographicMap[], geographicMapCellPositionList: BasicArrayList, layer: AllBinaryLayer, x: int, y: int) : BasicArrayList =
        let mutable customGameLayer : GDCustomGameLayer = (box (layer) :?> GDCustomGameLayer)
        let mutable frame : int = customGameLayer.getIndexedAnimationInterface().getFrame()
        let mutable maskRectangle : Rectangle = customGameLayer.rectangleArrayOfArrays.[customGameLayer.gdObject.animation].[frame]
        let mutable maskPoint : GPoint = maskRectangle.getPoint()
        let mutable viewPosition : ViewPositionBase = customGameLayer.getViewPosition()
        let mutable viewX : int = viewPosition.getX()
        let mutable viewY : int = viewPosition.getY()
        let mutable xCellPosition : int = (viewX + maskPoint.getX()) + (-(x))
        let mutable yCellPosition : int = (viewY + maskPoint.getY()) + (-(y))
        let mutable x2CellPosition : int = ((viewX + maskPoint.getX()) + (-(x))) + maskRectangle.getWidth()
        let mutable y2CellPosition : int = ((viewY + maskPoint.getY()) + (-(y))) + maskRectangle.getHeight()
        geographicMapInterfaceArray.[0].getCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList)
    
    member this.getLeftPosition(geographicMapInterfaceArray: BasicGeographicMap[], layer: AllBinaryLayer) : GeographicMapCellPosition =
        let mutable customGameLayer : GDCustomGameLayer = (box (layer) :?> GDCustomGameLayer)
        let mutable frame : int = customGameLayer.getIndexedAnimationInterface().getFrame()
        let mutable maskRectangle : Rectangle = customGameLayer.rectangleArrayOfArrays.[customGameLayer.gdObject.animation].[frame]
        let mutable maskPoint : GPoint = maskRectangle.getPoint()
        let mutable viewPosition : ViewPositionBase = customGameLayer.getViewPosition()
        let mutable viewX : int = viewPosition.getX()
        let mutable viewY : int = viewPosition.getY()
        let mutable xCellPosition : int = viewX + maskPoint.getX()
        let mutable yCellPosition : int = (viewY + maskPoint.getY()) + maskRectangle.getHeight()
        geographicMapInterfaceArray.[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    
    member this.getRightPosition(geographicMapInterfaceArray: BasicGeographicMap[], layer: AllBinaryLayer) : GeographicMapCellPosition =
        let mutable customGameLayer : GDCustomGameLayer = (box (layer) :?> GDCustomGameLayer)
        let mutable frame : int = customGameLayer.getIndexedAnimationInterface().getFrame()
        let mutable maskRectangle : Rectangle = customGameLayer.rectangleArrayOfArrays.[customGameLayer.gdObject.animation].[frame]
        let mutable maskPoint : GPoint = maskRectangle.getPoint()
        let mutable viewPosition : ViewPositionBase = customGameLayer.getViewPosition()
        let mutable viewX : int = viewPosition.getX()
        let mutable viewY : int = viewPosition.getY()
        let mutable xCellPosition : int = (viewX + maskPoint.getX()) + maskRectangle.getWidth()
        let mutable yCellPosition : int = (viewY + maskPoint.getY()) + maskRectangle.getHeight()
        geographicMapInterfaceArray.[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    
    override this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray: BasicGeographicMap[], geographicMapCellTypeArray: GeographicMapCellType[], velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int, y: int) : GeographicMapCellPosition =
        let mutable jflow = 0
        let mutable jret : GeographicMapCellPosition = Unchecked.defaultof<GeographicMapCellPosition>
        let mutable geographicMapCellPositionList : BasicArrayList = this.unsafeGeographicMapCellPositionList
        ignore (this.get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y))
        let mutable geographicMapCellPosition : GeographicMapCellPosition = this.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer)
        if (JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) then
            jret <- SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
            jflow <- 1
        else
            ()
        if jflow = 0 then
            jret <- geographicMapCellPosition
            jflow <- 1
        jret
    
    override this.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray: BasicGeographicMap[], geographicMapCellTypeArray: GeographicMapCellType[], geographicMapCellPositionList: BasicArrayList, velocityProperties: VelocityProperties, layer: AllBinaryLayer) : GeographicMapCellPosition =
        let mutable jflow = 0
        let mutable jret : GeographicMapCellPosition = Unchecked.defaultof<GeographicMapCellPosition>
        this.unsafePossibleGeographicMapCellPositionList.clear()
        if geographicMapCellPositionList.size() > 0 then
            let mutable size : int = geographicMapCellPositionList.size()
            let mutable index : int = 0
            while jflow = 0 && (index < size) do
                let mutable possibleStepGeographicMapCellPosition : GeographicMapCellPosition = (box (geographicMapCellPositionList.get(index)) :?> GeographicMapCellPosition)
                let mutable tiledLayer : AllBinaryTiledLayer = geographicMapInterfaceArray.[0].getAllBinaryTiledLayer()
                if (((possibleStepGeographicMapCellPosition.getColumn() > 0) && (possibleStepGeographicMapCellPosition.getRow() > 0)) && (possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns())) && (possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()) then
                    ignore (this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition))
                    let mutable hasSolidBlock : bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
                    let mutable hasOffMap : bool = this.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray)
                    if hasSolidBlock || hasOffMap then
                        jret <- SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                        jflow <- 1
                    else
                        ignore (this.unsafePossibleGeographicMapCellPositionList.add(possibleStepGeographicMapCellPosition))
                if jflow = 200001 then jflow <- 0
                if jflow = 0 then index <- index + 1
            if jflow = 100001 then jflow <- 0
            if jflow = 0 then
                if this.unsafePossibleGeographicMapCellPositionList.size() > 0 then
                    jret <- (box (this.unsafePossibleGeographicMapCellPositionList.get(0)) :?> GeographicMapCellPosition)
                    jflow <- 1
        else
            ()
        if jflow = 0 then
            jret <- SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
            jflow <- 1
        jret
    
    override this.moveAndLand(geographicMapInterfaceArray: BasicGeographicMap[], geographicMapCellTypeArray: GeographicMapCellType[], geographicMapCellPosition: GeographicMapCellPosition, velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int, y: int) : unit =
        if not (JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) then
            let mutable topViewCharacterInterface : TopViewCharacterInterface = ((box (layer) :?> TopViewCharacterInterface))
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
        else
            ()
    
    override this.move(geographicMapInterfaceArray: BasicGeographicMap[], geographicMapCellTypeArray: GeographicMapCellType[], velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int, y: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable geographicMapCellPosition : GeographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if (JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) then
            jret <- false
            jflow <- 1
        else
            jret <- true
            jflow <- 1
        jret
    
    override this.left(geographicMapInterfaceArray: BasicGeographicMap[], geographicMapCellTypeArray: GeographicMapCellType[], velocityProperties: VelocityProperties, layer: AllBinaryLayer) : unit =
        let mutable geographicMapCellPosition : GeographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer)
        if not (JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) then
            let mutable possibleStepGeographicMapCellPosition : GeographicMapCellPosition = geographicMapInterfaceArray.[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), (geographicMapCellPosition.getRow() - 1))
            ignore (this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition))
            let mutable hasSolidBlock : bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            let mutable topViewCharacterInterface : TopViewCharacterInterface = ((box (layer) :?> TopViewCharacterInterface))
            if hasSolidBlock then
                if this.autoStepBlocks then
                    topViewCharacterInterface.leftp()
                else
                    velocityProperties.getVelocityXBasicDecimalP().setint(0)
            else
                topViewCharacterInterface.leftp()
    
    override this.right(geographicMapInterfaceArray: BasicGeographicMap[], geographicMapCellTypeArray: GeographicMapCellType[], velocityProperties: VelocityProperties, layer: AllBinaryLayer) : unit =
        let mutable geographicMapCellPosition : GeographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer)
        if not (JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) then
            let mutable possibleStepGeographicMapCellPosition : GeographicMapCellPosition = geographicMapInterfaceArray.[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), (geographicMapCellPosition.getRow() - 1))
            ignore (this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition))
            let mutable hasSolidBlock : bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            let mutable topViewCharacterInterface : TopViewCharacterInterface = ((box (layer) :?> TopViewCharacterInterface))
            if hasSolidBlock then
                if this.autoStepBlocks then
                    topViewCharacterInterface.rightp()
                else
                    velocityProperties.getVelocityXBasicDecimalP().setint(0)
            else
                topViewCharacterInterface.rightp()


