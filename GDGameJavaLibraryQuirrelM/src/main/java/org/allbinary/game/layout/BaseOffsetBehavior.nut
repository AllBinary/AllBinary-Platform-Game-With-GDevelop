/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layout

::BaseOffsetBehavior <- class(::JObject) {
    static jclassname = "BaseOffsetBehavior";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    static jclinitstate = [0, "BaseOffsetBehavior"];

    function initFields_BaseOffsetBehavior() {
    }

    function jinit_BaseOffsetBehavior_0() {
        if (::BaseOffsetBehavior.jclinitstate[0] != 3) ::jclinit(::BaseOffsetBehavior);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseOffsetBehavior();
        return this;
    }
    function staticGet_instance() {
        if (::BaseOffsetBehavior.jclinitstate[0] != 3) {
            ::jclinit(::BaseOffsetBehavior);
            if (!("BaseOffsetBehavior.instance" in ::jstatic)) {
                ::jstatic["BaseOffsetBehavior.instance"] <- null;
                ::jstatic["BaseOffsetBehavior.instance"] <- ::BaseOffsetBehavior().jinit_BaseOffsetBehavior_0();
            }
        }
        return ::jstatic["BaseOffsetBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::BaseOffsetBehavior.jclinitstate[0] != 3) ::jclinit(::BaseOffsetBehavior);
        ::jstatic["BaseOffsetBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BaseOffsetBehavior, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BaseOffsetBehavior.staticGet_instance();
    }
    

    function PointX_1(value) {
        return 0;
    }
    

    function PointY_1(value) {
        return 0;
    }
}


