/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_event_builtin_GDCommentEvent;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_gdevelop_json_event_GDEvent;
static import org_allbinary_logic_string_StringUtil;
static import org_json_JSONObject;

class GDCommentEvent : org_allbinary_gdevelop_json_event_GDEvent.GDEvent
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias GDEvent = org_allbinary_gdevelop_json_event_GDEvent.GDEvent;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias JSONObject = org_json_JSONObject.JSONObject;
    int r;
    int g;
    int b;
    int textR;
    int textG;
    int textB;
    string comment1;
    string comment2;
    

    this(string type, JSONObject jsonObject)
    {
        super(type, jsonObject);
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

