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
type GDAnimationBehaviorBaseFactory =
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDAnimationBehaviorBaseFactory
    static member instance with get() : GDAnimationBehaviorBaseFactory = (GDAnimationBehaviorBaseFactory.jclinit(); GDAnimationBehaviorBaseFactory.jcell_instance) and set (jvalue: GDAnimationBehaviorBaseFactory) = (GDAnimationBehaviorBaseFactory.jclinit(); GDAnimationBehaviorBaseFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDAnimationBehaviorBaseFactory.jclinitDone then
            GDAnimationBehaviorBaseFactory.jclinitDone <- true
            GDAnimationBehaviorBaseFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GDAnimationBehaviorBaseFactory.jcell_instance <- (new GDAnimationBehaviorBaseFactory())
        ()
    new () =
        {  }
    
    static member getInstance() : GDAnimationBehaviorBaseFactory =
        GDAnimationBehaviorBaseFactory.instance
    
    abstract create : unit -> GDAnimationBehaviorBase
    default this.create() : GDAnimationBehaviorBase =
        GDAnimationBehaviorBase.getInstance()


