/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions

::GDPlatformExtension <- class(::GDBehaviorMetadata) {
    static jclassname = "GDPlatformExtension";
    static jpackage = "org.allbinary.gdevelop.extensions";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDPlatformExtension"];
    NAMESPACE_SEP = null;

    function initFields_GDPlatformExtension() {
        this.NAMESPACE_SEP = "::";
    }
    function staticGet_instance() {
        if (::GDPlatformExtension.jclinitstate[0] != 3) {
            ::jclinit(::GDPlatformExtension);
            if (!("GDPlatformExtension.instance" in ::jstatic)) {
                ::jstatic["GDPlatformExtension.instance"] <- null;
                ::jstatic["GDPlatformExtension.instance"] <- ::GDPlatformExtension().jinit_GDPlatformExtension_0();
            }
        }
        return ::jstatic["GDPlatformExtension.instance"];
    }
    function staticSet_instance(value) {
        if (::GDPlatformExtension.jclinitstate[0] != 3) ::jclinit(::GDPlatformExtension);
        ::jstatic["GDPlatformExtension.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDPlatformExtension, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDPlatformExtension.staticGet_instance();
    }
    

    function jinit_GDPlatformExtension_0() {
        if (::GDPlatformExtension.jclinitstate[0] != 3) ::jclinit(::GDPlatformExtension);
        ::GDBehaviorMetadata.jinit_GDBehaviorMetadata_10.call(this, ::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING, ::GDProjectBehavior.staticGet_NULL_GDBEHAVIOR(), ::GDProjectBehaviorsSharedData.staticGet_NULL_GDBEHAVIORSHAREDDATA());
        this.initFields_GDPlatformExtension();
        return this;
    }
}


