/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_GDExternalLayout;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_gdevelop_json_GDInitialInstance;

class GDExternalLayout : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias GDInitialInstance = org_allbinary_gdevelop_json_GDInitialInstance.GDInitialInstance;
    string name;
    BasicArrayList initialInstanceList;
    string associatedLayout;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDExternalLayout()
{
    this.initialInstanceList = new BasicArrayListD();
}
    

    this(JSONObject jsonObject)
    {
        this.jfields_GDExternalLayout();
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        JSONArray initialInstancesJSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES);
        int size = initialInstancesJSONArray.length();
        JSONObject nextJSONObject;
        for (int index = 0; index < size; index++) {
            nextJSONObject = initialInstancesJSONArray.getJSONObject(index);
            this.initialInstanceList.add(new GDInitialInstance(nextJSONObject));
        }
        this.associatedLayout = jsonObject.getString(gdProjectStrings.ASSOCIATED_LAYOUT);
    }
}

