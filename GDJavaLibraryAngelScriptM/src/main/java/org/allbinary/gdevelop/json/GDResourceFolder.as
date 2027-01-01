/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDResourceFolder : JObjectBase
{
    LogUtil@ logUtil;
    string name;
    BasicArrayList@ resourceList;

    // Java field initializers run after the super constructor
    void jfields_GDResourceFolder()
    {
    @this.logUtil = LogUtil::getInstance();
    
    @this.resourceList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDResourceFolder@ jinit_GDResourceFolder(JSONObject@ jsonObject)
    {
        this.jfields_GDResourceFolder();
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        JSONArray@ jsonArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES);
        int size = jsonArray.length();
        JSONObject@ nextJSONObject;
        for (int index = 0; index < size; index++) {
            @nextJSONObject = jsonArray.getJSONObject(index);
            this.resourceList.add(jbox(nextJSONObject.getString(gdProjectStrings.NAME)));
        }
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        this.logUtil.putF(GDResourceFolder::RESOURCES + jstr(this.resourceList.size()), this, commonStrings.CONSTRUCTOR);
        return this;
    }
}

namespace GDResourceFolder
{
    const string RESOURCES = "Resources: ";
}

