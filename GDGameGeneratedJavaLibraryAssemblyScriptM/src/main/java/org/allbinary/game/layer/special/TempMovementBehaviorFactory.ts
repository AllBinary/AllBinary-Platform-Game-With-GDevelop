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

@global export class TempMovementBehaviorFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.special.TempMovementBehaviorFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (TempMovementBehaviorFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); TempMovementBehaviorFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        TempMovementBehaviorFactory.jclinitDone = true;
        TempMovementBehaviorFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: TempMovementBehaviorFactory | null = null;
    static get instance(): TempMovementBehaviorFactory | null {
        TempMovementBehaviorFactory.jclinit();
        return TempMovementBehaviorFactory.jv_instance;
    }
    static set instance(value: TempMovementBehaviorFactory | null) {
        TempMovementBehaviorFactory.jclinit();
        TempMovementBehaviorFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        TempMovementBehaviorFactory.jv_instance = new TempMovementBehaviorFactory().jinit_TempMovementBehaviorFactory_0();
    }
    movementBehavior: TempMovementBehavior | null = null;

    jfields_TempMovementBehaviorFactory(): void {
    this.movementBehavior = TempMovementBehavior.NULL_TEMP_MOVEMENT_BEHAVIOR;
    }

    jinit_TempMovementBehaviorFactory_0(): TempMovementBehaviorFactory {
        super.jinit_JObject_0();
        this.jfields_TempMovementBehaviorFactory();
        return this;
    }
    

    static getInstance(): TempMovementBehaviorFactory | null {
        return TempMovementBehaviorFactory.instance;
    }
}

