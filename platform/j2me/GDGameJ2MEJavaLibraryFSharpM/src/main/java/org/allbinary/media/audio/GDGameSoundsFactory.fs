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
type GDGameSoundsFactory =
    [<DefaultValue(false)>] static val mutable private jcell_STATIC : SoundsFactoryInterface
    static member STATIC with get() : SoundsFactoryInterface = (GDGameSoundsFactory.jclinit(); GDGameSoundsFactory.jcell_STATIC) and set (jvalue: SoundsFactoryInterface) = (GDGameSoundsFactory.jclinit(); GDGameSoundsFactory.jcell_STATIC <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameSoundsFactory.jclinitDone then
            GDGameSoundsFactory.jclinitDone <- true
            GDGameSoundsFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GDGameSoundsFactory.jcell_STATIC <- (new GDGameSounds())
        ()
    new () =
        {  }
    
    static member getInstance() : SoundsFactoryInterface =
        GDGameSoundsFactory.STATIC


