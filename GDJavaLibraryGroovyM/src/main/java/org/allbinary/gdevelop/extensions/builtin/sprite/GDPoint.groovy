/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.sprite;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.json.JSONObject;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDPoint {
    protected final LogUtil logUtil = LogUtil.getInstance();

    public final String name;

    public final boolean automatic;

    public final int x;

    public final int y;

    public GDPoint(final JSONObject jsonObject) {
        final GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        this.@name = jsonObject.getString(projectStrings.@NAME);
        //logUtil.put(jsonObject.toString(3), this, "GDPoint");
        boolean automatic = false;
        if (jsonObject.has(projectStrings.@AUTOMATIC)) {
            automatic = jsonObject.getBoolean(projectStrings.@AUTOMATIC);
        }
        this.@automatic = automatic;
        this.@x = jsonObject.getInt(projectStrings.@X);
        this.@y = jsonObject.getInt(projectStrings.@Y);
    }

}


