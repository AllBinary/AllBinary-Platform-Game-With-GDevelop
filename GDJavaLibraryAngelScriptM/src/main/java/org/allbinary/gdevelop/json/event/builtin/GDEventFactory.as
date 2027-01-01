/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

class GDEventFactory : JObjectBase
{

    GDEventFactory@ jinit_GDEventFactory()
    {
        return this;
    }
    

    GDEvent@ create(JSONObject@ jsonObject)
    {
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        GDEventTypeFactory@ eventTypeFactory = GDEventTypeFactory::getInstance();
        string type = jsonObject.getString(gdProjectStrings.TYPE);
        if (("BuiltinCommonInstructions::JsCode" == type)) {
            return GDEvent().jinit_GDEvent(type, jsonObject);
        }
        type = eventTypeFactory.get(type);
        if (type == eventTypeFactory.COMMENT) {
            return GDCommentEvent().jinit_GDCommentEvent(type, jsonObject);
        } else if (type == eventTypeFactory.FOR_EACH) {
            return GDForEachEvent().jinit_GDForEachEvent(type, jsonObject);
        } else if (type == eventTypeFactory.FOR_EACH_CHILD) {
            return GDForEachChildVariableEvent().jinit_GDForEachChildVariableEvent(type, jsonObject);
        } else if (type == eventTypeFactory.GROUP) {
            return GDGroupEvent().jinit_GDGroupEvent(type, jsonObject);
        } else if (type == eventTypeFactory.LINK) {
            return GDLinkEvent().jinit_GDLinkEvent(type, jsonObject);
        } else if (type == eventTypeFactory.REPEAT) {
            return GDRepeatEvent().jinit_GDRepeatEvent(type, jsonObject);
        } else if (type == eventTypeFactory.STANDARD) {
            return GDStandardEvent().jinit_GDStandardEvent(type, jsonObject);
        } else if (type == eventTypeFactory.WHILE) {
            return GDWhileEvent().jinit_GDWhileEvent(type, jsonObject);
        }
        return GDEvent::NULL_GDEVENT;
    }
}

namespace GDEventFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDEventFactory().jinit_GDEventFactory();
    }

    GDEventFactory@ jcell_instance;
    GDEventFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDEventFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GDEventFactory@ getInstance()
    {
        return GDEventFactory::instance;
    }
}

