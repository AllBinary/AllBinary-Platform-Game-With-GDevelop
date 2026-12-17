namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDPlatformExtension =
    inherit GDBehaviorMetadata
    [<DefaultValue(false)>] val mutable NAMESPACE_SEP : string
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDPlatformExtension
    static member instance with get() : GDPlatformExtension = (GDPlatformExtension.jclinit(); GDPlatformExtension.jcell_instance) and set (jvalue: GDPlatformExtension) = (GDPlatformExtension.jclinit(); GDPlatformExtension.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPlatformExtension.jclinitDone then
            GDPlatformExtension.jclinitDone <- true
            GDPlatformExtension.jclinitBody()
    static member private jclinitBody() : unit =
        GDPlatformExtension.jcell_instance <- (new GDPlatformExtension())
        ()
    member this.jfields_GDPlatformExtension() : unit =
        this.NAMESPACE_SEP <- "::"
        ()
    
    static member getInstance() : GDPlatformExtension =
        GDPlatformExtension.instance
    
    new () as this =
        { inherit GDBehaviorMetadata(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, GDProjectBehavior.NULL_GDBEHAVIOR, GDProjectBehaviorsSharedData.NULL_GDBEHAVIORSHAREDDATA) }
        then
            this.jfields_GDPlatformExtension()


