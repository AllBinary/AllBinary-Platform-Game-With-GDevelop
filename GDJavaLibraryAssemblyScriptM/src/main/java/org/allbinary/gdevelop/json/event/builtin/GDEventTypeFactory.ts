/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
// import org.allbinary.logic.string.StringUtil

@global export class GDEventTypeFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDEventTypeFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDEventTypeFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDEventTypeFactory.jclinitDone = true;
        GDEventTypeFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDEventTypeFactory | null = null;
    static get instance(): GDEventTypeFactory | null {
        GDEventTypeFactory.jclinit();
        return GDEventTypeFactory.jv_instance;
    }
    static set instance(value: GDEventTypeFactory | null) {
        GDEventTypeFactory.jclinit();
        GDEventTypeFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDEventTypeFactory.jv_instance = new GDEventTypeFactory().jinit_GDEventTypeFactory_0();
    }
    COMMENT: string | null = null;
    FOR_EACH: string | null = null;
    FOR_EACH_CHILD: string | null = null;
    GROUP: string | null = null;
    LINK: string | null = null;
    REPEAT: string | null = null;
    STANDARD: string | null = null;
    WHILE: string | null = null;

    jfields_GDEventTypeFactory(): void {
    this.COMMENT = "BuiltinCommonInstructions::Comment";
    this.FOR_EACH = "BuiltinCommonInstructions::ForEach";
    this.FOR_EACH_CHILD = "BuiltinCommonInstructions::ForEachChild";
    this.GROUP = "BuiltinCommonInstructions::Group";
    this.LINK = "BuiltinCommonInstructions::Link";
    this.REPEAT = "BuiltinCommonInstructions::Repeat";
    this.STANDARD = "BuiltinCommonInstructions::Standard";
    this.WHILE = "BuiltinCommonInstructions::While";
    }

    jinit_GDEventTypeFactory_0(): GDEventTypeFactory {
        super.jinit_JObject_0();
        this.jfields_GDEventTypeFactory();
        return this;
    }
    

    static getInstance(): GDEventTypeFactory | null {
        return GDEventTypeFactory.instance;
    }
    

    get(type: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        if (JString.compareTo1(type, this.COMMENT) == 0) { if (JThrowable.pending !== null) return null;
            return this.COMMENT;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(type, this.FOR_EACH) == 0) { if (JThrowable.pending !== null) return null;
            return this.FOR_EACH;
        } else { if (JThrowable.pending !== null) return null; if (JString.equals1(this.FOR_EACH_CHILD, type) || JString.equals1("BuiltinCommonInstructions::ForEachChildVariable", type)) { if (JThrowable.pending !== null) return null;
            return this.FOR_EACH_CHILD;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(type, this.GROUP) == 0) { if (JThrowable.pending !== null) return null;
            return this.GROUP;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(type, this.LINK) == 0) { if (JThrowable.pending !== null) return null;
            return this.LINK;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(type, this.REPEAT) == 0) { if (JThrowable.pending !== null) return null;
            return this.REPEAT;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(type, this.STANDARD) == 0) { if (JThrowable.pending !== null) return null;
            return this.STANDARD;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(type, this.WHILE) == 0) { if (JThrowable.pending !== null) return null;
            return this.WHILE;
        } } } } } } } } if (JThrowable.pending !== null) return null;
        return jnp(StringUtil.getInstance()).NULL_STRING;
    }
}

