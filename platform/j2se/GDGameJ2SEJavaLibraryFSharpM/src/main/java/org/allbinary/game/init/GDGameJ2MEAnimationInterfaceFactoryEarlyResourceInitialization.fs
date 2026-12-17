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
type GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization =
    inherit ResourceInitialization
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.jclinitDone then
            GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.jclinitDone <- true
            GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new () =
        { inherit ResourceInitialization() }
    
    override this.init() : unit =
        let mutable featuredAnimationInterfaceFactoryInterfaceFactory : FeaturedAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()
        ignore (featuredAnimationInterfaceFactoryInterfaceFactory.add((new GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS))))
        ignore (featuredAnimationInterfaceFactoryInterfaceFactory.add((new GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory())))
        ()


