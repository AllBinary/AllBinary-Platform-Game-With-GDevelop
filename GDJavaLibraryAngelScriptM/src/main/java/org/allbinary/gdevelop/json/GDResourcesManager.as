/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDResourcesManager : JObjectBase
{
    LogUtil@ logUtil;
    string RESOURCES_GDResourcesManager;
    BasicArrayList@ resourceList;

    // Java field initializers run after the super constructor
    void jfields_GDResourcesManager()
    {
    @this.logUtil = LogUtil::getInstance();
    this.RESOURCES_GDResourcesManager = "GDResources: ";
    @this.resourceList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDResourcesManager@ jinit_GDResourcesManager(JSONObject@ jsonObject)
    {
        this.jfields_GDResourcesManager();
        if (jsonObject is JSONObject::NULL_JSONOBJECT) {
        } else {
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
            GDResourceFactory@ resourceFactory = GDResourceFactory::getInstance();
            JSONArray@ conditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES);
            int size = conditionJSONArray.length();
            JSONObject@ nextJSONObject;
            for (int index = 0; index < size; index++) {
                @nextJSONObject = conditionJSONArray.getJSONObject(index);
                this.resourceList.add(resourceFactory.create(nextJSONObject));
            }
            this.logUtil.putF(this.RESOURCES_GDResourcesManager + jstr(this.resourceList.size()), this, commonStrings.CONSTRUCTOR);
        }
        return this;
    }
}

namespace GDResourcesManager
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_GDRESOURCEMANAGER = GDResourcesManager().jinit_GDResourcesManager(JSONObject::NULL_JSONOBJECT);
    }

    GDResourcesManager@ jcell_NULL_GDRESOURCEMANAGER;
    GDResourcesManager@ get_NULL_GDRESOURCEMANAGER() property { jclinit(); return jcell_NULL_GDRESOURCEMANAGER; }
    void set_NULL_GDRESOURCEMANAGER(GDResourcesManager@ value) property { jclinit(); @jcell_NULL_GDRESOURCEMANAGER = value; }
}

