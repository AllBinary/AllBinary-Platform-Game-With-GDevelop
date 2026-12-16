/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_project_GDProjectBehaviorsSharedData;

import jall;
static import org_allbinary_logic_string_StringUtil;

class GDProjectBehaviorsSharedData : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    string type;
    private static __gshared GDProjectBehaviorsSharedData jcell_NULL_GDBEHAVIORSHAREDDATA;
    static ref GDProjectBehaviorsSharedData NULL_GDBEHAVIORSHAREDDATA() { jclinit(); return jcell_NULL_GDBEHAVIORSHAREDDATA; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GDBEHAVIORSHAREDDATA = new GDProjectBehaviorsSharedData(StringUtil.getInstance().NULL_STRING);
}
    

    this(string type)
    {
        this.type = type;
    }
}

