/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using GDProjectStrings = org.allbinary.gdevelop.json.GDProjectStrings;
using GDEvent = org.allbinary.gdevelop.json.@event.GDEvent;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json.@event.builtin;

public class GDEventFactory
{
    private static readonly GDEventFactory instance = new GDEventFactory();
    public static GDEventFactory getInstance()
    {
        return GDEventFactory.instance;
    }

    public virtual GDEvent create(JSONObject jsonObject)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        GDEventTypeFactory eventTypeFactory = GDEventTypeFactory.getInstance();
        string type = jsonObject.getString(gdProjectStrings.TYPE);
        if ("BuiltinCommonInstructions::JsCode".Equals(type)) {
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

