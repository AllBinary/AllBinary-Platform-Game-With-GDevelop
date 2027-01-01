/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.resource;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.json.JSONObject;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDImageResource extends GDResource {
    public final boolean smooth;

    //public final boolean alwaysLoaded;
    public GDImageResource(final String kind, final JSONObject jsonObject) {
        super(kind, jsonObject);
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        //this.alwaysLoaded = jsonObject.getBoolean(gdProjectStrings.ALWAYS_LOADED);
        this.@smooth = jsonObject.optBoolean(gdProjectStrings.@SMOOTHED, false);
    }

}


