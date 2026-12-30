/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

::GDEventTypeFactory <- class(::JObject) {
    static jclassname = "GDEventTypeFactory";
    static jpackage = "org.allbinary.gdevelop.json.event.builtin";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDEventTypeFactory"];
    COMMENT = null;
    FOR_EACH = null;
    FOR_EACH_CHILD = null;
    GROUP = null;
    LINK = null;
    REPEAT = null;
    STANDARD = null;
    WHILE = null;

    function initFields_GDEventTypeFactory() {
        this.COMMENT = "BuiltinCommonInstructions::Comment";
        this.FOR_EACH = "BuiltinCommonInstructions::ForEach";
        this.FOR_EACH_CHILD = "BuiltinCommonInstructions::ForEachChild";
        this.GROUP = "BuiltinCommonInstructions::Group";
        this.LINK = "BuiltinCommonInstructions::Link";
        this.REPEAT = "BuiltinCommonInstructions::Repeat";
        this.STANDARD = "BuiltinCommonInstructions::Standard";
        this.WHILE = "BuiltinCommonInstructions::While";
    }

    function jinit_GDEventTypeFactory_0() {
        if (::GDEventTypeFactory.jclinitstate[0] != 3) ::jclinit(::GDEventTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDEventTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDEventTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDEventTypeFactory);
            if (!("GDEventTypeFactory.instance" in ::jstatic)) {
                ::jstatic["GDEventTypeFactory.instance"] <- null;
                ::jstatic["GDEventTypeFactory.instance"] <- ::GDEventTypeFactory().jinit_GDEventTypeFactory_0();
            }
        }
        return ::jstatic["GDEventTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDEventTypeFactory.jclinitstate[0] != 3) ::jclinit(::GDEventTypeFactory);
        ::jstatic["GDEventTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDEventTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDEventTypeFactory.staticGet_instance();
    }
    

    function get_1(type_) {
        if ((::jcall(type_, "compareTo_1", this.COMMENT) == 0)) {
            return this.COMMENT;
        } else if ((::jcall(type_, "compareTo_1", this.FOR_EACH) == 0)) {
            return this.FOR_EACH;
        } else if ((::jcall(this.FOR_EACH_CHILD, "equals_1", type_) || ::jcall("BuiltinCommonInstructions::ForEachChildVariable", "equals_1", type_))) {
            return this.FOR_EACH_CHILD;
        } else if ((::jcall(type_, "compareTo_1", this.GROUP) == 0)) {
            return this.GROUP;
        } else if ((::jcall(type_, "compareTo_1", this.LINK) == 0)) {
            return this.LINK;
        } else if ((::jcall(type_, "compareTo_1", this.REPEAT) == 0)) {
            return this.REPEAT;
        } else if ((::jcall(type_, "compareTo_1", this.STANDARD) == 0)) {
            return this.STANDARD;
        } else if ((::jcall(type_, "compareTo_1", this.WHILE) == 0)) {
            return this.WHILE;
        }
        return ::StringUtil.getInstance_0().NULL_STRING;
    }
}


