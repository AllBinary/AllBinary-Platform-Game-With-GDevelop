/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions.builtin.sprite;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDAnimation {
    public final String name;

    public final boolean useMultipleDirections;

    public final BasicArrayList directionList = new BasicArrayListD();

    public GDAnimation(final JSONObject jsonObject) {
        final GDProjectStrings projectStrings = GDProjectStrings.getInstance();
        this.@name = jsonObject.getString(projectStrings.@NAME);
        this.@useMultipleDirections = jsonObject.getBoolean(projectStrings.@USE_MULTIPLE_DIRECTIONS);
        final JSONArray jsonArray = jsonObject.getJSONArray(projectStrings.@DIRECTIONS);
        final int size = jsonArray.length();
        for (int index = 0; index < size; index++) {
            this.directionList.add(new GDDirection(jsonArray.getJSONObject(index)));
        }
    }

}


