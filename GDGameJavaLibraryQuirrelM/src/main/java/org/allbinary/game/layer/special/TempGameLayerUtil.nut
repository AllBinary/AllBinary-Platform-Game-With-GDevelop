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
// package org.allbinary.game.layer.special

::TempGameLayerUtil <- class(::JObject) {
    static jclassname = "TempGameLayerUtil";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";
    static jclinitstate = [0, "TempGameLayerUtil"];
    gameLayerArray = null;

    function initFields_TempGameLayerUtil() {
        this.gameLayerArray = ::jnewarray(5, null);
    }

    function jinit_TempGameLayerUtil_0() {
        if (::TempGameLayerUtil.jclinitstate[0] != 3) ::jclinit(::TempGameLayerUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TempGameLayerUtil();
        return this;
    }
    function staticGet_instance() {
        if (::TempGameLayerUtil.jclinitstate[0] != 3) {
            ::jclinit(::TempGameLayerUtil);
            if (!("TempGameLayerUtil.instance" in ::jstatic)) {
                ::jstatic["TempGameLayerUtil.instance"] <- null;
                ::jstatic["TempGameLayerUtil.instance"] <- ::TempGameLayerUtil().jinit_TempGameLayerUtil_0();
            }
        }
        return ::jstatic["TempGameLayerUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::TempGameLayerUtil.jclinitstate[0] != 3) ::jclinit(::TempGameLayerUtil);
        ::jstatic["TempGameLayerUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TempGameLayerUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TempGameLayerUtil.staticGet_instance();
    }
    

    function clear_0() {
        for (local index = 0; (index < 5); index++) {
            this.gameLayerArray[index] = null;
        }
    }
    

    function clear2_0() {
        this.clear_0();
    }
}


