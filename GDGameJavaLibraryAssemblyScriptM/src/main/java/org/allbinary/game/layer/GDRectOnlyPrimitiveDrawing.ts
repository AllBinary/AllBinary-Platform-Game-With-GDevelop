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
// import javax.microedition.lcdui.Graphics
// import org.allbinary.animation.Animation
// import org.allbinary.animation.vector.ARectangleFilledAnimation
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.logic.communication.log.LogUtil

@global export class GDRectOnlyPrimitiveDrawing extends Animation {

    jclassName(): string {
        return "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing";
    }
    logUtil: LogUtil | null = null;
    rectangleFilledAnimation: ARectangleFilledAnimation | null = null;
    x: i32 = 0;
    y: i32 = 0;

    jfields_GDRectOnlyPrimitiveDrawing(): void {
    this.logUtil = LogUtil.getInstance();
    this.rectangleFilledAnimation = new ARectangleFilledAnimation().jinit_ARectangleFilledAnimation_0();
    this.x = 0;
    this.y = 0;
    }

    jinit_GDRectOnlyPrimitiveDrawing_0(): GDRectOnlyPrimitiveDrawing {
        super.jinit_Animation_0();
        this.jfields_GDRectOnlyPrimitiveDrawing();
        return this;
    }
    

    nextFrame(): void {
    }
    

    addFillColor(basicColor: BasicColor | null): void {
        if (JThrowable.pending !== null) return;
        this.rectangleFilledAnimation!.setBasicColorP(basicColor); if (JThrowable.pending !== null) return;
    }
    

    addFillRectangle(x: i32, y: i32, x2: i32, y2: i32): void {
        if (JThrowable.pending !== null) return;
        this.rectangleFilledAnimation!.x = x;
        this.rectangleFilledAnimation!.y = y;
        this.rectangleFilledAnimation!.setWidth(x2 - x); if (JThrowable.pending !== null) return;
        this.rectangleFilledAnimation!.setHeight(y2 - y); if (JThrowable.pending !== null) return;
    }
    

    paintXY(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        this.rectangleFilledAnimation!.paintXY(graphics, this.x, this.y); if (JThrowable.pending !== null) return;
    }
    

    paintThreedXYZ(graphics: Graphics | null, x: i32, y: i32, z: i32): void {
    }
}

