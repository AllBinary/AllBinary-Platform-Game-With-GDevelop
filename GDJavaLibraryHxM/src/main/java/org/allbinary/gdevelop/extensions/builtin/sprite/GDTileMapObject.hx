/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.extensions.builtin.sprite;

import org.allbinary.gdevelop.json.GDObject;
import org.allbinary.gdevelop.json.GDProjectStrings;
import org.json.JSONObject;

class GDTileMapObject extends GDObject {
    private final content : GDContent;
    public function new(type : String, jsonObject : JSONObject) {
        super(type, jsonObject);
        final projectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        final contentJSONObject : JSONObject = jsonObject.getJSONObject(projectStrings.CONTENT);
        this.content = new GDContent(contentJSONObject);
    }

}

