/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.extensions.builtin.sprite;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.json.JSONObject;

class GDPoint {
    public final logUtil : LogUtil = LogUtil.getInstance();
    public final name : String;
    public final automatic : Bool;
    public final x : Int;
    public final y : Int;
    public function new(jsonObject : JSONObject) {
        final projectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(projectStrings.NAME);
        var automatic : Bool = false;
        if (jsonObject.has(projectStrings.AUTOMATIC)) {
            automatic = jsonObject.getBoolean(projectStrings.AUTOMATIC);
        }
        this.automatic = automatic;
        this.x = jsonObject.getInt(projectStrings.X);
        this.y = jsonObject.getInt(projectStrings.Y);
    }

}

