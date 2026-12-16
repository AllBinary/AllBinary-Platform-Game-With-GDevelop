/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_event_builtin_GDForEachChildVariableEvent;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_event_builtin_GDStandardEvent;

class GDForEachChildVariableEvent : org_allbinary_gdevelop_json_event_builtin_GDStandardEvent.GDStandardEvent
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDStandardEvent = org_allbinary_gdevelop_json_event_builtin_GDStandardEvent.GDStandardEvent;
    string valueIteratorVariableName;
    string keyIteratorVariableName;
    string iterableVariableName;
    

    this(string type, JSONObject jsonObject)
    {
        super(type, jsonObject);
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.valueIteratorVariableName = jsonObject.getString(gdProjectStrings.VALUE_ITERATOR_VARIABLE_NAME);
        this.keyIteratorVariableName = jsonObject.getString(gdProjectStrings.KEY_ITERATOR_VARIABLE_NAME);
        this.iterableVariableName = jsonObject.getString(gdProjectStrings.ITERABLE_VARIABLE_NAME);
    }
}

