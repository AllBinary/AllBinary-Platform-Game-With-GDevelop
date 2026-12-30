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

@global export class GDTextInputAnimationBehaviorFactory extends GDAnimationBehaviorBaseFactory {

    jclassName(): string {
        return "org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDTextInputAnimationBehaviorFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDTextInputAnimationBehaviorFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDTextInputAnimationBehaviorFactory.jclinitDone = true;
        GDTextInputAnimationBehaviorFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDTextInputAnimationBehaviorFactory | null = null;
    static get instance(): GDTextInputAnimationBehaviorFactory | null {
        GDTextInputAnimationBehaviorFactory.jclinit();
        return GDTextInputAnimationBehaviorFactory.jv_instance;
    }
    static set instance(value: GDTextInputAnimationBehaviorFactory | null) {
        GDTextInputAnimationBehaviorFactory.jclinit();
        GDTextInputAnimationBehaviorFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDTextInputAnimationBehaviorFactory.jv_instance = new GDTextInputAnimationBehaviorFactory().jinit_GDTextInputAnimationBehaviorFactory_0();
    }

    jinit_GDTextInputAnimationBehaviorFactory_0(): GDTextInputAnimationBehaviorFactory {
        super.jinit_GDAnimationBehaviorBaseFactory_0();
        return this;
    }
    

    static getInstance(): GDTextInputAnimationBehaviorFactory | null {
        return GDTextInputAnimationBehaviorFactory.instance;
    }
    

    create(): GDAnimationBehaviorBase | null {
        if (JThrowable.pending !== null) return null;
        return new GDTextInputAnimationBehavior().jinit_GDTextInputAnimationBehavior_0();
    }
}

