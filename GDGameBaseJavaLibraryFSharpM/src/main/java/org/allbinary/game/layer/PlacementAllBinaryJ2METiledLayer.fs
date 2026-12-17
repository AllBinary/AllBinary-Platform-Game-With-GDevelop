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
type PlacementAllBinaryJ2METiledLayer =
    inherit AllBinaryJ2METiledLayer
    [<DefaultValue(false)>] val mutable colorArray : int[]
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not PlacementAllBinaryJ2METiledLayer.jclinitDone then
            PlacementAllBinaryJ2METiledLayer.jclinitDone <- true
            PlacementAllBinaryJ2METiledLayer.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_PlacementAllBinaryJ2METiledLayer() : unit =
        this.colorArray <- ([| BasicColorFactory.getInstance().RED.intValue(); BasicColorFactory.getInstance().GREEN.intValue(); BasicColorFactory.getInstance().YELLOW.intValue(); BasicColorFactory.getInstance().BLUE.intValue() |] : int[])
        ()
    
    new (dataId: Integer, tiledLayer: TiledLayer, i_Map2DArray: int[][], debugColor: int) as this =
        { inherit AllBinaryJ2METiledLayer(dataId, tiledLayer, i_Map2DArray, debugColor) }
        then
            this.jfields_PlacementAllBinaryJ2METiledLayer()
    
    override this.setPosition(x: int, y: int, z: int) : unit =
        base.setPosition(x, y, z)
        ()
    
    override this.paint(graphics: Graphics) : unit =
        base.paint(graphics)
        ()
    
    abstract paintPlacementDebug : graphics: Graphics -> unit
    default this.paintPlacementDebug(graphics: Graphics) : unit =
        ()


