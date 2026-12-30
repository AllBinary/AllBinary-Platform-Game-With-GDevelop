/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

::GDVariableNameUtil <- class(::JObject) {
    static jclassname = "GDVariableNameUtil";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDVariableNameUtil"];
    NOT_FOUND = null;

    function initFields_GDVariableNameUtil() {
        this.NOT_FOUND = ::NullUtil.getInstance_0().NULL_OBJECT;
    }
    function staticGet_instance() {
        if (::GDVariableNameUtil.jclinitstate[0] != 3) {
            ::jclinit(::GDVariableNameUtil);
            if (!("GDVariableNameUtil.instance" in ::jstatic)) {
                ::jstatic["GDVariableNameUtil.instance"] <- null;
                ::jstatic["GDVariableNameUtil.instance"] <- ::GDVariableNameUtil().jinit_GDVariableNameUtil_0();
            }
        }
        return ::jstatic["GDVariableNameUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::GDVariableNameUtil.jclinitstate[0] != 3) ::jclinit(::GDVariableNameUtil);
        ::jstatic["GDVariableNameUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDVariableNameUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDVariableNameUtil.staticGet_instance();
    }
    

    function jinit_GDVariableNameUtil_0() {
        if (::GDVariableNameUtil.jclinitstate[0] != 3) ::jclinit(::GDVariableNameUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDVariableNameUtil();
        return this;
    }
    

    // jquirrel overload: int Any
    function convert_2_jo1(old, value) {
        return (::jinstanceof(value, "Number") ? ::jcall((value), "intValue_0") : old);
    }
    

    // jquirrel overload: long Any
    function convert_2_jo2(old, value) {
        return (::jinstanceof(value, "Number") ? ::jcall((value), "longValue_0") : old);
    }
    

    // jquirrel overload: float Any
    function convert_2_jo3(old, value) {
        return (::jinstanceof(value, "Number") ? ::jcall((value), "floatValue_0") : old);
    }
    

    // jquirrel overload: double Any
    function convert_2_jo4(old, value) {
        return (::jinstanceof(value, "Number") ? ::jcall((value), "doubleValue_0") : old);
    }
    

    // jquirrel overload: boolean Any
    function convert_2_jo5(old, value) {
        return (::jinstanceof(value, "Boolean") ? ::jcall((value), "booleanValue_0") : old);
    }
    

    function arrayValue_2(current, value) {
        if (((value != null) && (::jgetclass(current) == ::jgetclass(value)))) {
            return value;
        }
        return current;
    }
    

    // jquirrel overload: String Any
    function convert_2_jo6(old, value) {
        return ::jcall(value, "toString_0");
    }

    // Quirrel: Java overloads of convert_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function convert_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "int Any")) return this.convert_2_jo1(jarg0, jarg1);
        if (::jquirreloverload([jarg0, jarg1], "long Any")) return this.convert_2_jo2(jarg0, jarg1);
        if (::jquirreloverload([jarg0, jarg1], "float Any")) return this.convert_2_jo3(jarg0, jarg1);
        if (::jquirreloverload([jarg0, jarg1], "double Any")) return this.convert_2_jo4(jarg0, jarg1);
        if (::jquirreloverload([jarg0, jarg1], "boolean Any")) return this.convert_2_jo5(jarg0, jarg1);
        return this.convert_2_jo6(jarg0, jarg1);
    }
}


