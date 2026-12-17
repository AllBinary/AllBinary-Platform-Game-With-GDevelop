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
type GDSliderAnimationBehaviorFactory =
    inherit GDAnimationBehaviorBaseFactory
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDSliderAnimationBehaviorFactory
    static member instance with get() : GDSliderAnimationBehaviorFactory = (GDSliderAnimationBehaviorFactory.jclinit(); GDSliderAnimationBehaviorFactory.jcell_instance) and set (jvalue: GDSliderAnimationBehaviorFactory) = (GDSliderAnimationBehaviorFactory.jclinit(); GDSliderAnimationBehaviorFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSliderAnimationBehaviorFactory.jclinitDone then
            GDSliderAnimationBehaviorFactory.jclinitDone <- true
            GDSliderAnimationBehaviorFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GDSliderAnimationBehaviorFactory.jcell_instance <- (new GDSliderAnimationBehaviorFactory())
        ()
    new () =
        { inherit GDAnimationBehaviorBaseFactory() }
    
    static member getInstance() : GDSliderAnimationBehaviorFactory =
        GDSliderAnimationBehaviorFactory.instance
    
    override this.create() : GDAnimationBehaviorBase =
        (new GDSliderAnimationBehavior())


