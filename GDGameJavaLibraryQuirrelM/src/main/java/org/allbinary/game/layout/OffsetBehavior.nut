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

::OffsetBehavior <- class(::BaseOffsetBehavior) {
    static jclassname = "OffsetBehavior";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    static jclinitstate = [0, "OffsetBehavior"];

    function initFields_OffsetBehavior() {
    }

    function jinit_OffsetBehavior_0() {
        if (::OffsetBehavior.jclinitstate[0] != 3) ::jclinit(::OffsetBehavior);
        ::BaseOffsetBehavior.jinit_BaseOffsetBehavior_0.call(this);
        this.initFields_OffsetBehavior();
        return this;
    }
    function staticGet_instance() {
        if (::OffsetBehavior.jclinitstate[0] != 3) {
            ::jclinit(::OffsetBehavior);
            if (!("OffsetBehavior.instance" in ::jstatic)) {
                ::jstatic["OffsetBehavior.instance"] <- null;
                ::jstatic["OffsetBehavior.instance"] <- ::OffsetBehavior().jinit_OffsetBehavior_0();
            }
        }
        return ::jstatic["OffsetBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::OffsetBehavior.jclinitstate[0] != 3) ::jclinit(::OffsetBehavior);
        ::jstatic["OffsetBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OffsetBehavior, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OffsetBehavior.staticGet_instance();
    }
    

    function PointX_1(value) {
        return value;
    }
    

    function PointY_1(value) {
        return value;
    }
}


