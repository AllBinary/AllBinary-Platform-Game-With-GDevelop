/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_event_GDEvent;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_logic_string_StringUtil;
static import org_json_JSONObject;

class GDEvent : JObjectBase
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias JSONObject = org_json_JSONObject.JSONObject;
    string type;
    private static __gshared GDEvent jcell_NULL_GDEVENT;
    static ref GDEvent NULL_GDEVENT() { jclinit(); return jcell_NULL_GDEVENT; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GDEVENT = new GDEvent(StringUtil.getInstance().NULL_STRING, JSONObject.NULL_JSONOBJECT);
}
    

    this(string type, JSONObject jsonObject)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.type = type;
    }
}

