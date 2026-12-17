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
type PlatformAppShaderResources =
    [<DefaultValue(false)>] static val mutable private jcell_instance : PlatformAppShaderResources
    static member instance with get() : PlatformAppShaderResources = (PlatformAppShaderResources.jclinit(); PlatformAppShaderResources.jcell_instance) and set (jvalue: PlatformAppShaderResources) = (PlatformAppShaderResources.jclinit(); PlatformAppShaderResources.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not PlatformAppShaderResources.jclinitDone then
            PlatformAppShaderResources.jclinitDone <- true
            PlatformAppShaderResources.jclinitBody()
    static member private jclinitBody() : unit =
        PlatformAppShaderResources.jcell_instance <- (new PlatformAppShaderResources())
        ()
    new () =
        {  }
    
    static member getInstance() : PlatformAppShaderResources =
        PlatformAppShaderResources.instance
    
    abstract add : unit -> unit
    default this.add() : unit =
        ()


