/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.project

::GDProjectBehavior <- class(::JObject) {
    static jclassname = "GDProjectBehavior";
    static jpackage = "org.allbinary.gdevelop.project";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDProjectBehavior"];
    type_ = null;

    function initFields_GDProjectBehavior() {
        ;
    }
    function staticGet_NULL_GDBEHAVIOR() {
        if (::GDProjectBehavior.jclinitstate[0] != 3) {
            ::jclinit(::GDProjectBehavior);
            if (!("GDProjectBehavior.NULL_GDBEHAVIOR" in ::jstatic)) {
                ::jstatic["GDProjectBehavior.NULL_GDBEHAVIOR"] <- null;
                ::jstatic["GDProjectBehavior.NULL_GDBEHAVIOR"] <- ::GDProjectBehavior().jinit_GDProjectBehavior_1(::StringUtil.getInstance_0().NULL_STRING);
            }
        }
        return ::jstatic["GDProjectBehavior.NULL_GDBEHAVIOR"];
    }
    function staticSet_NULL_GDBEHAVIOR(value) {
        if (::GDProjectBehavior.jclinitstate[0] != 3) ::jclinit(::GDProjectBehavior);
        ::jstatic["GDProjectBehavior.NULL_GDBEHAVIOR"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDProjectBehavior, ["NULL_GDBEHAVIOR"]);
    }
    

    function jinit_GDProjectBehavior_1(type_) {
        if (::GDProjectBehavior.jclinitstate[0] != 3) ::jclinit(::GDProjectBehavior);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDProjectBehavior();
        this.type_ = type_;
        return this;
    }
}


