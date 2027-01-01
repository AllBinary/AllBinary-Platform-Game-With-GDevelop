/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_event_builtin_GDEventFactory;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_gdevelop_json_event_GDEvent;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_event_builtin_GDEventTypeFactory;
static import org_allbinary_gdevelop_json_event_builtin_GDWhileEvent;
static import org_allbinary_gdevelop_json_event_builtin_GDStandardEvent;
static import org_allbinary_gdevelop_json_event_builtin_GDRepeatEvent;
static import org_allbinary_gdevelop_json_event_builtin_GDLinkEvent;
static import org_allbinary_gdevelop_json_event_builtin_GDGroupEvent;
static import org_allbinary_gdevelop_json_event_builtin_GDForEachChildVariableEvent;
static import org_allbinary_gdevelop_json_event_builtin_GDForEachEvent;
static import org_allbinary_gdevelop_json_event_builtin_GDCommentEvent;

class GDEventFactory : JObjectBase
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias GDEvent = org_allbinary_gdevelop_json_event_GDEvent.GDEvent;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDEventTypeFactory = org_allbinary_gdevelop_json_event_builtin_GDEventTypeFactory.GDEventTypeFactory;
    alias GDWhileEvent = org_allbinary_gdevelop_json_event_builtin_GDWhileEvent.GDWhileEvent;
    alias GDStandardEvent = org_allbinary_gdevelop_json_event_builtin_GDStandardEvent.GDStandardEvent;
    alias GDRepeatEvent = org_allbinary_gdevelop_json_event_builtin_GDRepeatEvent.GDRepeatEvent;
    alias GDLinkEvent = org_allbinary_gdevelop_json_event_builtin_GDLinkEvent.GDLinkEvent;
    alias GDGroupEvent = org_allbinary_gdevelop_json_event_builtin_GDGroupEvent.GDGroupEvent;
    alias GDForEachChildVariableEvent = org_allbinary_gdevelop_json_event_builtin_GDForEachChildVariableEvent.GDForEachChildVariableEvent;
    alias GDForEachEvent = org_allbinary_gdevelop_json_event_builtin_GDForEachEvent.GDForEachEvent;
    alias GDCommentEvent = org_allbinary_gdevelop_json_event_builtin_GDCommentEvent.GDCommentEvent;
    private static __gshared GDEventFactory jcell_instance;
    private static ref GDEventFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDEventFactory();
}
    

    static GDEventFactory getInstance()
    {
        return GDEventFactory.instance;
    }
    

    GDEvent create(JSONObject jsonObject)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        GDEventTypeFactory eventTypeFactory = GDEventTypeFactory.getInstance();
        string type = jsonObject.getString(gdProjectStrings.TYPE);
        if (jstring_equals("BuiltinCommonInstructions::JsCode", type)) {
            return new GDEvent(type, jsonObject);
        }
        type = eventTypeFactory.get(type);
        if (type == eventTypeFactory.COMMENT) {
            return new GDCommentEvent(type, jsonObject);
        } else if (type == eventTypeFactory.FOR_EACH) {
            return new GDForEachEvent(type, jsonObject);
        } else if (type == eventTypeFactory.FOR_EACH_CHILD) {
            return new GDForEachChildVariableEvent(type, jsonObject);
        } else if (type == eventTypeFactory.GROUP) {
            return new GDGroupEvent(type, jsonObject);
        } else if (type == eventTypeFactory.LINK) {
            return new GDLinkEvent(type, jsonObject);
        } else if (type == eventTypeFactory.REPEAT) {
            return new GDRepeatEvent(type, jsonObject);
        } else if (type == eventTypeFactory.STANDARD) {
            return new GDStandardEvent(type, jsonObject);
        } else if (type == eventTypeFactory.WHILE) {
            return new GDWhileEvent(type, jsonObject);
        }
        return GDEvent.NULL_GDEVENT;
    }
}

