/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.project
// import org.allbinary.logic.string.StringUtil

@global export class GDProjectBehavior extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.project.GDProjectBehavior";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDProjectBehavior.jclinitDone) return;
        const jsaved = JThrowable.take(); GDProjectBehavior.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDProjectBehavior.jclinitDone = true;
        GDProjectBehavior.jclinit_NULL_GDBEHAVIOR(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NULL_GDBEHAVIOR: GDProjectBehavior | null = null;
    static get NULL_GDBEHAVIOR(): GDProjectBehavior | null {
        GDProjectBehavior.jclinit();
        return GDProjectBehavior.jv_NULL_GDBEHAVIOR;
    }
    static set NULL_GDBEHAVIOR(value: GDProjectBehavior | null) {
        GDProjectBehavior.jclinit();
        GDProjectBehavior.jv_NULL_GDBEHAVIOR = value;
    }
    static jclinit_NULL_GDBEHAVIOR(): void {
        GDProjectBehavior.jv_NULL_GDBEHAVIOR = new GDProjectBehavior().jinit_GDProjectBehavior_1(jnp(StringUtil.getInstance()).NULL_STRING);
    }
    type: string | null = null;

    jfields_GDProjectBehavior(): void {
    
    }
    

    jinit_GDProjectBehavior_1(type: string | null): GDProjectBehavior {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDProjectBehavior();
        this.type = type;
        return this;
    }
}

