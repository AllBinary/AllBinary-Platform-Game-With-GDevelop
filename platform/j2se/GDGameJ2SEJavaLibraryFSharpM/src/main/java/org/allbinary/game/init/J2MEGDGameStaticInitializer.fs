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
type J2MEGDGameStaticInitializer =
    inherit GDGameStaticInitializer
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not J2MEGDGameStaticInitializer.jclinitDone then
            J2MEGDGameStaticInitializer.jclinitDone <- true
            J2MEGDGameStaticInitializer.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (resourceInitializationArray: ResourceInitialization[], portion: int) =
        { inherit GDGameStaticInitializer(resourceInitializationArray, portion) }
    
    abstract initFeatureResources : unit -> unit
    default this.initFeatureResources() : unit =
        ignore (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add((new GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS))))
        ()


