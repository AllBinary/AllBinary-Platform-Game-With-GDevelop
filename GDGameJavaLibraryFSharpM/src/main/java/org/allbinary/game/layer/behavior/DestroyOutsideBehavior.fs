namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
type DestroyOutsideBehavior =
    inherit GDBehavior
    [<DefaultValue(false)>] val mutable gdUtil : GDUtil
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not DestroyOutsideBehavior.jclinitDone then
            DestroyOutsideBehavior.jclinitDone <- true
            DestroyOutsideBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        { inherit GDBehavior() }
        then
            this.jfields_DestroyOutsideBehavior()
    member this.jfields_DestroyOutsideBehavior() : unit =
        this.gdUtil <- GDUtil.getInstance()
        ()
    
    override this.process_(gameLayerList: BasicArrayList, index: int, graphics: Graphics) : bool =
        this.process_(gameLayerList, index, graphics, 0.0)
    
    abstract process_ : gameLayerList: BasicArrayList * index: int * graphics: Graphics * border: float -> bool
    default this.process_(gameLayerList: BasicArrayList, index: int, graphics: Graphics, border: float) : bool =
        this.process_(gameLayerList, index, graphics, border, this.SceneWindowWidth(), this.SceneWindowHeight())
    
    abstract process_ : gameLayerList: BasicArrayList * index: int * graphics: Graphics * border: float * sceneWidth: int * sceneHeight: int -> bool
    default this.process_(gameLayerList: BasicArrayList, index: int, graphics: Graphics, border: float, sceneWidth: int, sceneHeight: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable gameLayer : GDGameLayer = (box (gameLayerList.get(index)) :?> GDGameLayer)
        let mutable gdObject : GDObject = gameLayer.gdObject
        if (JR.same(gdObject, null)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            if float (float (gdObject.xP)) > (float (float (sceneWidth + gdObject.Width(graphics))) + border) then
                jret <- true
                jflow <- 1
            if jflow = 0 then
                if float (float (gdObject.yP)) > (float (float (sceneHeight + gdObject.Height(graphics))) + border) then
                    jret <- true
                    jflow <- 1
                if jflow = 0 then
                    if float (float (gdObject.yP + gdObject.Height(graphics))) < (-(border)) then
                        jret <- true
                        jflow <- 1
                    if jflow = 0 then
                        if float (float (gdObject.xP + gdObject.Width(graphics))) < (-(border)) then
                            jret <- true
                            jflow <- 1
                        if jflow = 0 then
                            jret <- false
                            jflow <- 1
        jret
    
    abstract SceneWindowWidth : unit -> int
    default this.SceneWindowWidth() : int =
        this.gdUtil.SceneWindowWidth()
    
    abstract SceneWindowHeight : unit -> int
    default this.SceneWindowHeight() : int =
        this.gdUtil.SceneWindowHeight()


