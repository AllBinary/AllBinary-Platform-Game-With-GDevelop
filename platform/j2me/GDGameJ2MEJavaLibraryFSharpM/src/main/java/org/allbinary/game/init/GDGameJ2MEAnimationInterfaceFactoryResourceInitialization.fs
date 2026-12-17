namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
type GDGameJ2MEAnimationInterfaceFactoryResourceInitialization =
    inherit ResourceInitialization
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.jclinitDone then
            GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.jclinitDone <- true
            GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new () =
        { inherit ResourceInitialization() }
    
    override this.init() : unit =
        ignore (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.createFactory()))
        ignore (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add((new GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS))))
        ignore (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add((new TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory())))
        ignore (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add((new GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory())))
        ()


