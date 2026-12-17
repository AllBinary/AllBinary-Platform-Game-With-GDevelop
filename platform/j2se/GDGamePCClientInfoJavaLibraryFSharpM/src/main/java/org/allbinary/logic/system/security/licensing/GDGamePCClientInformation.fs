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

[<JavaTypeName("org.allbinary.logic.system.security.licensing.GDGamePCClientInformation")>]
[<AllowNullLiteral>]
type GDGamePCClientInformation =
    inherit AbeClientInformation
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDGamePCClientInformation
    static member instance with get() : GDGamePCClientInformation = (GDGamePCClientInformation.jclinit(); GDGamePCClientInformation.jcell_instance) and set (jvalue: GDGamePCClientInformation) = (GDGamePCClientInformation.jclinit(); GDGamePCClientInformation.jcell_instance <- jvalue)
    static member PC_DESC : string = "PC"
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGamePCClientInformation.jclinitDone then
            GDGamePCClientInformation.jclinitDone <- true
            GDGamePCClientInformation.jclinitBody()
    static member private jclinitBody() : unit =
        GDGamePCClientInformation.jcell_instance <- (new GDGamePCClientInformation())
        ()
    
    new () as this =
        { inherit AbeClientInformation((JR.nn(GDGameSoftwareInfo.getInstance().getName()) + JR.nn(GDGamePCClientInformation.PC_DESC)), GDGameSoftwareInfo.getInstance().getVersion(), (JR.nn(JR.nn(JR.nn(GDGameSoftwareInfo.getInstance().getName()) + JR.nn(GDGamePCClientInformation.PC_DESC)) + JR.nn(CommonSeps.getInstance().SPACE)) + JR.nn(GDGameSoftwareInfo.getInstance().getVersion())), GDGameSoftwareInfo.getInstance().toShortString()) }
        then JR.javaConstructor(this, typeof<GDGamePCClientInformation>, fun () ->
            ())


