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
using StringUtil = org.allbinary.logic.@string.StringUtil;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json.@event.builtin;

public class GDCommentEvent : GDEvent
{
    public readonly int r;
    public readonly int g;
    public readonly int b;
    public readonly int textR;
    public readonly int textG;
    public readonly int textB;
    public readonly string comment1;
    public readonly string comment2 = null;
    public GDCommentEvent(string type, JSONObject jsonObject) : base(type, jsonObject)
    {
        // Constructor invocation emitted in the initializer.
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        JSONObject colorJSONObject = jsonObject.getJSONObject(gdProjectStrings.COLOR);
        this.r = colorJSONObject.getInt(gdProjectStrings.R);
        this.g = colorJSONObject.getInt(gdProjectStrings.G);
        this.b = colorJSONObject.getInt(gdProjectStrings.B);
        this.textR = colorJSONObject.getInt(gdProjectStrings.TEXT_R);
        this.textG = colorJSONObject.getInt(gdProjectStrings.TEXT_G);
        this.textB = colorJSONObject.getInt(gdProjectStrings.TEXT_B);
        this.comment1 = jsonObject.getString(gdProjectStrings.COMMENT);
        if (jsonObject.has(gdProjectStrings.COMMENT2)) {
            this.comment2 = jsonObject.getString(gdProjectStrings.COMMENT2);
        } else {
            this.comment2 = StringUtil.getInstance().NULL_STRING;
        }
    }

}

