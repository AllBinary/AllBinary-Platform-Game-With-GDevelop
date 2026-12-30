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

@global export class GDPrimitiveDrawingAnimationFactory extends JObject implements AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface {

    jclassName(): string {
        return "org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory";
    }
    clearBetweenFrames: bool = false;
    absolute: bool = false;
    filled: bool = false;
    outlineSize: i32 = 0;
    outlineColor: i32 = 0;
    fillColor: i32 = 0;

    jfields_GDPrimitiveDrawingAnimationFactory(): void {
    
    
    
    
    
    
    }
    

    jinit_GDPrimitiveDrawingAnimationFactory_0(): GDPrimitiveDrawingAnimationFactory {
        if (JThrowable.pending !== null) return this;
        this.jinit_GDPrimitiveDrawingAnimationFactory_5(false, true, 1, 0, 0xffffff);
        return this;
    }
    

    jinit_GDPrimitiveDrawingAnimationFactory_5(absolute: bool, filled: bool, outlineSize: i32, outlineColor: i32, fillColor: i32): GDPrimitiveDrawingAnimationFactory {
        if (JThrowable.pending !== null) return this;
        this.jinit_GDPrimitiveDrawingAnimationFactory_6(absolute, filled, outlineSize, outlineColor, fillColor, true);
        return this;
    }
    

    jinit_GDPrimitiveDrawingAnimationFactory_6(absolute: bool, filled: bool, outlineSize: i32, outlineColor: i32, fillColor: i32, clearBetweenFrames: bool): GDPrimitiveDrawingAnimationFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDPrimitiveDrawingAnimationFactory();
        this.clearBetweenFrames = clearBetweenFrames;
        this.absolute = absolute;
        this.filled = filled;
        { const jt = JMath.max(0, outlineSize); if (JThrowable.pending !== null) return this; this.outlineSize = jt; }; if (JThrowable.pending !== null) return this;
        this.outlineColor = outlineColor;
        this.fillColor = fillColor;
        return this;
    }
    

    drawing(): GDPrimitiveDrawing | null {
        if (JThrowable.pending !== null) return null;
        let drawing: GDPrimitiveDrawing | null = new GDPrimitiveDrawing().jinit_GDPrimitiveDrawing_0(); if (JThrowable.pending !== null) return null;
        drawing!.clearBetweenFrames = this.clearBetweenFrames;
        drawing!.absolute = this.absolute;
        drawing!.filled = this.filled;
        drawing!.outlineSize = this.outlineSize;
        drawing!.color(false, this.outlineColor); if (JThrowable.pending !== null) return null;
        drawing!.color(true, this.fillColor); if (JThrowable.pending !== null) return null;
        return drawing;
    }
    

    getInstance1(instanceId: i32): Animation | null {
        if (JThrowable.pending !== null) return null;
        return this.drawing();
    }
    

    getInstanceAnimation(animationInterface: Animation | null): Animation | null {
        if (JThrowable.pending !== null) return null;
        return this.drawing();
    }
    

    setInitialScale(scaleProperties: ScaleProperties | null): void {
    }
}

