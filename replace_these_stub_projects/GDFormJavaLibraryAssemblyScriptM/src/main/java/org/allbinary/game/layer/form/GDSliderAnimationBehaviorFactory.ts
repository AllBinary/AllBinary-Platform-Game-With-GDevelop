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
// package org.allbinary.game.layer.form
// import org.allbinary.game.layer.GDAnimationBehaviorBase
// import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory

@global export class GDSliderAnimationBehaviorFactory extends GDAnimationBehaviorBaseFactory {

    jclassName(): string {
        return "org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDSliderAnimationBehaviorFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDSliderAnimationBehaviorFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDSliderAnimationBehaviorFactory.jclinitDone = true;
        GDSliderAnimationBehaviorFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDSliderAnimationBehaviorFactory | null = null;
    static get instance(): GDSliderAnimationBehaviorFactory | null {
        GDSliderAnimationBehaviorFactory.jclinit();
        return GDSliderAnimationBehaviorFactory.jv_instance;
    }
    static set instance(value: GDSliderAnimationBehaviorFactory | null) {
        GDSliderAnimationBehaviorFactory.jclinit();
        GDSliderAnimationBehaviorFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDSliderAnimationBehaviorFactory.jv_instance = new GDSliderAnimationBehaviorFactory().jinit_GDSliderAnimationBehaviorFactory_0();
    }

    jinit_GDSliderAnimationBehaviorFactory_0(): GDSliderAnimationBehaviorFactory {
        super.jinit_GDAnimationBehaviorBaseFactory_0();
        return this;
    }
    

    static getInstance(): GDSliderAnimationBehaviorFactory | null {
        return GDSliderAnimationBehaviorFactory.instance;
    }
    

    create(): GDAnimationBehaviorBase | null {
        if (JThrowable.pending !== null) return null;
        return new GDSliderAnimationBehavior().jinit_GDSliderAnimationBehavior_0();
    }
}

