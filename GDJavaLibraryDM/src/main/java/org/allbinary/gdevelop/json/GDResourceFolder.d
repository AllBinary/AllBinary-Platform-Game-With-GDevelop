/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_GDResourceFolder;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_GDProjectStrings;

class GDResourceFolder : JObjectBase
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    string name; alias name_jfield = name;
    BasicArrayList resourceList; alias resourceList_jfield = resourceList;
    enum string RESOURCES = "Resources: ";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDResourceFolder()
{
    this.logUtil = LogUtil.getInstance();
    this.resourceList = new BasicArrayListD();
}
    

    this(JSONObject jsonObject)
    {
        this.jfields_GDResourceFolder();
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        JSONArray jsonArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES);
        int size = jsonArray.length();
        JSONObject nextJSONObject;
        for (int index = 0; index < size; index++) {
            nextJSONObject = jsonArray.getJSONObject(index);
            this.resourceList.add(jbox(nextJSONObject.getString(gdProjectStrings.NAME)));
        }
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(jstr(GDResourceFolder.RESOURCES) ~ jstr(this.resourceList.size()), this, commonStrings.CONSTRUCTOR);
    }
}

