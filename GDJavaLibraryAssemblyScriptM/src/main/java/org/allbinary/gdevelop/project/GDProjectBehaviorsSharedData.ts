/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.project
// import org.allbinary.logic.string.StringUtil

@global export class GDProjectBehaviorsSharedData extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDProjectBehaviorsSharedData.jclinitDone) return;
        const jsaved = JThrowable.take(); GDProjectBehaviorsSharedData.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDProjectBehaviorsSharedData.jclinitDone = true;
        GDProjectBehaviorsSharedData.jclinit_NULL_GDBEHAVIORSHAREDDATA(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NULL_GDBEHAVIORSHAREDDATA: GDProjectBehaviorsSharedData | null = null;
    static get NULL_GDBEHAVIORSHAREDDATA(): GDProjectBehaviorsSharedData | null {
        GDProjectBehaviorsSharedData.jclinit();
        return GDProjectBehaviorsSharedData.jv_NULL_GDBEHAVIORSHAREDDATA;
    }
    static set NULL_GDBEHAVIORSHAREDDATA(value: GDProjectBehaviorsSharedData | null) {
        GDProjectBehaviorsSharedData.jclinit();
        GDProjectBehaviorsSharedData.jv_NULL_GDBEHAVIORSHAREDDATA = value;
    }
    static jclinit_NULL_GDBEHAVIORSHAREDDATA(): void {
        GDProjectBehaviorsSharedData.jv_NULL_GDBEHAVIORSHAREDDATA = new GDProjectBehaviorsSharedData().jinit_GDProjectBehaviorsSharedData_1(jnp(StringUtil.getInstance()).NULL_STRING);
    }
    type: string | null = null;

    jfields_GDProjectBehaviorsSharedData(): void {
    
    }
    

    jinit_GDProjectBehaviorsSharedData_1(type: string | null): GDProjectBehaviorsSharedData {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDProjectBehaviorsSharedData();
        this.type = type;
        return this;
    }
}

