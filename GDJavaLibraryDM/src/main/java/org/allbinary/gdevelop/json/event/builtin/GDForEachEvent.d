/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_event_builtin_GDForEachEvent;

import jall;
static import org_allbinary_gdevelop_json_event_GDExpression;
static import org_allbinary_logic_string_StringUtil;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_event_builtin_GDStandardEvent;

class GDForEachEvent : org_allbinary_gdevelop_json_event_builtin_GDStandardEvent.GDStandardEvent
{
    alias GDExpression = org_allbinary_gdevelop_json_event_GDExpression.GDExpression;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDStandardEvent = org_allbinary_gdevelop_json_event_builtin_GDStandardEvent.GDStandardEvent;
    GDExpression objectsToPickExpression;
    bool objectsToPickSelected;
    

    this(string type, JSONObject jsonObject)
    {
        super(type, jsonObject);
        this.objectsToPickExpression = new GDExpression(StringUtil.getInstance().EMPTY_STRING);
        this.objectsToPickSelected = false;
    }
}

