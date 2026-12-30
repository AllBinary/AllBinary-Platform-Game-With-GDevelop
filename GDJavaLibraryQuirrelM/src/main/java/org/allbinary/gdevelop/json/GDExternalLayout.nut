/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

::GDExternalLayout <- class(::JObject) {
    static jclassname = "GDExternalLayout";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    name = null;
    initialInstanceList = null;
    associatedLayout = null;

    function initFields_GDExternalLayout() {
        ;
        this.initialInstanceList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
    }
    

    function jinit_GDExternalLayout_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDExternalLayout();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.name = jsonObject.getString_1(gdProjectStrings.NAME);
        local initialInstancesJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.INSTANCES);
        local size = ::jcall(initialInstancesJSONArray, "length_0");
        local nextJSONObject = null;
        for (local index = 0; (index < size); index++) {
            nextJSONObject = initialInstancesJSONArray.getJSONObject_1(index);
            this.initialInstanceList.add_1(::GDInitialInstance().jinit_GDInitialInstance_1(nextJSONObject));
        }
        this.associatedLayout = jsonObject.getString_1(gdProjectStrings.ASSOCIATED_LAYOUT);
        return this;
    }
}


