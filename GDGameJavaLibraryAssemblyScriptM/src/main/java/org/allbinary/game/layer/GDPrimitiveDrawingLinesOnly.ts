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
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.layer.AllBinaryLayer
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD

@global export class GDPrimitiveDrawingLinesOnly extends Animation {

    jclassName(): string {
        return "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly";
    }
    logUtil: LogUtil | null = null;
    pointFactory: PointFactory | null = null;
    NULL_ALLBINARY_LAYER: AllBinaryLayer | null = null;
    colorAnimation: Animation | null = null;
    linePathAnimation: LinePathAnimation | null = null;
    pointList: BasicArrayList | null = null;

    jfields_GDPrimitiveDrawingLinesOnly(): void {
    this.logUtil = LogUtil.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.NULL_ALLBINARY_LAYER = AllBinaryLayer.NULL_ALLBINARY_LAYER;
    this.colorAnimation = new Animation().jinit_Animation_0();
    this.linePathAnimation = new LinePathAnimation().jinit_LinePathAnimation_0();
    this.pointList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }

    jinit_GDPrimitiveDrawingLinesOnly_0(): GDPrimitiveDrawingLinesOnly {
        super.jinit_Animation_0();
        this.jfields_GDPrimitiveDrawingLinesOnly();
        return this;
    }
    

    nextFrame(): void {
    }
    

    clear(): void {
        if (JThrowable.pending !== null) return;
        this.pointList!.clear(); if (JThrowable.pending !== null) return;
    }
    

    addFillColor(basicColor: BasicColor | null): void {
        if (JThrowable.pending !== null) return;
        this.colorAnimation!.setBasicColorP(basicColor); if (JThrowable.pending !== null) return;
    }
    

    addLineV2(x: i32, y: i32, x2: i32, y2: i32, thickness: i32): void {
        if (JThrowable.pending !== null) return;
        this.pointList!.add(this.pointFactory!.createXY(x, y)); if (JThrowable.pending !== null) return;
        this.pointList!.add(this.pointFactory!.createXY(x2, y2)); if (JThrowable.pending !== null) return;
    }
    

    paintXY(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        this.colorAnimation!.paintXY(graphics, x, y); if (JThrowable.pending !== null) return;
        let size: i32 = this.pointList!.size(); if (JThrowable.pending !== null) return;
        let point: GPoint | null = null;
        let nextPoint: GPoint | null = null;
        for (let index: i32 = 1; index < size; index += 2) {
            { const jt = changetype<GPoint | null>(this.pointList!.get(index - 1)); if (JThrowable.pending !== null) return; point = jt; }; if (JThrowable.pending !== null) return;
            { const jt = changetype<GPoint | null>(this.pointList!.get(index)); if (JThrowable.pending !== null) return; nextPoint = jt; }; if (JThrowable.pending !== null) return;
            this.linePathAnimation!.paint(graphics, point, nextPoint, this.NULL_ALLBINARY_LAYER); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paintThreedXYZ(graphics: Graphics | null, x: i32, y: i32, z: i32): void {
    }
}

