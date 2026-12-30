/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.project

::GDProjectBehaviorsSharedData <- class(::JObject) {
    static jclassname = "GDProjectBehaviorsSharedData";
    static jpackage = "org.allbinary.gdevelop.project";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDProjectBehaviorsSharedData"];
    type_ = null;

    function initFields_GDProjectBehaviorsSharedData() {
        ;
    }
    function staticGet_NULL_GDBEHAVIORSHAREDDATA() {
        if (::GDProjectBehaviorsSharedData.jclinitstate[0] != 3) {
            ::jclinit(::GDProjectBehaviorsSharedData);
            if (!("GDProjectBehaviorsSharedData.NULL_GDBEHAVIORSHAREDDATA" in ::jstatic)) {
                ::jstatic["GDProjectBehaviorsSharedData.NULL_GDBEHAVIORSHAREDDATA"] <- null;
                ::jstatic["GDProjectBehaviorsSharedData.NULL_GDBEHAVIORSHAREDDATA"] <- ::GDProjectBehaviorsSharedData().jinit_GDProjectBehaviorsSharedData_1(::StringUtil.getInstance_0().NULL_STRING);
            }
        }
        return ::jstatic["GDProjectBehaviorsSharedData.NULL_GDBEHAVIORSHAREDDATA"];
    }
    function staticSet_NULL_GDBEHAVIORSHAREDDATA(value) {
        if (::GDProjectBehaviorsSharedData.jclinitstate[0] != 3) ::jclinit(::GDProjectBehaviorsSharedData);
        ::jstatic["GDProjectBehaviorsSharedData.NULL_GDBEHAVIORSHAREDDATA"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDProjectBehaviorsSharedData, ["NULL_GDBEHAVIORSHAREDDATA"]);
    }
    

    function jinit_GDProjectBehaviorsSharedData_1(type_) {
        if (::GDProjectBehaviorsSharedData.jclinitstate[0] != 3) ::jclinit(::GDProjectBehaviorsSharedData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDProjectBehaviorsSharedData();
        this.type_ = type_;
        return this;
    }
}


