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
using StringUtil = org.allbinary.logic.@string.StringUtil;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json.@event;

public class GDEvent
{
    public static readonly GDEvent NULL_GDEVENT = new GDEvent(StringUtil.getInstance().NULL_STRING, JSONObject.NULL_JSONOBJECT);
    public readonly string type;
    public GDEvent(string type, JSONObject jsonObject)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.type = type;
    }

}

