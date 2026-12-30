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

@global export class GDGameClientInformationInterfaceFactory extends ClientInformationFactory {

    jclassName(): string {
        return "org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGameClientInformationInterfaceFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGameClientInformationInterfaceFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGameClientInformationInterfaceFactory.jclinitDone = true;
        GDGameClientInformationInterfaceFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: ClientInformationFactory | null = null;
    static get instance(): ClientInformationFactory | null {
        GDGameClientInformationInterfaceFactory.jclinit();
        return GDGameClientInformationInterfaceFactory.jv_instance;
    }
    static set instance(value: ClientInformationFactory | null) {
        GDGameClientInformationInterfaceFactory.jclinit();
        GDGameClientInformationInterfaceFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDGameClientInformationInterfaceFactory.jv_instance = new GDGameClientInformationInterfaceFactory().jinit_GDGameClientInformationInterfaceFactory_0();
    }

    jinit_GDGameClientInformationInterfaceFactory_0(): GDGameClientInformationInterfaceFactory {
        super.jinit_ClientInformationFactory_0();
        return this;
    }
    

    static getFactoryInstance(): ClientInformationFactory | null {
        return GDGameClientInformationInterfaceFactory.instance;
    }
    

    getInstance(): ClientInformation | null {
        return GDGamePCClientInformation.instance;
    }
}

