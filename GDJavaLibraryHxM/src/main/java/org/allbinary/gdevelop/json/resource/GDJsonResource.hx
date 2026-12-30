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

class GDJsonResource extends GDResource {
    public final disablePreload : Bool;
    public function new(kind : String, jsonObject : JSONObject) {
        super(kind, jsonObject);
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.disablePreload = jsonObject.getBoolean(gdProjectStrings.DISABLE_PRELOAD);
    }

}

