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
type GDSoftJoystickAnimationBehaviorBaseFactory =
    inherit GDAnimationBehaviorBaseFactory
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDSoftJoystickAnimationBehaviorBaseFactory
    static member instance with get() : GDSoftJoystickAnimationBehaviorBaseFactory = (GDSoftJoystickAnimationBehaviorBaseFactory.jclinit(); GDSoftJoystickAnimationBehaviorBaseFactory.jcell_instance) and set (jvalue: GDSoftJoystickAnimationBehaviorBaseFactory) = (GDSoftJoystickAnimationBehaviorBaseFactory.jclinit(); GDSoftJoystickAnimationBehaviorBaseFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSoftJoystickAnimationBehaviorBaseFactory.jclinitDone then GDSoftJoystickAnimationBehaviorBaseFactory.jclinitRun()
    static member private jclinitRun() : unit =
        GDSoftJoystickAnimationBehaviorBaseFactory.jclinitDone <- true
        try GDSoftJoystickAnimationBehaviorBaseFactory.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDSoftJoystickAnimationBehaviorBaseFactory.jcell_instance <- (new GDSoftJoystickAnimationBehaviorBaseFactory())
        ()
    new () =
        GDSoftJoystickAnimationBehaviorBaseFactory.jclinit()
        { inherit GDAnimationBehaviorBaseFactory() }
    
    static member getInstance() : GDAnimationBehaviorBaseFactory =
        GDSoftJoystickAnimationBehaviorBaseFactory.jclinit()
        GDSoftJoystickAnimationBehaviorBaseFactory.instance
    
    override this.create() : GDAnimationBehaviorBase =
        (new GDSoftJoystickAnimationBehavior())


