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

@global export class GDSoftJoystickAnimationBehaviorBaseFactory extends GDAnimationBehaviorBaseFactory {

    jclassName(): string {
        return "org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDSoftJoystickAnimationBehaviorBaseFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDSoftJoystickAnimationBehaviorBaseFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDSoftJoystickAnimationBehaviorBaseFactory.jclinitDone = true;
        GDSoftJoystickAnimationBehaviorBaseFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDSoftJoystickAnimationBehaviorBaseFactory | null = null;
    static get instance(): GDSoftJoystickAnimationBehaviorBaseFactory | null {
        GDSoftJoystickAnimationBehaviorBaseFactory.jclinit();
        return GDSoftJoystickAnimationBehaviorBaseFactory.jv_instance;
    }
    static set instance(value: GDSoftJoystickAnimationBehaviorBaseFactory | null) {
        GDSoftJoystickAnimationBehaviorBaseFactory.jclinit();
        GDSoftJoystickAnimationBehaviorBaseFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDSoftJoystickAnimationBehaviorBaseFactory.jv_instance = new GDSoftJoystickAnimationBehaviorBaseFactory().jinit_GDSoftJoystickAnimationBehaviorBaseFactory_0();
    }

    jinit_GDSoftJoystickAnimationBehaviorBaseFactory_0(): GDSoftJoystickAnimationBehaviorBaseFactory {
        super.jinit_GDAnimationBehaviorBaseFactory_0();
        return this;
    }
    

    static getInstance(): GDAnimationBehaviorBaseFactory | null {
        return GDSoftJoystickAnimationBehaviorBaseFactory.instance;
    }
    

    create(): GDAnimationBehaviorBase | null {
        if (JThrowable.pending !== null) return null;
        return new GDSoftJoystickAnimationBehavior().jinit_GDSoftJoystickAnimationBehavior_0();
    }
}

