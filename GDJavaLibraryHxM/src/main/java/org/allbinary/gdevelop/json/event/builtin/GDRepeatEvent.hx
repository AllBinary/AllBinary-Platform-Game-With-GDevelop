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
import org.json.JSONObject;

class GDRepeatEvent extends GDStandardEvent {
    public final repeatNumberExpression : GDExpression;
    public final repeatNumberExpressionSelected : Bool = false;
    public function new(type : String, jsonObject : JSONObject) {
        super(type, jsonObject);
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.repeatNumberExpression = new GDExpression(jsonObject.getString(gdProjectStrings.REPEAT_EXPRESSION));
    }

}

