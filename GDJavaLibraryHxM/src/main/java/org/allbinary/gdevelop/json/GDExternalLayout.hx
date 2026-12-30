/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

class GDExternalLayout {
    public final name : String;
    public final initialInstanceList : BasicArrayList = new BasicArrayListD();
    public final associatedLayout : String;
    public function new(jsonObject : JSONObject) {
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        final initialInstancesJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES);
        final size : Int = initialInstancesJSONArray.length();
        var nextJSONObject : JSONObject = null;
        for (index in 0...size) {
            nextJSONObject = initialInstancesJSONArray.getJSONObject(index);
            this.initialInstanceList.add(new GDInitialInstance(nextJSONObject));
        }
        this.associatedLayout = jsonObject.getString(gdProjectStrings.ASSOCIATED_LAYOUT);
    }

}

