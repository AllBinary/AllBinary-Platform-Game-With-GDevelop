/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json.resource;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.json.JSONObject;

class GDImageResource extends GDResource {
    public final smooth : Bool;
    public function new(kind : String, jsonObject : JSONObject) {
        super(kind, jsonObject);
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.smooth = jsonObject.optBoolean(gdProjectStrings.SMOOTHED, false);
    }

}

