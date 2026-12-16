/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event

class GDEvent : JObjectBase
{
    string type;
    

    GDEvent@ jinit_GDEvent(string type, JSONObject@ jsonObject)
    {
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        this.type = type;
        return this;
    }
}

namespace GDEvent
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_GDEVENT = GDEvent().jinit_GDEvent(StringUtil::getInstance().NULL_STRING, JSONObject::NULL_JSONOBJECT);
    }

    GDEvent@ jcell_NULL_GDEVENT;
    GDEvent@ get_NULL_GDEVENT() property { jclinit(); return jcell_NULL_GDEVENT; }
    void set_NULL_GDEVENT(GDEvent@ value) property { jclinit(); @jcell_NULL_GDEVENT = value; }
}

