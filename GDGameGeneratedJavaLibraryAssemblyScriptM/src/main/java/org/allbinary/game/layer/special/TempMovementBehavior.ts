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

@global export class TempMovementBehavior extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.special.TempMovementBehavior";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (TempMovementBehavior.jclinitDone) return;
        const jsaved = JThrowable.take(); TempMovementBehavior.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        TempMovementBehavior.jclinitDone = true;
        TempMovementBehavior.jclinit_NULL_TEMP_MOVEMENT_BEHAVIOR(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NULL_TEMP_MOVEMENT_BEHAVIOR: TempMovementBehavior | null = null;
    static get NULL_TEMP_MOVEMENT_BEHAVIOR(): TempMovementBehavior | null {
        TempMovementBehavior.jclinit();
        return TempMovementBehavior.jv_NULL_TEMP_MOVEMENT_BEHAVIOR;
    }
    static set NULL_TEMP_MOVEMENT_BEHAVIOR(value: TempMovementBehavior | null) {
        TempMovementBehavior.jclinit();
        TempMovementBehavior.jv_NULL_TEMP_MOVEMENT_BEHAVIOR = value;
    }
    static jclinit_NULL_TEMP_MOVEMENT_BEHAVIOR(): void {
        TempMovementBehavior.jv_NULL_TEMP_MOVEMENT_BEHAVIOR = new TempMovementBehavior().jinit_TempMovementBehavior_0();
    }

    jinit_TempMovementBehavior_0(): TempMovementBehavior {
        super.jinit_JObject_0();
        return this;
    }
}

