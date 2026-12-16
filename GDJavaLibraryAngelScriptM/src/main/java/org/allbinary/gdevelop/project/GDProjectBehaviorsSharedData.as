/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.project

class GDProjectBehaviorsSharedData : JObjectBase
{
    string type;
    

    GDProjectBehaviorsSharedData@ jinit_GDProjectBehaviorsSharedData(string type)
    {
        this.type = type;
        return this;
    }
}

namespace GDProjectBehaviorsSharedData
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_GDBEHAVIORSHAREDDATA = GDProjectBehaviorsSharedData().jinit_GDProjectBehaviorsSharedData(StringUtil::getInstance().NULL_STRING);
    }

    GDProjectBehaviorsSharedData@ jcell_NULL_GDBEHAVIORSHAREDDATA;
    GDProjectBehaviorsSharedData@ get_NULL_GDBEHAVIORSHAREDDATA() property { jclinit(); return jcell_NULL_GDBEHAVIORSHAREDDATA; }
    void set_NULL_GDBEHAVIORSHAREDDATA(GDProjectBehaviorsSharedData@ value) property { jclinit(); @jcell_NULL_GDBEHAVIORSHAREDDATA = value; }
}

