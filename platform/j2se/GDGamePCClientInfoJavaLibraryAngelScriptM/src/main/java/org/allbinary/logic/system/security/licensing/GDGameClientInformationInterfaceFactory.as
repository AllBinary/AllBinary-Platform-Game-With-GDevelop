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
// package org.allbinary.logic.system.security.licensing

class GDGameClientInformationInterfaceFactory : ClientInformationFactory
{

    GDGameClientInformationInterfaceFactory@ jinit_GDGameClientInformationInterfaceFactory()
    {
        this.jinit_ClientInformationFactory();
        return this;
    }
    

    ClientInformation@ getInstance()
    {
        return GDGamePCClientInformation::instance;
    }
}

namespace GDGameClientInformationInterfaceFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDGameClientInformationInterfaceFactory().jinit_GDGameClientInformationInterfaceFactory();
    }

    ClientInformationFactory@ jcell_instance;
    ClientInformationFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ClientInformationFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    ClientInformationFactory@ getFactoryInstance()
    {
        return GDGameClientInformationInterfaceFactory::instance;
    }
}

