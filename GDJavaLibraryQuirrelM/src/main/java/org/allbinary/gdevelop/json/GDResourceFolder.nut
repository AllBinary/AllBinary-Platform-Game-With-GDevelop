/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

::GDResourceFolder <- class(::JObject) {
    static jclassname = "GDResourceFolder";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    logUtil = null;
    name = null;
    resourceList = null;

    function initFields_GDResourceFolder() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.resourceList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_RESOURCES() {
        if (!("GDResourceFolder.RESOURCES" in ::jstatic)) {
            ::jstatic["GDResourceFolder.RESOURCES"] <- null;
            ::jstatic["GDResourceFolder.RESOURCES"] <- "Resources: ";
        }
        return ::jstatic["GDResourceFolder.RESOURCES"];
    }
    function staticSet_RESOURCES(value) {
        ::jstatic["GDResourceFolder.RESOURCES"] <- value;
        return value;
    };
    

    function jinit_GDResourceFolder_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDResourceFolder();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.name = jsonObject.getString_1(gdProjectStrings.NAME);
        local jsonArray = jsonObject.getJSONArray_1(gdProjectStrings.RESOURCES);
        local size = ::jcall(jsonArray, "length_0");
        local nextJSONObject = null;
        for (local index = 0; (index < size); index++) {
            nextJSONObject = jsonArray.getJSONObject_1(index);
            this.resourceList.add_1(nextJSONObject.getString_1(gdProjectStrings.NAME));
        }
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3((::GDResourceFolder.staticGet_RESOURCES() + ::jstr(this.resourceList.size_0())), this, commonStrings.CONSTRUCTOR);
        return this;
    }
}


