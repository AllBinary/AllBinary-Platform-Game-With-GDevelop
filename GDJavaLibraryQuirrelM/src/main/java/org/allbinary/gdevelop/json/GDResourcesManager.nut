/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

::GDResourcesManager <- class(::JObject) {
    static jclassname = "GDResourcesManager";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDResourcesManager"];
    logUtil = null;
    RESOURCES = null;
    resourceList = null;

    function initFields_GDResourcesManager() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.RESOURCES = "GDResources: ";
        this.resourceList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_NULL_GDRESOURCEMANAGER() {
        if (::GDResourcesManager.jclinitstate[0] != 3) {
            ::jclinit(::GDResourcesManager);
            if (!("GDResourcesManager.NULL_GDRESOURCEMANAGER" in ::jstatic)) {
                ::jstatic["GDResourcesManager.NULL_GDRESOURCEMANAGER"] <- null;
                ::jstatic["GDResourcesManager.NULL_GDRESOURCEMANAGER"] <- ::GDResourcesManager().jinit_GDResourcesManager_1(::JSONObject.staticGet_NULL_JSONOBJECT());
            }
        }
        return ::jstatic["GDResourcesManager.NULL_GDRESOURCEMANAGER"];
    }
    function staticSet_NULL_GDRESOURCEMANAGER(value) {
        if (::GDResourcesManager.jclinitstate[0] != 3) ::jclinit(::GDResourcesManager);
        ::jstatic["GDResourcesManager.NULL_GDRESOURCEMANAGER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDResourcesManager, ["NULL_GDRESOURCEMANAGER"]);
    }
    

    function jinit_GDResourcesManager_1(jsonObject) {
        if (::GDResourcesManager.jclinitstate[0] != 3) ::jclinit(::GDResourcesManager);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDResourcesManager();
        if ((jsonObject == ::JSONObject.staticGet_NULL_JSONOBJECT())) {
        } else {
            local commonStrings = ::CommonStrings.getInstance_0();
            local gdProjectStrings = ::GDProjectStrings.getInstance_0();
            local resourceFactory = ::GDResourceFactory.getInstance_0();
            local conditionJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.RESOURCES);
            local size = ::jcall(conditionJSONArray, "length_0");
            local nextJSONObject = null;
            for (local index = 0; (index < size); index++) {
                nextJSONObject = conditionJSONArray.getJSONObject_1(index);
                this.resourceList.add_1(resourceFactory.create_1(nextJSONObject));
            }
            this.logUtil.putF_3((this.RESOURCES + ::jstr(this.resourceList.size_0())), this, commonStrings.CONSTRUCTOR);
        }
        return this;
    }
}


