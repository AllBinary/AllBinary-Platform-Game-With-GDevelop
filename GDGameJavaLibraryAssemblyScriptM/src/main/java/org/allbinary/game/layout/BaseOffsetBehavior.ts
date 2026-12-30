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

@global export class BaseOffsetBehavior extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.BaseOffsetBehavior";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (BaseOffsetBehavior.jclinitDone) return;
        const jsaved = JThrowable.take(); BaseOffsetBehavior.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        BaseOffsetBehavior.jclinitDone = true;
        BaseOffsetBehavior.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: BaseOffsetBehavior | null = null;
    static get instance(): BaseOffsetBehavior | null {
        BaseOffsetBehavior.jclinit();
        return BaseOffsetBehavior.jv_instance;
    }
    static set instance(value: BaseOffsetBehavior | null) {
        BaseOffsetBehavior.jclinit();
        BaseOffsetBehavior.jv_instance = value;
    }
    static jclinit_instance(): void {
        BaseOffsetBehavior.jv_instance = new BaseOffsetBehavior().jinit_BaseOffsetBehavior_0();
    }

    jinit_BaseOffsetBehavior_0(): BaseOffsetBehavior {
        super.jinit_JObject_0();
        return this;
    }
    

    static getInstance(): BaseOffsetBehavior | null {
        return BaseOffsetBehavior.instance;
    }
    

    PointX(value: i32): i32 {
        return 0;
    }
    

    PointY(value: i32): i32 {
        return 0;
    }
}

