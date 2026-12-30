/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.game.configuration.persistance

@global export class GDStructure extends JObject {

    jclassName(): string {
        return "org.allbinary.game.configuration.persistance.GDStructure";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDStructure.jclinitDone) return;
        const jsaved = JThrowable.take(); GDStructure.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDStructure.jclinitDone = true;
        GDStructure.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDStructure | null = null;
    static get instance(): GDStructure | null {
        GDStructure.jclinit();
        return GDStructure.jv_instance;
    }
    static set instance(value: GDStructure | null) {
        GDStructure.jclinit();
        GDStructure.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDStructure.jv_instance = new GDStructure().jinit_GDStructure_0();
    }
    Size: i32 = 0;

    jfields_GDStructure(): void {
    this.Size = -1;
    }

    jinit_GDStructure_0(): GDStructure {
        super.jinit_JObject_0();
        this.jfields_GDStructure();
        return this;
    }
    

    static getInstance(): GDStructure | null {
        return GDStructure.instance;
    }
    

    getJSONType(): i32 {
        if (JThrowable.pending !== null) return 0;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return 0; }
        return 0;
    }
    

    toJSONAsString(): string | null {
        if (JThrowable.pending !== null) return null;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return null; }
        return null;
    }
}

