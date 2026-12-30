/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDTypeFactory extends ::JObject {
    static jclassname = "GDTypeFactory";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDTypeFactory"];
    STRING = null;
    NUMBER = null;
    BOOLEAN = null;
    STRUCTURE = null;
    ARRAY = null;

    function initFields_GDTypeFactory() {
        this.STRING = "String";
        this.NUMBER = "Number";
        this.BOOLEAN = "Boolean";
        this.STRUCTURE = "Structure";
        this.ARRAY = "Array";
    }

    function jinit_GDTypeFactory_0() {
        if (::GDTypeFactory.jclinitstate[0] != 3) jclinit(::GDTypeFactory);
        base.jinit_JObject_0();
        this.initFields_GDTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDTypeFactory.jclinitstate[0] != 3) {
            jclinit(::GDTypeFactory);
            if (!("GDTypeFactory.instance" in ::jstatic)) {
                ::jstatic["GDTypeFactory.instance"] <- null;
                ::jstatic["GDTypeFactory.instance"] <- ::GDTypeFactory().jinit_GDTypeFactory_0();
            }
        }
        return ::jstatic["GDTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDTypeFactory.jclinitstate[0] != 3) jclinit(::GDTypeFactory);
        ::jstatic["GDTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        jstaticfields(::GDTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDTypeFactory.staticGet_instance();
    }
    

    function get_1(type) {
        if ((this.STRING.compareTo_1(type) == 0)) {
            return this.STRING;
        } else if ((this.NUMBER.compareTo_1(type) == 0)) {
            return this.NUMBER;
        } else if ((this.BOOLEAN.compareTo_1(type) == 0)) {
            return this.BOOLEAN;
        } else if ((this.STRUCTURE.compareTo_1(type) == 0)) {
            return this.STRUCTURE;
        } else if ((this.ARRAY.compareTo_1(type) == 0)) {
            return this.ARRAY;
        }
        return ::StringUtil.getInstance_0().NULL_STRING;
    }
    

    function isPrimitive_1(type) {
        if ((this.STRING == type)) {
            return true;
        } else if ((this.NUMBER == type)) {
            return true;
        } else if ((this.BOOLEAN == type)) {
            return true;
        }
        return false;
    }
}


