/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json;

import org.json.JSONObject;

class GDCamera {
    public final defaultSize : Bool;
    public final defaultViewport : Bool;
    public final x1 : Float;
    public final y1 : Float;
    public final x2 : Float;
    public final y2 : Float;
    public final width : Float;
    public final height : Float;
    public function new(jsonObject : JSONObject) {
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.defaultSize = jsonObject.getBoolean(gdProjectStrings.DEFAULT_SIZE);
        this.defaultViewport = jsonObject.getBoolean(gdProjectStrings.DEFAULT_VIEWPORT);
        this.width = jre.lang.JavaNumber.toFloat(jsonObject.getDouble(gdProjectStrings.WIDTH));
        this.height = jre.lang.JavaNumber.toFloat(jsonObject.getDouble(gdProjectStrings.HEIGHT));
        this.x1 = jre.lang.JavaNumber.toFloat(jsonObject.getDouble(gdProjectStrings.VIEWPORT_LEFT));
        this.y1 = jre.lang.JavaNumber.toFloat(jsonObject.getDouble(gdProjectStrings.VIEWPORT_TOP));
        this.x2 = jre.lang.JavaNumber.toFloat(jsonObject.getDouble(gdProjectStrings.VIEWPORT_RIGHT));
        this.y2 = jre.lang.JavaNumber.toFloat(jsonObject.getDouble(gdProjectStrings.VIEWPORT_BOTTOM));
    }

}

