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
type GDSingleAnimationBehavior =
    inherit GDAnimationBehaviorBase
    [<DefaultValue(false)>] val mutable elapsedTime : int64
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDSingleAnimationBehavior
    static member instance with get() : GDSingleAnimationBehavior = (GDSingleAnimationBehavior.jclinit(); GDSingleAnimationBehavior.jcell_instance) and set (jvalue: GDSingleAnimationBehavior) = (GDSingleAnimationBehavior.jclinit(); GDSingleAnimationBehavior.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSingleAnimationBehavior.jclinitDone then
            GDSingleAnimationBehavior.jclinitDone <- true
            GDSingleAnimationBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        GDSingleAnimationBehavior.jcell_instance <- (new GDSingleAnimationBehavior())
        ()
    new () as this =
        { inherit GDAnimationBehaviorBase() }
        then
            this.jfields_GDSingleAnimationBehavior()
    member this.jfields_GDSingleAnimationBehavior() : unit =
        this.elapsedTime <- 0L
        ()
    
    static member getInstance() : GDSingleAnimationBehavior =
        GDSingleAnimationBehavior.instance
    
    override this.animate(gdObject: GDObject, initIndexedAnimationInterfaceArray: IndexedAnimation[], timeDelta: int64) : unit =
        try
            this.elapsedTime <- this.elapsedTime + timeDelta
            if this.elapsedTime > int64 (200L) then
                this.elapsedTime <- this.elapsedTime - int64 (200L)
                initIndexedAnimationInterfaceArray.[gdObject.animation].nextFrame()
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e)
            | _ -> reraise ()


