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
// package org.allbinary.game.layer.special

@global export class TempMapMovementBehavior extends TempMovementBehavior {

    jclassName(): string {
        return "org.allbinary.game.layer.special.TempMapMovementBehavior";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (TempMapMovementBehavior.jclinitDone) return;
        const jsaved = JThrowable.take(); TempMapMovementBehavior.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        TempMapMovementBehavior.jclinitDone = true;
        TempMapMovementBehavior.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: TempMapMovementBehavior | null = null;
    static get instance(): TempMapMovementBehavior | null {
        TempMapMovementBehavior.jclinit();
        return TempMapMovementBehavior.jv_instance;
    }
    static set instance(value: TempMapMovementBehavior | null) {
        TempMapMovementBehavior.jclinit();
        TempMapMovementBehavior.jv_instance = value;
    }
    static jclinit_instance(): void {
        TempMapMovementBehavior.jv_instance = new TempMapMovementBehavior().jinit_TempMapMovementBehavior_0();
    }

    jinit_TempMapMovementBehavior_0(): TempMapMovementBehavior {
        super.jinit_TempMovementBehavior_0();
        return this;
    }
    

    static getInstance(): TempMapMovementBehavior | null {
        return TempMapMovementBehavior.instance;
    }
}

