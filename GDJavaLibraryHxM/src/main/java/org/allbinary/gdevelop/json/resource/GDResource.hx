/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json.resource;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.logic.string.StringUtil;
import org.json.JSONObject;

class GDResource {
    public final kind : String;
    public final name : String;
    public final metadata : String;
    public final originName : String = null;
    public final originIdentifier : String = null;
    public final userAdded : Bool;
    public final fileAsString : String;
    public function new(kind : String, jsonObject : JSONObject) {
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.kind = kind;
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.metadata = jsonObject.getString(gdProjectStrings.METADATA);
        this.userAdded = jsonObject.getBoolean(gdProjectStrings.USER_ADDED);
        if (jsonObject.has(gdProjectStrings.ORIGIN)) {
            final originJSONObject : JSONObject = jsonObject.getJSONObject(gdProjectStrings.ORIGIN);
            this.originName = originJSONObject.getString(gdProjectStrings.NAME);
            this.originIdentifier = originJSONObject.getString(gdProjectStrings.IDENTIFIER);
        } else {
            this.originName = StringUtil.getInstance().NULL_STRING;
            this.originIdentifier = StringUtil.getInstance().NULL_STRING;
        }
        this.fileAsString = jsonObject.getString(gdProjectStrings.FILE);
    }

}

