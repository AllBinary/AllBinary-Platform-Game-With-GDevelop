/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using GDExpression = org.allbinary.gdevelop.json.@event.GDExpression;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json.@event.builtin;

public class GDForEachEvent : GDStandardEvent
{
    public readonly GDExpression objectsToPickExpression;
    public readonly bool objectsToPickSelected;
    public GDForEachEvent(string type, JSONObject jsonObject) : base(type, jsonObject)
    {
        // Constructor invocation emitted in the initializer.
        this.objectsToPickExpression = new GDExpression(StringUtil.getInstance().EMPTY_STRING);
        this.objectsToPickSelected = false;
    }

}

