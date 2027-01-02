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
type GDIndividualAnimationBehaviorFactory =
    inherit GDAnimationBehaviorBaseFactory
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDIndividualAnimationBehaviorFactory
    static member instance with get() : GDIndividualAnimationBehaviorFactory = (GDIndividualAnimationBehaviorFactory.jclinit(); GDIndividualAnimationBehaviorFactory.jcell_instance) and set (jvalue: GDIndividualAnimationBehaviorFactory) = (GDIndividualAnimationBehaviorFactory.jclinit(); GDIndividualAnimationBehaviorFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDIndividualAnimationBehaviorFactory.jclinitDone then GDIndividualAnimationBehaviorFactory.jclinitRun()
    static member private jclinitRun() : unit =
        GDIndividualAnimationBehaviorFactory.jclinitDone <- true
        try GDIndividualAnimationBehaviorFactory.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDIndividualAnimationBehaviorFactory.jcell_instance <- (new GDIndividualAnimationBehaviorFactory())
        ()
    new () =
        GDIndividualAnimationBehaviorFactory.jclinit()
        { inherit GDAnimationBehaviorBaseFactory() }
    
    static member getInstance() : GDAnimationBehaviorBaseFactory =
        GDIndividualAnimationBehaviorFactory.jclinit()
        GDIndividualAnimationBehaviorFactory.instance
    
    override this.create() : GDAnimationBehaviorBase =
        (new GDIndividualAnimationBehavior())


