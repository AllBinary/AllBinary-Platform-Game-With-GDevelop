/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json.event;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

class GDInstruction {
    public final typeValue : String;
    public final parametersExpressionList : BasicArrayList = new BasicArrayListD();
    public function new(jsonObject : JSONObject) {
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        final typeJSONObject : JSONObject = jsonObject.getJSONObject(gdProjectStrings.TYPE);
        this.typeValue = typeJSONObject.getString(gdProjectStrings.VALUE);
        final expressionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS);
        var size : Int = expressionJSONArray.length();
        for (index in 0...size) {
            this.parametersExpressionList.add(new GDExpression(expressionJSONArray.getString(index)));
        }
    }

}

