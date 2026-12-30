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

@global export class GDIndividualAnimationBehaviorFactory extends GDAnimationBehaviorBaseFactory {

    jclassName(): string {
        return "org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDIndividualAnimationBehaviorFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDIndividualAnimationBehaviorFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDIndividualAnimationBehaviorFactory.jclinitDone = true;
        GDIndividualAnimationBehaviorFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDIndividualAnimationBehaviorFactory | null = null;
    static get instance(): GDIndividualAnimationBehaviorFactory | null {
        GDIndividualAnimationBehaviorFactory.jclinit();
        return GDIndividualAnimationBehaviorFactory.jv_instance;
    }
    static set instance(value: GDIndividualAnimationBehaviorFactory | null) {
        GDIndividualAnimationBehaviorFactory.jclinit();
        GDIndividualAnimationBehaviorFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDIndividualAnimationBehaviorFactory.jv_instance = new GDIndividualAnimationBehaviorFactory().jinit_GDIndividualAnimationBehaviorFactory_0();
    }

    jinit_GDIndividualAnimationBehaviorFactory_0(): GDIndividualAnimationBehaviorFactory {
        super.jinit_GDAnimationBehaviorBaseFactory_0();
        return this;
    }
    

    static getInstance(): GDAnimationBehaviorBaseFactory | null {
        return GDIndividualAnimationBehaviorFactory.instance;
    }
    

    create(): GDAnimationBehaviorBase | null {
        if (JThrowable.pending !== null) return null;
        return new GDIndividualAnimationBehavior().jinit_GDIndividualAnimationBehavior_0();
    }
}

