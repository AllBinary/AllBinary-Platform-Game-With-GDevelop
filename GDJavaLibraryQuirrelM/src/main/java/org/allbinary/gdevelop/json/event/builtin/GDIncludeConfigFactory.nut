/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

::GDIncludeConfigFactory <- class(::JObject) {
    static jclassname = "GDIncludeConfigFactory";
    static jpackage = "org.allbinary.gdevelop.json.event.builtin";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDIncludeConfigFactory"];
    INCLUDE_ALL = 0;
    INCLUDE_EVENTS_GROUP = 0;

    function initFields_GDIncludeConfigFactory() {
        this.INCLUDE_ALL = 0;
        this.INCLUDE_EVENTS_GROUP = 1;
    }

    function jinit_GDIncludeConfigFactory_0() {
        if (::GDIncludeConfigFactory.jclinitstate[0] != 3) ::jclinit(::GDIncludeConfigFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDIncludeConfigFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDIncludeConfigFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDIncludeConfigFactory);
            if (!("GDIncludeConfigFactory.instance" in ::jstatic)) {
                ::jstatic["GDIncludeConfigFactory.instance"] <- null;
                ::jstatic["GDIncludeConfigFactory.instance"] <- ::GDIncludeConfigFactory().jinit_GDIncludeConfigFactory_0();
            }
        }
        return ::jstatic["GDIncludeConfigFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDIncludeConfigFactory.jclinitstate[0] != 3) ::jclinit(::GDIncludeConfigFactory);
        ::jstatic["GDIncludeConfigFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDIncludeConfigFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDIncludeConfigFactory.staticGet_instance();
    }
}


