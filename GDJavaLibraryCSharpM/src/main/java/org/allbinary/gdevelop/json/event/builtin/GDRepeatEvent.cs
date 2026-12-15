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
using GDExpression = org.allbinary.gdevelop.json.@event.GDExpression;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json.@event.builtin;

public class GDRepeatEvent : GDStandardEvent
{
    public readonly GDExpression repeatNumberExpression;
    public readonly bool repeatNumberExpressionSelected = false;
    public GDRepeatEvent(string type, JSONObject jsonObject) : base(type, jsonObject)
    {
        // Constructor invocation emitted in the initializer.
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.repeatNumberExpression = new GDExpression(jsonObject.getString(gdProjectStrings.REPEAT_EXPRESSION));
    }

}

