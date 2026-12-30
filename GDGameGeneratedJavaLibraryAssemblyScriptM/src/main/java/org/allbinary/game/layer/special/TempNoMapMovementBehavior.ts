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

@global export class TempNoMapMovementBehavior extends TempMovementBehavior {

    jclassName(): string {
        return "org.allbinary.game.layer.special.TempNoMapMovementBehavior";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (TempNoMapMovementBehavior.jclinitDone) return;
        const jsaved = JThrowable.take(); TempNoMapMovementBehavior.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        TempNoMapMovementBehavior.jclinitDone = true;
        TempNoMapMovementBehavior.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: TempNoMapMovementBehavior | null = null;
    static get instance(): TempNoMapMovementBehavior | null {
        TempNoMapMovementBehavior.jclinit();
        return TempNoMapMovementBehavior.jv_instance;
    }
    static set instance(value: TempNoMapMovementBehavior | null) {
        TempNoMapMovementBehavior.jclinit();
        TempNoMapMovementBehavior.jv_instance = value;
    }
    static jclinit_instance(): void {
        TempNoMapMovementBehavior.jv_instance = new TempNoMapMovementBehavior().jinit_TempNoMapMovementBehavior_0();
    }

    jinit_TempNoMapMovementBehavior_0(): TempNoMapMovementBehavior {
        super.jinit_TempMovementBehavior_0();
        return this;
    }
    

    static getInstance(): TempNoMapMovementBehavior | null {
        return TempNoMapMovementBehavior.instance;
    }
}

