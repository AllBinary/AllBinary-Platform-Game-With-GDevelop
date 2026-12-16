/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
module org_allbinary_game_configuration_persistance_GDStructure;

import jall;

class GDStructure : JObjectBase
{
    int Size = -1;
    private static __gshared GDStructure jcell_instance;
    private static ref GDStructure instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDStructure();
}
    

    static GDStructure getInstance()
    {
        return GDStructure.instance;
    }
    

    int getJSONType()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    string toJSONAsString()
    {
        throw jthrowable(new JRuntimeException());
    }
}

