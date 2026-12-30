/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layout

@global export class OffsetBehavior extends BaseOffsetBehavior {

    jclassName(): string {
        return "org.allbinary.game.layout.OffsetBehavior";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (OffsetBehavior.jclinitDone) return;
        const jsaved = JThrowable.take(); OffsetBehavior.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        OffsetBehavior.jclinitDone = true;
        OffsetBehavior.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: OffsetBehavior | null = null;
    static get instance(): OffsetBehavior | null {
        OffsetBehavior.jclinit();
        return OffsetBehavior.jv_instance;
    }
    static set instance(value: OffsetBehavior | null) {
        OffsetBehavior.jclinit();
        OffsetBehavior.jv_instance = value;
    }
    static jclinit_instance(): void {
        OffsetBehavior.jv_instance = new OffsetBehavior().jinit_OffsetBehavior_0();
    }

    jinit_OffsetBehavior_0(): OffsetBehavior {
        super.jinit_BaseOffsetBehavior_0();
        return this;
    }
    

    static getInstance(): OffsetBehavior | null {
        return OffsetBehavior.instance;
    }
    

    PointX(value: i32): i32 {
        return value;
    }
    

    PointY(value: i32): i32 {
        return value;
    }
}

