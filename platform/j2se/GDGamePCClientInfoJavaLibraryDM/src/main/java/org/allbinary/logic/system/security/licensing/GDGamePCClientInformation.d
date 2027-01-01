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
module org_allbinary_logic_system_security_licensing_GDGamePCClientInformation;

import jall;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_game_canvas_GDGameSoftwareInfo;
static import org_allbinary_logic_system_security_licensing_AbeClientInformation;

class GDGamePCClientInformation : org_allbinary_logic_system_security_licensing_AbeClientInformation.AbeClientInformation
{
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias GDGameSoftwareInfo = org_allbinary_game_canvas_GDGameSoftwareInfo.GDGameSoftwareInfo;
    alias AbeClientInformation = org_allbinary_logic_system_security_licensing_AbeClientInformation.AbeClientInformation;
    private static __gshared GDGamePCClientInformation jcell_instance;
    static ref GDGamePCClientInformation instance() { jclinit(); return jcell_instance; }
    enum string PC_DESC = "PC";
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDGamePCClientInformation();
}
    

    this()
    {
        super(jnonNull(jstr(GDGameSoftwareInfo.getInstance().getName()) ~ jstr(GDGamePCClientInformation.PC_DESC)), GDGameSoftwareInfo.getInstance().getVersion(), jnonNull(jstr(GDGameSoftwareInfo.getInstance().getName()) ~ jstr(GDGamePCClientInformation.PC_DESC) ~ jstr(CommonSeps.getInstance().SPACE) ~ jstr(GDGameSoftwareInfo.getInstance().getVersion())), GDGameSoftwareInfo.getInstance().toShortString());
    }
}

