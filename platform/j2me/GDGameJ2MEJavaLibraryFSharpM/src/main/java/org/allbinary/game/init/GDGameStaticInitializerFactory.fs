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
type GDGameStaticInitializerFactory =
    inherit BasicBuildGameInitializerFactory
    [<DefaultValue(false)>] static val mutable private jcell_STATIC : GameInitializationInterface
    static member STATIC with get() : GameInitializationInterface = (GDGameStaticInitializerFactory.jclinit(); GDGameStaticInitializerFactory.jcell_STATIC) and set (jvalue: GameInitializationInterface) = (GDGameStaticInitializerFactory.jclinit(); GDGameStaticInitializerFactory.jcell_STATIC <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameStaticInitializerFactory.jclinitDone then
            GDGameStaticInitializerFactory.jclinitDone <- true
            GDGameStaticInitializerFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GDGameStaticInitializerFactory.jcell_STATIC <- (new J2MEGDGameStaticInitializer(([| (new GDGameJ2MEEarlyResourceInitialization()); (new GDGameResourceInitialization()); (new GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization()); (new GDGameJ2MEAnimationInterfaceFactoryResourceInitialization()) |] : ResourceInitialization[]), 15))
        ()
    new () =
        { inherit BasicBuildGameInitializerFactory() }
    
    override this.getInstance() : GameInitializationInterface =
        GDGameStaticInitializerFactory.STATIC


