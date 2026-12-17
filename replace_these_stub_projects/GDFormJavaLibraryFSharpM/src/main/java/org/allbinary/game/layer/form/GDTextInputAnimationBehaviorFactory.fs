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
type GDTextInputAnimationBehaviorFactory =
    inherit GDAnimationBehaviorBaseFactory
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDTextInputAnimationBehaviorFactory
    static member instance with get() : GDTextInputAnimationBehaviorFactory = (GDTextInputAnimationBehaviorFactory.jclinit(); GDTextInputAnimationBehaviorFactory.jcell_instance) and set (jvalue: GDTextInputAnimationBehaviorFactory) = (GDTextInputAnimationBehaviorFactory.jclinit(); GDTextInputAnimationBehaviorFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDTextInputAnimationBehaviorFactory.jclinitDone then
            GDTextInputAnimationBehaviorFactory.jclinitDone <- true
            GDTextInputAnimationBehaviorFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GDTextInputAnimationBehaviorFactory.jcell_instance <- (new GDTextInputAnimationBehaviorFactory())
        ()
    new () =
        { inherit GDAnimationBehaviorBaseFactory() }
    
    static member getInstance() : GDTextInputAnimationBehaviorFactory =
        GDTextInputAnimationBehaviorFactory.instance
    
    override this.create() : GDAnimationBehaviorBase =
        (new GDTextInputAnimationBehavior())


