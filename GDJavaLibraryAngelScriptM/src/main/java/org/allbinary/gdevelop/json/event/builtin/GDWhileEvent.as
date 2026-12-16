/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

class GDWhileEvent : GDStandardEvent
{
    BasicArrayList@ whileConditionInstructionList;
    bool infiniteLoopWarning;
    bool justCreatedByTheUser;

    // Java field initializers run after the super constructor
    void jfields_GDWhileEvent()
    {
    @this.whileConditionInstructionList = BasicArrayListD().jinit_BasicArrayListD();
    
    
    }
    

    GDWhileEvent@ jinit_GDWhileEvent(string type, JSONObject@ jsonObject)
    {
        this.jinit_GDStandardEvent(type, jsonObject);
        this.jfields_GDWhileEvent();
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        this.justCreatedByTheUser = false;
        this.infiniteLoopWarning = jsonObject.getBoolean(gdProjectStrings.INFINITE_LOOP_WARNING);
        JSONArray@ whileConditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.WHILE_CONDITIONS);
        int size = whileConditionJSONArray.length();
        JSONObject@ nextJSONObject;
        for (int index = 0; index < size; index++) {
            @nextJSONObject = whileConditionJSONArray.getJSONObject(index);
            this.whileConditionInstructionList.add(GDInstruction().jinit_GDInstruction(nextJSONObject));
        }
        return this;
    }
}

