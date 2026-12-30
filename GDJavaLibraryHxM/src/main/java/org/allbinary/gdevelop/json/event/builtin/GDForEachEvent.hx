/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json.event.builtin;

import org.allbinary.gdevelop.json.event.GDExpression;
import org.allbinary.logic.string.StringUtil;
import org.json.JSONObject;

class GDForEachEvent extends GDStandardEvent {
    public final objectsToPickExpression : GDExpression;
    public final objectsToPickSelected : Bool;
    public function new(type : String, jsonObject : JSONObject) {
        super(type, jsonObject);
        this.objectsToPickExpression = new GDExpression(StringUtil.getInstance().EMPTY_STRING);
        this.objectsToPickSelected = false;
    }

}

