/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

::GDResource <- class(::JObject) {
    static jclassname = "GDResource";
    static jpackage = "org.allbinary.gdevelop.json.resource";
    static jinterfaces = " ";
    kind = null;
    name = null;
    metadata = null;
    originName = null;
    originIdentifier = null;
    userAdded = false;
    fileAsString = null;

    function initFields_GDResource() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_GDResource_2(kind, jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDResource();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.kind = kind;
        this.name = jsonObject.getString_1(gdProjectStrings.NAME);
        this.metadata = jsonObject.getString_1(gdProjectStrings.METADATA);
        this.userAdded = jsonObject.getBoolean_1(gdProjectStrings.USER_ADDED);
        if (jsonObject.has_1(gdProjectStrings.ORIGIN)) {
            local originJSONObject = jsonObject.getJSONObject_1(gdProjectStrings.ORIGIN);
            this.originName = originJSONObject.getString_1(gdProjectStrings.NAME);
            this.originIdentifier = originJSONObject.getString_1(gdProjectStrings.IDENTIFIER);
        } else {
            this.originName = ::StringUtil.getInstance_0().NULL_STRING;
            this.originIdentifier = ::StringUtil.getInstance_0().NULL_STRING;
        }
        this.fileAsString = jsonObject.getString_1(gdProjectStrings.FILE);
        return this;
    }
}


