/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_resource_GDResource;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_logic_string_StringUtil;
static import org_json_JSONObject;

class GDResource : JObjectBase
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias JSONObject = org_json_JSONObject.JSONObject;
    string kind;
    string name;
    string metadata;
    string originName;
    string originIdentifier;
    bool userAdded;
    string fileAsString;
    

    this(string kind, JSONObject jsonObject)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.kind = kind;
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.metadata = jsonObject.getString(gdProjectStrings.METADATA);
        this.userAdded = jsonObject.getBoolean(gdProjectStrings.USER_ADDED);
        if (jsonObject.has(gdProjectStrings.ORIGIN)) {
            JSONObject originJSONObject = jsonObject.getJSONObject(gdProjectStrings.ORIGIN);
            this.originName = originJSONObject.getString(gdProjectStrings.NAME);
            this.originIdentifier = originJSONObject.getString(gdProjectStrings.IDENTIFIER);
        } else {
            this.originName = StringUtil.getInstance().NULL_STRING;
            this.originIdentifier = StringUtil.getInstance().NULL_STRING;
        }
        this.fileAsString = jsonObject.getString(gdProjectStrings.FILE);
    }
}

