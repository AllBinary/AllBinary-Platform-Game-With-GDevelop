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
// package org.allbinary.graphics.threed.min3d

::PlatformAppShaderResources <- class(::JObject) {
    static jclassname = "PlatformAppShaderResources";
    static jpackage = "org.allbinary.graphics.threed.min3d";
    static jinterfaces = " ";
    static jclinitstate = [0, "PlatformAppShaderResources"];

    function initFields_PlatformAppShaderResources() {
    }

    function jinit_PlatformAppShaderResources_0() {
        if (::PlatformAppShaderResources.jclinitstate[0] != 3) ::jclinit(::PlatformAppShaderResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlatformAppShaderResources();
        return this;
    }
    function staticGet_instance() {
        if (::PlatformAppShaderResources.jclinitstate[0] != 3) {
            ::jclinit(::PlatformAppShaderResources);
            if (!("PlatformAppShaderResources.instance" in ::jstatic)) {
                ::jstatic["PlatformAppShaderResources.instance"] <- null;
                ::jstatic["PlatformAppShaderResources.instance"] <- ::PlatformAppShaderResources().jinit_PlatformAppShaderResources_0();
            }
        }
        return ::jstatic["PlatformAppShaderResources.instance"];
    }
    function staticSet_instance(value) {
        if (::PlatformAppShaderResources.jclinitstate[0] != 3) ::jclinit(::PlatformAppShaderResources);
        ::jstatic["PlatformAppShaderResources.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PlatformAppShaderResources, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PlatformAppShaderResources.staticGet_instance();
    }
    

    function add_0() {
    }
}


