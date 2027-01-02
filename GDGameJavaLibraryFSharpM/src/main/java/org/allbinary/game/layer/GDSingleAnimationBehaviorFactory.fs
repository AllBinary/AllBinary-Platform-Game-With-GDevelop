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
type GDSingleAnimationBehaviorFactory =
    inherit GDAnimationBehaviorBaseFactory
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDSingleAnimationBehaviorFactory
    static member instance with get() : GDSingleAnimationBehaviorFactory = (GDSingleAnimationBehaviorFactory.jclinit(); GDSingleAnimationBehaviorFactory.jcell_instance) and set (jvalue: GDSingleAnimationBehaviorFactory) = (GDSingleAnimationBehaviorFactory.jclinit(); GDSingleAnimationBehaviorFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSingleAnimationBehaviorFactory.jclinitDone then GDSingleAnimationBehaviorFactory.jclinitRun()
    static member private jclinitRun() : unit =
        GDSingleAnimationBehaviorFactory.jclinitDone <- true
        try GDSingleAnimationBehaviorFactory.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDSingleAnimationBehaviorFactory.jcell_instance <- (new GDSingleAnimationBehaviorFactory())
        ()
    new () =
        GDSingleAnimationBehaviorFactory.jclinit()
        { inherit GDAnimationBehaviorBaseFactory() }
    
    static member getInstance() : GDAnimationBehaviorBaseFactory =
        GDSingleAnimationBehaviorFactory.jclinit()
        GDSingleAnimationBehaviorFactory.instance
    
    override this.create() : GDAnimationBehaviorBase =
        (new GDSingleAnimationBehavior())


