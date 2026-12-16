/*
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
 */
// Generated Code Do Not Modify
module org_allbinary_graphics_threed_min3d_PlatformAppShaderResources;

import jall;

class PlatformAppShaderResources : JObjectBase
{
    private static __gshared PlatformAppShaderResources jcell_instance;
    private static ref PlatformAppShaderResources instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PlatformAppShaderResources();
}
    

    static PlatformAppShaderResources getInstance()
    {
        return PlatformAppShaderResources.instance;
    }
    

    void add()
    {
    }
}

