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

@global export class GDSingleAnimationBehaviorFactory extends GDAnimationBehaviorBaseFactory {

    jclassName(): string {
        return "org.allbinary.game.layer.GDSingleAnimationBehaviorFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDSingleAnimationBehaviorFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDSingleAnimationBehaviorFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDSingleAnimationBehaviorFactory.jclinitDone = true;
        GDSingleAnimationBehaviorFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDSingleAnimationBehaviorFactory | null = null;
    static get instance(): GDSingleAnimationBehaviorFactory | null {
        GDSingleAnimationBehaviorFactory.jclinit();
        return GDSingleAnimationBehaviorFactory.jv_instance;
    }
    static set instance(value: GDSingleAnimationBehaviorFactory | null) {
        GDSingleAnimationBehaviorFactory.jclinit();
        GDSingleAnimationBehaviorFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDSingleAnimationBehaviorFactory.jv_instance = new GDSingleAnimationBehaviorFactory().jinit_GDSingleAnimationBehaviorFactory_0();
    }

    jinit_GDSingleAnimationBehaviorFactory_0(): GDSingleAnimationBehaviorFactory {
        super.jinit_GDAnimationBehaviorBaseFactory_0();
        return this;
    }
    

    static getInstance(): GDAnimationBehaviorBaseFactory | null {
        return GDSingleAnimationBehaviorFactory.instance;
    }
    

    create(): GDAnimationBehaviorBase | null {
        if (JThrowable.pending !== null) return null;
        return new GDSingleAnimationBehavior().jinit_GDSingleAnimationBehavior_0();
    }
}

