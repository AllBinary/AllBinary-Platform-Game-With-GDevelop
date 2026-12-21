/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json;

import org.json.JSONObject;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDBehavior {
    public final String name;

    public final String type;

    public final JSONObject jsonObject;

    public GDBehavior(final JSONObject jsonObject) {
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.@type = jsonObject.getString(gdProjectStrings.@TYPE);
        this.@name = jsonObject.getString(gdProjectStrings.@NAME);
        this.@jsonObject = jsonObject;
    }

}


