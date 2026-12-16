/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_event_builtin_GDWhileEvent;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_gdevelop_json_event_GDInstruction;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONObject;
static import org_json_JSONArray;
static import org_allbinary_gdevelop_json_event_builtin_GDStandardEvent;

class GDWhileEvent : org_allbinary_gdevelop_json_event_builtin_GDStandardEvent.GDStandardEvent
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias GDInstruction = org_allbinary_gdevelop_json_event_GDInstruction.GDInstruction;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias GDStandardEvent = org_allbinary_gdevelop_json_event_builtin_GDStandardEvent.GDStandardEvent;
    BasicArrayList whileConditionInstructionList;
    bool infiniteLoopWarning;
    bool justCreatedByTheUser;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDWhileEvent()
{
    this.whileConditionInstructionList = new BasicArrayListD();
}
    

    this(string type, JSONObject jsonObject)
    {
        super(type, jsonObject);
        this.jfields_GDWhileEvent();
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.justCreatedByTheUser = false;
        this.infiniteLoopWarning = jsonObject.getBoolean(gdProjectStrings.INFINITE_LOOP_WARNING);
        JSONArray whileConditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.WHILE_CONDITIONS);
        int size = whileConditionJSONArray.length();
        JSONObject nextJSONObject;
        for (int index = 0; index < size; index++) {
            nextJSONObject = whileConditionJSONArray.getJSONObject(index);
            this.whileConditionInstructionList.add(new GDInstruction(nextJSONObject));
        }
    }
}

