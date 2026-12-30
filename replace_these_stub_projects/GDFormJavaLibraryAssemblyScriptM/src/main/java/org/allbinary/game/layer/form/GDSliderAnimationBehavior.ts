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
// package org.allbinary.game.layer.form
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.IndexedAnimation
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject

@global export class GDSliderAnimationBehavior extends GDItemAnimationBehavior implements GDGameLayerItemStateListener {

    jclassName(): string {
        return "org.allbinary.game.layer.form.GDSliderAnimationBehavior";
    }
    

    jinit_GDSliderAnimationBehavior_0(): GDSliderAnimationBehavior {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDItemAnimationBehavior_0();
        return this;
    }
    

    init(gdObject: GDObject | null, animationInterfaceFactoryInterfaceArray: StaticArray<AnimationInterfaceFactoryInterface | null> | null): StaticArray<IndexedAnimation | null> | null {
        if (JThrowable.pending !== null) return null;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return null; }
        return null;
    }
    

    setAnimationArray(animationArray: StaticArray<IndexedAnimation | null> | null): void {
    }
    

    setValue(value: i32): void {
    }
    

    add(gameLayer: GDGameLayer | null): void {
    }
    

    itemStateChanged(gameLayerAsItem: GDGameLayer | null): void {
    }
    

    Value(): i32 {
        if (JThrowable.pending !== null) return 0;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return 0; }
        return 0;
    }
}

