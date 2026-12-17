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
type GDGameClientInformationInterfaceFactory =
    inherit ClientInformationFactory
    [<DefaultValue(false)>] static val mutable private jcell_instance : ClientInformationFactory
    static member instance with get() : ClientInformationFactory = (GDGameClientInformationInterfaceFactory.jclinit(); GDGameClientInformationInterfaceFactory.jcell_instance) and set (jvalue: ClientInformationFactory) = (GDGameClientInformationInterfaceFactory.jclinit(); GDGameClientInformationInterfaceFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameClientInformationInterfaceFactory.jclinitDone then
            GDGameClientInformationInterfaceFactory.jclinitDone <- true
            GDGameClientInformationInterfaceFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GDGameClientInformationInterfaceFactory.jcell_instance <- (new GDGameClientInformationInterfaceFactory())
        ()
    new () =
        { inherit ClientInformationFactory() }
    
    static member getFactoryInstance() : ClientInformationFactory =
        GDGameClientInformationInterfaceFactory.instance
    
    override this.getInstance() : ClientInformation =
        GDGamePCClientInformation.instance


