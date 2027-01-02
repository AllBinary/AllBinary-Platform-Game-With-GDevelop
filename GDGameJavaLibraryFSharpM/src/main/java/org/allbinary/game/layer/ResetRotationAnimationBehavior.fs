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
type ResetRotationAnimationBehavior =
    inherit ResetAnimationBehavior
    [<DefaultValue(false)>] val mutable frameUtil : FrameUtil
    [<DefaultValue(false)>] static val mutable private jcell_instance : ResetRotationAnimationBehavior
    static member instance with get() : ResetRotationAnimationBehavior = (ResetRotationAnimationBehavior.jclinit(); ResetRotationAnimationBehavior.jcell_instance) and set (jvalue: ResetRotationAnimationBehavior) = (ResetRotationAnimationBehavior.jclinit(); ResetRotationAnimationBehavior.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not ResetRotationAnimationBehavior.jclinitDone then ResetRotationAnimationBehavior.jclinitRun()
    static member private jclinitRun() : unit =
        ResetRotationAnimationBehavior.jclinitDone <- true
        try ResetRotationAnimationBehavior.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        ResetRotationAnimationBehavior.jcell_instance <- (new ResetRotationAnimationBehavior())
        ()
    new () as this =
        ResetRotationAnimationBehavior.jclinit()
        { inherit ResetAnimationBehavior() }
        then
            this.jfields_ResetRotationAnimationBehavior()
    member this.jfields_ResetRotationAnimationBehavior() : unit =
        this.frameUtil <- FrameUtil.getInstance()
        ()
    
    static member getInstance() : ResetRotationAnimationBehavior =
        ResetRotationAnimationBehavior.jclinit()
        ResetRotationAnimationBehavior.instance
    
    override this.resetAnimation(indexedAnimationInterfaceArray: IndexedAnimation[], animationIndex: int) : unit =
        indexedAnimationInterfaceArray.[animationIndex].setFrame(this.frameUtil.getFrameForAngle(int16 (0), 1))
        ()


