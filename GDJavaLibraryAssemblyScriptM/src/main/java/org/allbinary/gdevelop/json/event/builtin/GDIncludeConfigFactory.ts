/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

@global export class GDIncludeConfigFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.event.builtin.GDIncludeConfigFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDIncludeConfigFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDIncludeConfigFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDIncludeConfigFactory.jclinitDone = true;
        GDIncludeConfigFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDIncludeConfigFactory | null = null;
    static get instance(): GDIncludeConfigFactory | null {
        GDIncludeConfigFactory.jclinit();
        return GDIncludeConfigFactory.jv_instance;
    }
    static set instance(value: GDIncludeConfigFactory | null) {
        GDIncludeConfigFactory.jclinit();
        GDIncludeConfigFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDIncludeConfigFactory.jv_instance = new GDIncludeConfigFactory().jinit_GDIncludeConfigFactory_0();
    }
    INCLUDE_ALL: i32 = 0;
    INCLUDE_EVENTS_GROUP: i32 = 0;

    jfields_GDIncludeConfigFactory(): void {
    this.INCLUDE_ALL = 0;
    this.INCLUDE_EVENTS_GROUP = 1;
    }

    jinit_GDIncludeConfigFactory_0(): GDIncludeConfigFactory {
        super.jinit_JObject_0();
        this.jfields_GDIncludeConfigFactory();
        return this;
    }
    

    static getInstance(): GDIncludeConfigFactory | null {
        return GDIncludeConfigFactory.instance;
    }
}

