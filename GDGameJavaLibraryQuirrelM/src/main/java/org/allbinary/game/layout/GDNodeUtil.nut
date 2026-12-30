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
// package org.allbinary.game.layout

::GDNodeUtil <- class(::JObject) {
    static jclassname = "GDNodeUtil";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDNodeUtil"];
    NULL_GDNODE = null;
    gdNodesList = null;

    function initFields_GDNodeUtil() {
        this.NULL_GDNODE = ::GDNode().jinit_GDNode_1(::Integer.staticGet_MIN_VALUE());
        this.gdNodesList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_GDNodeUtil_0() {
        if (::GDNodeUtil.jclinitstate[0] != 3) ::jclinit(::GDNodeUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDNodeUtil();
        return this;
    }
    function staticGet_instance() {
        if (::GDNodeUtil.jclinitstate[0] != 3) {
            ::jclinit(::GDNodeUtil);
            if (!("GDNodeUtil.instance" in ::jstatic)) {
                ::jstatic["GDNodeUtil.instance"] <- null;
                ::jstatic["GDNodeUtil.instance"] <- ::GDNodeUtil().jinit_GDNodeUtil_0();
            }
        }
        return ::jstatic["GDNodeUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::GDNodeUtil.jclinitstate[0] != 3) ::jclinit(::GDNodeUtil);
        ::jstatic["GDNodeUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDNodeUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDNodeUtil.staticGet_instance();
    }
    

    function getOrCreateInstance_1(index) {
        while ((index > ::jint(this.gdNodesList.size_0() - 1))) {
            this.gdNodesList.add_1(::GDNodes().jinit_GDNodes_0());
        }
        return this.gdNodesList.get_1(index);
    }
}


