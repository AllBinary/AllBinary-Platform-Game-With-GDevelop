/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_event_builtin_GDIncludeConfigFactory;

import jall;

class GDIncludeConfigFactory : JObjectBase
{
    int INCLUDE_ALL = 0;
    int INCLUDE_EVENTS_GROUP = 1;
    private static __gshared GDIncludeConfigFactory jcell_instance;
    private static ref GDIncludeConfigFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDIncludeConfigFactory();
}
    

    static GDIncludeConfigFactory getInstance()
    {
        return GDIncludeConfigFactory.instance;
    }
}

