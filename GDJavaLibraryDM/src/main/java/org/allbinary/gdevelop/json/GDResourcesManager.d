/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_GDResourcesManager;

import jall;
static import org_allbinary_gdevelop_json_resource_GDResourceFactory;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_GDProjectStrings;

class GDResourcesManager : JObjectBase
{
    alias GDResourceFactory = org_allbinary_gdevelop_json_resource_GDResourceFactory.GDResourceFactory;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    LogUtil logUtil;
    private string RESOURCES = "GDResources: ";
    BasicArrayList resourceList;
    private static __gshared GDResourcesManager jcell_NULL_GDRESOURCEMANAGER;
    static ref GDResourcesManager NULL_GDRESOURCEMANAGER() { jclinit(); return jcell_NULL_GDRESOURCEMANAGER; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GDRESOURCEMANAGER = new GDResourcesManager(JSONObject.NULL_JSONOBJECT);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDResourcesManager()
{
    this.logUtil = LogUtil.getInstance();
    this.resourceList = new BasicArrayListD();
}
    

    this(JSONObject jsonObject)
    {
        this.jfields_GDResourcesManager();
        if (jsonObject is JSONObject.NULL_JSONOBJECT) {
        } else {
            CommonStrings commonStrings = CommonStrings.getInstance();
            GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
            GDResourceFactory resourceFactory = GDResourceFactory.getInstance();
            JSONArray conditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES);
            int size = conditionJSONArray.length();
            JSONObject nextJSONObject;
            for (int index = 0; index < size; index++) {
                nextJSONObject = conditionJSONArray.getJSONObject(index);
                this.resourceList.add(resourceFactory.create(nextJSONObject));
            }
            this.logUtil.putF(this.RESOURCES ~ jstr(this.resourceList.size()), this, commonStrings.CONSTRUCTOR);
        }
    }
}

