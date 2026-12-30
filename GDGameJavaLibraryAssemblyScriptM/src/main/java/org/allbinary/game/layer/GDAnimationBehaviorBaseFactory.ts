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

@global export class GDAnimationBehaviorBaseFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDAnimationBehaviorBaseFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDAnimationBehaviorBaseFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDAnimationBehaviorBaseFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDAnimationBehaviorBaseFactory.jclinitDone = true;
        GDAnimationBehaviorBaseFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDAnimationBehaviorBaseFactory | null = null;
    static get instance(): GDAnimationBehaviorBaseFactory | null {
        GDAnimationBehaviorBaseFactory.jclinit();
        return GDAnimationBehaviorBaseFactory.jv_instance;
    }
    static set instance(value: GDAnimationBehaviorBaseFactory | null) {
        GDAnimationBehaviorBaseFactory.jclinit();
        GDAnimationBehaviorBaseFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDAnimationBehaviorBaseFactory.jv_instance = new GDAnimationBehaviorBaseFactory().jinit_GDAnimationBehaviorBaseFactory_0();
    }

    jinit_GDAnimationBehaviorBaseFactory_0(): GDAnimationBehaviorBaseFactory {
        super.jinit_JObject_0();
        return this;
    }
    

    static getInstance(): GDAnimationBehaviorBaseFactory | null {
        return GDAnimationBehaviorBaseFactory.instance;
    }
    

    create(): GDAnimationBehaviorBase | null {
        if (JThrowable.pending !== null) return null;
        return GDAnimationBehaviorBase.getInstance();
    }
}

