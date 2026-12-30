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

::GDGameClientInformationInterfaceFactory <- class(::ClientInformationFactory) {
    static jclassname = "GDGameClientInformationInterfaceFactory";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGameClientInformationInterfaceFactory"];

    function initFields_GDGameClientInformationInterfaceFactory() {
    }

    function jinit_GDGameClientInformationInterfaceFactory_0() {
        if (::GDGameClientInformationInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::GDGameClientInformationInterfaceFactory);
        ::ClientInformationFactory.jinit_ClientInformationFactory_0.call(this);
        this.initFields_GDGameClientInformationInterfaceFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDGameClientInformationInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDGameClientInformationInterfaceFactory);
            if (!("GDGameClientInformationInterfaceFactory.instance" in ::jstatic)) {
                ::jstatic["GDGameClientInformationInterfaceFactory.instance"] <- null;
                ::jstatic["GDGameClientInformationInterfaceFactory.instance"] <- ::GDGameClientInformationInterfaceFactory().jinit_GDGameClientInformationInterfaceFactory_0();
            }
        }
        return ::jstatic["GDGameClientInformationInterfaceFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDGameClientInformationInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::GDGameClientInformationInterfaceFactory);
        ::jstatic["GDGameClientInformationInterfaceFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGameClientInformationInterfaceFactory, ["instance"]);
    }
    

    function getFactoryInstance_0() {
        return ::GDGameClientInformationInterfaceFactory.staticGet_instance();
    }
    

    function getInstance_0() {
        return ::GDGamePCClientInformation.staticGet_instance();
    }
}


