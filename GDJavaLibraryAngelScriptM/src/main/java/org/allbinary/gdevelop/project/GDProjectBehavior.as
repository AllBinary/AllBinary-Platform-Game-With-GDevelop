/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.project

class GDProjectBehavior : JObjectBase
{
    string type;
    

    GDProjectBehavior@ jinit_GDProjectBehavior(string type)
    {
        this.type = type;
        return this;
    }
}

namespace GDProjectBehavior
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_GDBEHAVIOR = GDProjectBehavior().jinit_GDProjectBehavior(StringUtil::getInstance().NULL_STRING);
    }

    GDProjectBehavior@ jcell_NULL_GDBEHAVIOR;
    GDProjectBehavior@ get_NULL_GDBEHAVIOR() property { jclinit(); return jcell_NULL_GDBEHAVIOR; }
    void set_NULL_GDBEHAVIOR(GDProjectBehavior@ value) property { jclinit(); @jcell_NULL_GDBEHAVIOR = value; }
}

