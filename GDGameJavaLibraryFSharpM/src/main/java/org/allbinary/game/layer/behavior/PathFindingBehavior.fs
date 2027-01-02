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
type PathFindingBehavior =
    inherit GDBehavior
    [<DefaultValue(false)>] static val mutable private jcell_instance : PathFindingBehavior
    static member instance with get() : PathFindingBehavior = (PathFindingBehavior.jclinit(); PathFindingBehavior.jcell_instance) and set (jvalue: PathFindingBehavior) = (PathFindingBehavior.jclinit(); PathFindingBehavior.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not PathFindingBehavior.jclinitDone then PathFindingBehavior.jclinitRun()
    static member private jclinitRun() : unit =
        PathFindingBehavior.jclinitDone <- true
        try PathFindingBehavior.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        PathFindingBehavior.jcell_instance <- (new PathFindingBehavior())
        ()
    
    static member getInstance() : PathFindingBehavior =
        PathFindingBehavior.jclinit()
        PathFindingBehavior.instance
    
    new () =
        PathFindingBehavior.jclinit()
        { inherit GDBehavior() }
    
    override this.process_(gameLayerList: BasicArrayList, index: int, graphics: Graphics) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable gameLayer : GDGameLayer = (box (gameLayerList.get(index)) :?> GDGameLayer)
        let mutable gdObject : GDObject = gameLayer.gdObject
        if (JR.same(gdObject, null)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    abstract setTarget : sourceGameLayer: GDGameLayer * targetGameLayer: GDGameLayer * x: int * y: int -> unit
    default this.setTarget(sourceGameLayer: GDGameLayer, targetGameLayer: GDGameLayer, x: int, y: int) : unit =
        targetGameLayer.setAllBinaryGameLayerManager(sourceGameLayer.allBinaryGameLayerManagerP)
        let mutable pathFindingLayerInterface : PathFindingLayerInterface = ((box (sourceGameLayer) :?> PathFindingLayerInterface))
        pathFindingLayerInterface.setTarget((box (targetGameLayer) :?> PathFindingLayerInterface))
        ()


