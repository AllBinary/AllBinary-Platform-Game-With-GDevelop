/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.animation.compound
// import org.allbinary.animation.Animation
// import org.allbinary.animation.AnimationBehaviorFactory
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.IndexedAnimation
// import org.allbinary.media.ScaleProperties

@global export class ScrollBarAnimationInterfaceFactory extends CompoundAnimationInterfaceFactory {

    jclassName(): string {
        return "org.allbinary.animation.compound.ScrollBarAnimationInterfaceFactory";
    }
    width: i32 = 0;
    height: i32 = 0;
    scaleProperties: ScaleProperties | null = null;

    jfields_ScrollBarAnimationInterfaceFactory(): void {
    
    
    this.scaleProperties = ScaleProperties.instance;
    }
    

    jinit_ScrollBarAnimationInterfaceFactory_4(basicAnimationInterfaceFactoryInterfaceArray: StaticArray<AnimationInterfaceFactoryInterface | null> | null, width: i32, height: i32, animationBehaviorFactory: AnimationBehaviorFactory | null): ScrollBarAnimationInterfaceFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_CompoundAnimationInterfaceFactory_2(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory);
        this.jfields_ScrollBarAnimationInterfaceFactory();
        this.width = width;
        this.height = height;
        return this;
    }
    

    createArray(size: i32): StaticArray<Animation | null> | null {
        return changetype<StaticArray<Animation | null> | null>(new StaticArray<IndexedAnimation | null>(size));
    }
    

    createAnimation(animationInterfaceArray: StaticArray<Animation | null> | null): Animation | null {
        if (JThrowable.pending !== null) return null;
        return new ScrollBarAnimation().jinit_ScrollBarAnimation_4(changetype<StaticArray<IndexedAnimation | null> | null>(animationInterfaceArray), this.scaleProperties!.scaleWidth, this.scaleProperties!.scaleHeight, this.animationBehaviorFactory!.getOrCreateInstance());
    }
    

    setInitialScale(scaleProperties: ScaleProperties | null): void {
        if (JThrowable.pending !== null) return;
        this.scaleProperties = scaleProperties;
    }
}

