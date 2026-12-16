/*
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
 */
// Generated Code Do Not Modify
module org_allbinary_logic_system_security_licensing_GDGameClientInformationInterfaceFactory;

import jall;
static import org_allbinary_logic_system_security_licensing_ClientInformationFactory;
static import org_allbinary_logic_system_security_licensing_GDGamePCClientInformation;
static import org_allbinary_logic_system_security_licensing_ClientInformation;

class GDGameClientInformationInterfaceFactory : org_allbinary_logic_system_security_licensing_ClientInformationFactory.ClientInformationFactory
{
    alias ClientInformationFactory = org_allbinary_logic_system_security_licensing_ClientInformationFactory.ClientInformationFactory;
    alias GDGamePCClientInformation = org_allbinary_logic_system_security_licensing_GDGamePCClientInformation.GDGamePCClientInformation;
    alias ClientInformation = org_allbinary_logic_system_security_licensing_ClientInformation.ClientInformation;
    private static __gshared ClientInformationFactory jcell_instance;
    private static ref ClientInformationFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDGameClientInformationInterfaceFactory();
}
    static if (__traits(hasMember, org_allbinary_logic_system_security_licensing_ClientInformationFactory.ClientInformationFactory, "getInstance") && __traits(getOverloads, org_allbinary_logic_system_security_licensing_ClientInformationFactory.ClientInformationFactory, "getInstance").length > 0) alias getInstance = org_allbinary_logic_system_security_licensing_ClientInformationFactory.ClientInformationFactory.getInstance;
    

    static ClientInformationFactory getFactoryInstance()
    {
        return GDGameClientInformationInterfaceFactory.instance;
    }
    

    override ClientInformation getInstance()
    {
        return GDGamePCClientInformation.instance;
    }
}

