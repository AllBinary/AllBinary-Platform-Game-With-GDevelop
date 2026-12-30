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
// import org.allbinary.animation.Animation
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// import org.allbinary.media.ScaleProperties

@global export class GDPrimitiveDrawingLinesOnlyAnimationFactory extends JObject implements AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface {

    jclassName(): string {
        return "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory";
    }

    jinit_GDPrimitiveDrawingLinesOnlyAnimationFactory_0(): GDPrimitiveDrawingLinesOnlyAnimationFactory {
        super.jinit_JObject_0();
        return this;
    }
    

    getInstance1(instanceId: i32): Animation | null {
        if (JThrowable.pending !== null) return null;
        return new GDPrimitiveDrawingLinesOnly().jinit_GDPrimitiveDrawingLinesOnly_0();
    }
    

    getInstanceAnimation(animationInterface: Animation | null): Animation | null {
        if (JThrowable.pending !== null) return null;
        return new GDPrimitiveDrawingLinesOnly().jinit_GDPrimitiveDrawingLinesOnly_0();
    }
    

    setInitialScale(scaleProperties: ScaleProperties | null): void {
    }
}

