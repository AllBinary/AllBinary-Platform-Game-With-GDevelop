/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.allbinary.logic.string.StringUtil

@global export class GDTypeFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDTypeFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDTypeFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDTypeFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDTypeFactory.jclinitDone = true;
        GDTypeFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDTypeFactory | null = null;
    static get instance(): GDTypeFactory | null {
        GDTypeFactory.jclinit();
        return GDTypeFactory.jv_instance;
    }
    static set instance(value: GDTypeFactory | null) {
        GDTypeFactory.jclinit();
        GDTypeFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDTypeFactory.jv_instance = new GDTypeFactory().jinit_GDTypeFactory_0();
    }
    STRING: string | null = null;
    NUMBER: string | null = null;
    BOOLEAN: string | null = null;
    STRUCTURE: string | null = null;
    ARRAY: string | null = null;

    jfields_GDTypeFactory(): void {
    this.STRING = "String";
    this.NUMBER = "Number";
    this.BOOLEAN = "Boolean";
    this.STRUCTURE = "Structure";
    this.ARRAY = "Array";
    }

    jinit_GDTypeFactory_0(): GDTypeFactory {
        super.jinit_JObject_0();
        this.jfields_GDTypeFactory();
        return this;
    }
    

    static getInstance(): GDTypeFactory | null {
        return GDTypeFactory.instance;
    }
    

    get(type: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        if (JString.compareTo1(this.STRING, type) == 0) { if (JThrowable.pending !== null) return null;
            return this.STRING;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(this.NUMBER, type) == 0) { if (JThrowable.pending !== null) return null;
            return this.NUMBER;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(this.BOOLEAN, type) == 0) { if (JThrowable.pending !== null) return null;
            return this.BOOLEAN;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(this.STRUCTURE, type) == 0) { if (JThrowable.pending !== null) return null;
            return this.STRUCTURE;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(this.ARRAY, type) == 0) { if (JThrowable.pending !== null) return null;
            return this.ARRAY;
        } } } } } if (JThrowable.pending !== null) return null;
        return jnp(StringUtil.getInstance()).NULL_STRING;
    }
    

    isPrimitive(type: string | null): bool {
        if (this.STRING == type) {
            return true;
        } else if (this.NUMBER == type) {
            return true;
        } else if (this.BOOLEAN == type) {
            return true;
        }
        return false;
    }
}

