namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
type NativeBareMain =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not NativeBareMain.jclinitDone then
            NativeBareMain.jclinitDone <- true
            NativeBareMain.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }
    
    static member main(args: string[]) : unit =
        BareMain.main2(args, "GDGameDesktopMIDlet", "/gd_icon.ico", 1280, 720, false, false)
        ()
