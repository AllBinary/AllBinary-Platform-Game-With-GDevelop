/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_project_GDProjectBehavior;

import jall;
static import org_allbinary_logic_string_StringUtil;

class GDProjectBehavior : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    string type;
    private static __gshared GDProjectBehavior jcell_NULL_GDBEHAVIOR;
    static ref GDProjectBehavior NULL_GDBEHAVIOR() { jclinit(); return jcell_NULL_GDBEHAVIOR; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GDBEHAVIOR = new GDProjectBehavior(StringUtil.getInstance().NULL_STRING);
}
    

    this(string type)
    {
        this.type = type;
    }
}

