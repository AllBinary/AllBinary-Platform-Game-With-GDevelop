/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json;

import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

class GDResourceFolder {
    public final logUtil : LogUtil = LogUtil.getInstance();
    private static final RESOURCES : String = "Resources: ";
    public final name : String;
    public final resourceList : BasicArrayList = new BasicArrayListD();
    public function new(jsonObject : JSONObject) {
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        final jsonArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES);
        final size : Int = jsonArray.length();
        var nextJSONObject : JSONObject = null;
        for (index in 0...size) {
            nextJSONObject = jsonArray.getJSONObject(index);
            this.resourceList.add(nextJSONObject.getString(gdProjectStrings.NAME));
        }
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        this.logUtil.putF(GDResourceFolder.RESOURCES + this.resourceList.size(), this, commonStrings.CONSTRUCTOR);
    }

}

