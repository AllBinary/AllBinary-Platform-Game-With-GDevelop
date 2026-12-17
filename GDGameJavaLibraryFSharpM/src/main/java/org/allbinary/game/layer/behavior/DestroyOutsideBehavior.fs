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
    [<DefaultValue(false)>] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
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
        this.gameTickDisplayInfoSingleton <- GameTickDisplayInfoSingleton.getInstance()
        ()
    
    override this.process_(gameLayerList: BasicArrayList, index: int, graphics: Graphics) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable gameLayer : GDGameLayer = (box (gameLayerList.get(index)) :?> GDGameLayer)
        let mutable gdObject : GDObject = gameLayer.gdObject
        if (JR.same(gdObject, null)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            if gdObject.xP > (this.SceneWindowWidth() + gdObject.Width(graphics)) then
                jret <- true
                jflow <- 1
            if jflow = 0 then
                if gdObject.yP > (this.SceneWindowHeight() + gdObject.Width(graphics)) then
                    jret <- true
                    jflow <- 1
                if jflow = 0 then
                    if gdObject.yP < (-(gdObject.Width(graphics))) then
                        jret <- true
                        jflow <- 1
                    if jflow = 0 then
                        if gdObject.xP < (-(gdObject.Height(graphics))) then
                            jret <- true
                            jflow <- 1
                        if jflow = 0 then
                            jret <- false
                            jflow <- 1
        jret
    
    abstract SceneWindowWidth : unit -> int
    default this.SceneWindowWidth() : int =
        this.gameTickDisplayInfoSingleton.getLastWidth()
    
    abstract SceneWindowHeight : unit -> int
    default this.SceneWindowHeight() : int =
        this.gameTickDisplayInfoSingleton.getLastHeight()


