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
type GDGameStaticInitializer =
    inherit CommonGameInitialization
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameStaticInitializer.jclinitDone then
            GDGameStaticInitializer.jclinitDone <- true
            GDGameStaticInitializer.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (resourceInitializationArray: ResourceInitialization[], portion: int) =
        { inherit CommonGameInitialization(resourceInitializationArray, portion) }
    
    override this.initGame() : unit =
        ()


