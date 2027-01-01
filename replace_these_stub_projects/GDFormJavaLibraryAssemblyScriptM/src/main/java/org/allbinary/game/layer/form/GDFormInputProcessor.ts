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
// package org.allbinary.game.layer.form

@global export class GDFormInputProcessor extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.form.GDFormInputProcessor";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDFormInputProcessor.jclinitDone) return;
        const jsaved = JThrowable.take(); GDFormInputProcessor.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDFormInputProcessor.jclinitDone = true;
        GDFormInputProcessor.jclinit_instance(); if (JThrowable.pending !== null) return;
        GDFormInputProcessor.jclinit_gdForm(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDFormInputProcessor | null = null;
    static get instance(): GDFormInputProcessor | null {
        GDFormInputProcessor.jclinit();
        return GDFormInputProcessor.jv_instance;
    }
    static set instance(value: GDFormInputProcessor | null) {
        GDFormInputProcessor.jclinit();
        GDFormInputProcessor.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDFormInputProcessor.jv_instance = new GDFormInputProcessor().jinit_GDFormInputProcessor_0();
    }
    @lazy static jv_gdForm: GDForm | null = null;
    static get gdForm(): GDForm | null {
        GDFormInputProcessor.jclinit();
        return GDFormInputProcessor.jv_gdForm;
    }
    static set gdForm(value: GDForm | null) {
        GDFormInputProcessor.jclinit();
        GDFormInputProcessor.jv_gdForm = value;
    }
    static jclinit_gdForm(): void {
        GDFormInputProcessor.jv_gdForm = new GDForm().jinit_GDForm_0();
    }

    jinit_GDFormInputProcessor_0(): GDFormInputProcessor {
        super.jinit_JObject_0();
        return this;
    }
    

    static getInstance(): GDFormInputProcessor | null {
        return GDFormInputProcessor.instance;
    }
    

    append(gdFormInput: GDFormInput | null): void {
    }
    

    open(): void {
    }
    

    close(): void {
    }
    

    reset(): void {
    }
}

