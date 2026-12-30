/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json.event.builtin;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.gdevelop.json.event.GDEvent;
import org.allbinary.logic.string.StringUtil;
import org.json.JSONObject;

class GDCommentEvent extends GDEvent {
    public final r : Int;
    public final g : Int;
    public final b : Int;
    public final textR : Int;
    public final textG : Int;
    public final textB : Int;
    public final comment1 : String;
    public final comment2 : String = null;
    public function new(type : String, jsonObject : JSONObject) {
        super(type, jsonObject);
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        final colorJSONObject : JSONObject = jsonObject.getJSONObject(gdProjectStrings.COLOR);
        this.r = colorJSONObject.getInt(gdProjectStrings.R);
        this.g = colorJSONObject.getInt(gdProjectStrings.G);
        this.b = colorJSONObject.getInt(gdProjectStrings.B);
        this.textR = colorJSONObject.getInt(gdProjectStrings.TEXT_R);
        this.textG = colorJSONObject.getInt(gdProjectStrings.TEXT_G);
        this.textB = colorJSONObject.getInt(gdProjectStrings.TEXT_B);
        this.comment1 = jsonObject.getString(gdProjectStrings.COMMENT);
        if (jsonObject.has(gdProjectStrings.COMMENT2)) {
            this.comment2 = jsonObject.getString(gdProjectStrings.COMMENT2);
        } else {
            this.comment2 = StringUtil.getInstance().NULL_STRING;
        }
    }

}

