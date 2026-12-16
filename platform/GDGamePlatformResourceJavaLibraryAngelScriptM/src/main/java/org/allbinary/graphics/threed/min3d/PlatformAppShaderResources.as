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
// package org.allbinary.graphics.threed.min3d

class PlatformAppShaderResources : JObjectBase
{

    PlatformAppShaderResources@ jinit_PlatformAppShaderResources()
    {
        return this;
    }
    

    void add()
    {
    }
}

namespace PlatformAppShaderResources
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = PlatformAppShaderResources().jinit_PlatformAppShaderResources();
    }

    PlatformAppShaderResources@ jcell_instance;
    PlatformAppShaderResources@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(PlatformAppShaderResources@ value) property { jclinit(); @jcell_instance = value; }
    

    PlatformAppShaderResources@ getInstance()
    {
        return PlatformAppShaderResources::instance;
    }
}

