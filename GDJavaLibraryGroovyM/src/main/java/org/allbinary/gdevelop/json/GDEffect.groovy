/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json;

import org.allbinary.util.ABHashMap;
import org.json.JSONObject;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDEffect {
    public final String name;

    public final String effectType;

    public final ABHashMap<String, Double> doubleParameterMap = new ABHashMap<String, Double>();

    public final ABHashMap<String, String> stringParameterMap = new ABHashMap<String, String>();

    public final ABHashMap<String, Boolean> booleanParameterMap = new ABHashMap<String, Boolean>();

    public GDEffect(final JSONObject jsonObject) {
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.@name = jsonObject.getString(gdProjectStrings.@NAME);
        this.@effectType = jsonObject.getString(gdProjectStrings.@EFFECT_TYPE);
    }

}


