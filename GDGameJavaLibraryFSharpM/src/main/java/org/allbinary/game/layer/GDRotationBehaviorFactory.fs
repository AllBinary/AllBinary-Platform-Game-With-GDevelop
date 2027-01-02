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
type GDRotationBehaviorFactory =
    inherit GDAnimationBehaviorBaseFactory
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDRotationBehaviorFactory
    static member instance with get() : GDRotationBehaviorFactory = (GDRotationBehaviorFactory.jclinit(); GDRotationBehaviorFactory.jcell_instance) and set (jvalue: GDRotationBehaviorFactory) = (GDRotationBehaviorFactory.jclinit(); GDRotationBehaviorFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDRotationBehaviorFactory.jclinitDone then GDRotationBehaviorFactory.jclinitRun()
    static member private jclinitRun() : unit =
        GDRotationBehaviorFactory.jclinitDone <- true
        try GDRotationBehaviorFactory.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDRotationBehaviorFactory.jcell_instance <- (new GDRotationBehaviorFactory())
        ()
    new () =
        GDRotationBehaviorFactory.jclinit()
        { inherit GDAnimationBehaviorBaseFactory() }
    
    static member getInstance() : GDAnimationBehaviorBaseFactory =
        GDRotationBehaviorFactory.jclinit()
        GDRotationBehaviorFactory.instance
    
    override this.create() : GDAnimationBehaviorBase =
        (new GDRotationBehavior())


