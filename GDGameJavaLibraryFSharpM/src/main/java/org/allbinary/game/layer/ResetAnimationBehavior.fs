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
type ResetAnimationBehavior =
    [<DefaultValue(false)>] static val mutable private jcell_instance : ResetAnimationBehavior
    static member instance with get() : ResetAnimationBehavior = (ResetAnimationBehavior.jclinit(); ResetAnimationBehavior.jcell_instance) and set (jvalue: ResetAnimationBehavior) = (ResetAnimationBehavior.jclinit(); ResetAnimationBehavior.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not ResetAnimationBehavior.jclinitDone then ResetAnimationBehavior.jclinitRun()
    static member private jclinitRun() : unit =
        ResetAnimationBehavior.jclinitDone <- true
        try ResetAnimationBehavior.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        ResetAnimationBehavior.jcell_instance <- (new ResetAnimationBehavior())
        ()
    new () =
        ResetAnimationBehavior.jclinit()
        {  }
    
    static member getInstance() : ResetAnimationBehavior =
        ResetAnimationBehavior.jclinit()
        ResetAnimationBehavior.instance
    
    abstract resetAnimation : indexedAnimationInterfaceArray: IndexedAnimation[] * animationIndex: int -> unit
    default this.resetAnimation(indexedAnimationInterfaceArray: IndexedAnimation[], animationIndex: int) : unit =
        indexedAnimationInterfaceArray.[animationIndex].setFrame(0)
        ()


