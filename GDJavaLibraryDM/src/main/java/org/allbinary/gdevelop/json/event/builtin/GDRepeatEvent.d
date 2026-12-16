/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_event_builtin_GDRepeatEvent;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_gdevelop_json_event_GDExpression;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_event_builtin_GDStandardEvent;

class GDRepeatEvent : org_allbinary_gdevelop_json_event_builtin_GDStandardEvent.GDStandardEvent
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias GDExpression = org_allbinary_gdevelop_json_event_GDExpression.GDExpression;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDStandardEvent = org_allbinary_gdevelop_json_event_builtin_GDStandardEvent.GDStandardEvent;
    GDExpression repeatNumberExpression;
    bool repeatNumberExpressionSelected = false;
    

    this(string type, JSONObject jsonObject)
    {
        super(type, jsonObject);
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.repeatNumberExpression = new GDExpression(jsonObject.getString(gdProjectStrings.REPEAT_EXPRESSION));
    }
}

