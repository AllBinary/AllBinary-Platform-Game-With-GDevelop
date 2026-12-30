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
// package org.allbinary.game.layer

@global export class GDRotationBehaviorFactory extends GDAnimationBehaviorBaseFactory {

    jclassName(): string {
        return "org.allbinary.game.layer.GDRotationBehaviorFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDRotationBehaviorFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDRotationBehaviorFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDRotationBehaviorFactory.jclinitDone = true;
        GDRotationBehaviorFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDRotationBehaviorFactory | null = null;
    static get instance(): GDRotationBehaviorFactory | null {
        GDRotationBehaviorFactory.jclinit();
        return GDRotationBehaviorFactory.jv_instance;
    }
    static set instance(value: GDRotationBehaviorFactory | null) {
        GDRotationBehaviorFactory.jclinit();
        GDRotationBehaviorFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDRotationBehaviorFactory.jv_instance = new GDRotationBehaviorFactory().jinit_GDRotationBehaviorFactory_0();
    }

    jinit_GDRotationBehaviorFactory_0(): GDRotationBehaviorFactory {
        super.jinit_GDAnimationBehaviorBaseFactory_0();
        return this;
    }
    

    static getInstance(): GDAnimationBehaviorBaseFactory | null {
        return GDRotationBehaviorFactory.instance;
    }
    

    create(): GDAnimationBehaviorBase | null {
        if (JThrowable.pending !== null) return null;
        return new GDRotationBehavior().jinit_GDRotationBehavior_0();
    }
}

