/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json.event.builtin;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.gdevelop.json.event.GDExpression;
import org.allbinary.gdevelop.json.event.GDInstruction;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONObject;
import org.json.JSONArray;

class GDWhileEvent extends GDStandardEvent {
    public final whileConditionInstructionList : BasicArrayList;
    public final infiniteLoopWarning : Bool;
    public final justCreatedByTheUser : Bool;
    public function new(type : String, jsonObject : JSONObject) {
        super(type, jsonObject);
        this.whileConditionInstructionList = new BasicArrayListD();
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.justCreatedByTheUser = false;
        this.infiniteLoopWarning = jsonObject.getBoolean(gdProjectStrings.INFINITE_LOOP_WARNING);
        final whileConditionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.WHILE_CONDITIONS);
        var size : Int = whileConditionJSONArray.length();
        var nextJSONObject : JSONObject = null;
        for (index in 0...size) {
            nextJSONObject = whileConditionJSONArray.getJSONObject(index);
            this.whileConditionInstructionList.add(new GDInstruction(nextJSONObject));
        }
    }

}

