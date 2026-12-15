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
//using GDExpression = org.allbinary.gdevelop.json.@event.GDExpression;
using GDInstruction = org.allbinary.gdevelop.json.@event.GDInstruction;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONObject = org.json.JSONObject;
using JSONArray = org.json.JSONArray;

namespace org.allbinary.gdevelop.json.@event.builtin;

public class GDWhileEvent : GDStandardEvent
{
    public readonly BasicArrayList whileConditionInstructionList = new BasicArrayListD();
    public readonly bool infiniteLoopWarning;
    public readonly bool justCreatedByTheUser;
    public GDWhileEvent(string type, JSONObject jsonObject) : base(type, jsonObject)
    {
        // Constructor invocation emitted in the initializer.
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.justCreatedByTheUser = false;
        this.infiniteLoopWarning = jsonObject.getBoolean(gdProjectStrings.INFINITE_LOOP_WARNING);
        JSONArray whileConditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.WHILE_CONDITIONS);
        int size = whileConditionJSONArray.length();
        JSONObject nextJSONObject = null;
        for (int index = 0; index < size; index++) {
            nextJSONObject = whileConditionJSONArray.getJSONObject(index);
            this.whileConditionInstructionList.add(new GDInstruction(nextJSONObject));
        }
    }

}

