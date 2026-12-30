/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.logic.system.security.licensing

::GDGamePCClientInformation <- class(::AbeClientInformation) {
    static jclassname = "GDGamePCClientInformation";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGamePCClientInformation"];

    function initFields_GDGamePCClientInformation() {
    }
    function staticGet_instance() {
        if (::GDGamePCClientInformation.jclinitstate[0] != 3) {
            ::jclinit(::GDGamePCClientInformation);
            if (!("GDGamePCClientInformation.instance" in ::jstatic)) {
                ::jstatic["GDGamePCClientInformation.instance"] <- null;
                ::jstatic["GDGamePCClientInformation.instance"] <- ::GDGamePCClientInformation().jinit_GDGamePCClientInformation_0();
            }
        }
        return ::jstatic["GDGamePCClientInformation.instance"];
    }
    function staticSet_instance(value) {
        if (::GDGamePCClientInformation.jclinitstate[0] != 3) ::jclinit(::GDGamePCClientInformation);
        ::jstatic["GDGamePCClientInformation.instance"] <- value;
        return value;
    };
    function staticGet_PC_DESC() {
        if (!("GDGamePCClientInformation.PC_DESC" in ::jstatic)) ::jstatic["GDGamePCClientInformation.PC_DESC"] <- "PC";
        return ::jstatic["GDGamePCClientInformation.PC_DESC"];
    }
    function staticSet_PC_DESC(value) {
        if (::GDGamePCClientInformation.jclinitstate[0] != 3) ::jclinit(::GDGamePCClientInformation);
        ::jstatic["GDGamePCClientInformation.PC_DESC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGamePCClientInformation, ["instance", "PC_DESC"]);
    }
    

    function jinit_GDGamePCClientInformation_0() {
        if (::GDGamePCClientInformation.jclinitstate[0] != 3) ::jclinit(::GDGamePCClientInformation);
        ::AbeClientInformation.jinit_AbeClientInformation_4.call(this, (::jcall(::GDGameSoftwareInfo.getInstance_0(), "getName_0") + ::GDGamePCClientInformation.staticGet_PC_DESC()), ::GDGameSoftwareInfo.getInstance_0().getVersion_0(), (((::jcall(::GDGameSoftwareInfo.getInstance_0(), "getName_0") + ::GDGamePCClientInformation.staticGet_PC_DESC()) + ::CommonSeps.getInstance_0().SPACE) + ::GDGameSoftwareInfo.getInstance_0().getVersion_0()), ::GDGameSoftwareInfo.getInstance_0().toShortString_0());
        this.initFields_GDGamePCClientInformation();
        return this;
    }
}


