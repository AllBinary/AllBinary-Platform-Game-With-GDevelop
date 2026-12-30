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
// package org.allbinary.game.canvas
// import org.allbinary.logic.NullUtil

@global export class GDVariableNameUtil extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDVariableNameUtil";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDVariableNameUtil.jclinitDone) return;
        const jsaved = JThrowable.take(); GDVariableNameUtil.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDVariableNameUtil.jclinitDone = true;
        GDVariableNameUtil.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDVariableNameUtil | null = null;
    static get instance(): GDVariableNameUtil | null {
        GDVariableNameUtil.jclinit();
        return GDVariableNameUtil.jv_instance;
    }
    static set instance(value: GDVariableNameUtil | null) {
        GDVariableNameUtil.jclinit();
        GDVariableNameUtil.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDVariableNameUtil.jv_instance = new GDVariableNameUtil().jinit_GDVariableNameUtil_0();
    }
    NOT_FOUND: Object | null = null;

    jfields_GDVariableNameUtil(): void {
    this.NOT_FOUND = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    

    static getInstance(): GDVariableNameUtil | null {
        return GDVariableNameUtil.instance;
    }
    

    jinit_GDVariableNameUtil_0(): GDVariableNameUtil {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDVariableNameUtil();
        return this;
    }
    

    convert_2_intObject(old: i32, value: Object | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return ((value instanceof JNumber) ? (changetype<JNumber | null>(value))!.intValue() : old);
    }
    

    convert_2_longObject(old: i64, value: Object | null): i64 {
        if (JThrowable.pending !== null) return 0;
        return ((value instanceof JNumber) ? (changetype<JNumber | null>(value))!.longValue() : old);
    }
    

    convert_2_floatObject(old: f32, value: Object | null): f32 {
        if (JThrowable.pending !== null) return 0.0;
        return ((value instanceof JNumber) ? (changetype<JNumber | null>(value))!.floatValue() : old);
    }
    

    convert_2_doubleObject(old: f64, value: Object | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return ((value instanceof JNumber) ? (changetype<JNumber | null>(value))!.doubleValue() : old);
    }
    

    convert_2_booleanObject(old: bool, value: Object | null): bool {
        if (JThrowable.pending !== null) return false;
        return ((value instanceof JBoolean) ? (changetype<JBoolean | null>(value))!.booleanValue() : old);
    }
    

    arrayValue(current: Object | null, value: Object | null): Object | null {
        if (JThrowable.pending !== null) return null;
        if (value != null && JObject.jclassOf(current) == JObject.jclassOf(value)) { if (JThrowable.pending !== null) return null;
            return changetype<Object | null>(value);
        } if (JThrowable.pending !== null) return null;
        return current;
    }
    

    convert_2_StringObject(old: string | null, value: Object | null): string | null {
        if (JThrowable.pending !== null) return null;
        return JObject.jtoString(value);
    }
}

