/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDExternalLayout : JObjectBase
{
    string name;
    BasicArrayList@ initialInstanceList;
    string associatedLayout;

    // Java field initializers run after the super constructor
    void jfields_GDExternalLayout()
    {
    
    @this.initialInstanceList = BasicArrayListD().jinit_BasicArrayListD();
    
    }
    

    GDExternalLayout@ jinit_GDExternalLayout(JSONObject@ jsonObject)
    {
        this.jfields_GDExternalLayout();
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        JSONArray@ initialInstancesJSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES);
        int size = initialInstancesJSONArray.length();
        JSONObject@ nextJSONObject;
        for (int index = 0; index < size; index++) {
            @nextJSONObject = initialInstancesJSONArray.getJSONObject(index);
            this.initialInstanceList.add(GDInitialInstance().jinit_GDInitialInstance(nextJSONObject));
        }
        this.associatedLayout = jsonObject.getString(gdProjectStrings.ASSOCIATED_LAYOUT);
        return this;
    }
}

