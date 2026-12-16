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

class GDGamePCClientInformation : AbeClientInformation
{
    

    GDGamePCClientInformation@ jinit_GDGamePCClientInformation()
    {
        this.jinit_AbeClientInformation(GDGameSoftwareInfo::getInstance().getName() + GDGamePCClientInformation::PC_DESC, GDGameSoftwareInfo::getInstance().getVersion(), GDGameSoftwareInfo::getInstance().getName() + GDGamePCClientInformation::PC_DESC + jstr(CommonSeps::getInstance().SPACE) + jstr(GDGameSoftwareInfo::getInstance().getVersion()), GDGameSoftwareInfo::getInstance().toShortString());
        return this;
    }
}

namespace GDGamePCClientInformation
{
    const string PC_DESC = "PC";

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDGamePCClientInformation().jinit_GDGamePCClientInformation();
        
    }

    GDGamePCClientInformation@ jcell_instance;
    GDGamePCClientInformation@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDGamePCClientInformation@ value) property { jclinit(); @jcell_instance = value; }
}

