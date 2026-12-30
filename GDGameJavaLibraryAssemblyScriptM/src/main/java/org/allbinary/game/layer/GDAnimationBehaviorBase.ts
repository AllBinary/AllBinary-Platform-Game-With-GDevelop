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
// package org.allbinary.game.layer
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.IndexedAnimation
// import org.allbinary.game.layout.GDObject
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.communication.log.LogUtil

@global export class GDAnimationBehaviorBase extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDAnimationBehaviorBase";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDAnimationBehaviorBase.jclinitDone) return;
        const jsaved = JThrowable.take(); GDAnimationBehaviorBase.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDAnimationBehaviorBase.jclinitDone = true;
        GDAnimationBehaviorBase.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDAnimationBehaviorBase | null = null;
    static get instance(): GDAnimationBehaviorBase | null {
        GDAnimationBehaviorBase.jclinit();
        return GDAnimationBehaviorBase.jv_instance;
    }
    static set instance(value: GDAnimationBehaviorBase | null) {
        GDAnimationBehaviorBase.jclinit();
        GDAnimationBehaviorBase.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDAnimationBehaviorBase.jv_instance = new GDAnimationBehaviorBase().jinit_GDAnimationBehaviorBase_0();
    }
    logUtil: LogUtil | null = null;

    jfields_GDAnimationBehaviorBase(): void {
    this.logUtil = LogUtil.getInstance();
    }

    jinit_GDAnimationBehaviorBase_0(): GDAnimationBehaviorBase {
        super.jinit_JObject_0();
        this.jfields_GDAnimationBehaviorBase();
        return this;
    }
    

    static getInstance(): GDAnimationBehaviorBase | null {
        return GDAnimationBehaviorBase.instance;
    }
    

    init(gdObject: GDObject | null, animationInterfaceFactoryInterfaceArray: StaticArray<AnimationInterfaceFactoryInterface | null> | null): StaticArray<IndexedAnimation | null> | null {
        if (JThrowable.pending !== null) return null;
        let size: i32 = animationInterfaceFactoryInterfaceArray!.length;
        let initIndexedAnimationInterfaceArray: StaticArray<IndexedAnimation | null> | null = new StaticArray<IndexedAnimation | null>(size);
        for (let index: i32 = 0; index < size; index++) {
            do {
                JArrays.putn(initIndexedAnimationInterfaceArray, index, changetype<IndexedAnimation | null>(jnn(JArrays.getn(animationInterfaceFactoryInterfaceArray, index)).getInstance1(JObject.jhashCode(gdObject)))); if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype<JException | null>(JThrowable.take());
                let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return null;
                this.logUtil!.put(JObject.jtoString(jnp(jnp(new StringMaker().jinit_StringMaker_0()!.append(JObject.jtoString(JArrays.get(animationInterfaceFactoryInterfaceArray, index)))).append(" index: ")).appendint(index)), this, commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
                this.logUtil!.put(JObject.jtoString(gdObject), this, commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype<StaticArray<IndexedAnimation | null> | null>(initIndexedAnimationInterfaceArray);
    }
    

    setAnimationArray(rotationAnimationInterfaceArray: StaticArray<IndexedAnimation | null> | null): void {
    }
    

    hasFocus(): bool {
        return false;
    }
    

    setFocus(focused: bool): void {
    }
    

    add(gameLayer: GDGameLayer | null): void {
    }
    

    set(gameLayer: GDGameLayer | null, gdObject: GDObject | null): void {
    }
    

    setRotation(gameLayer: GDGameLayer | null, angleAdjustment: i16): void {
    }
    

    animate(gdObject: GDObject | null, initIndexedAnimationInterfaceArray: StaticArray<IndexedAnimation | null> | null, timeDelta: i64): void {
    }
    

    toString2(gdObject: GDObject | null, stringBuffer: StringMaker | null): void {
    }
}

