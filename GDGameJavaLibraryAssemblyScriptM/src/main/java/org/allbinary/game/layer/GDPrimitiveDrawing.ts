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
// import java.util.ArrayList
// import java.util.Arrays
// import javax.microedition.lcdui.Graphics
// import org.allbinary.animation.Animation
// import org.allbinary.animation.vector.ARectangleFilledAnimation
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.util.CircularIndexUtil

@global export class GDPrimitiveDrawing extends Animation {

    jclassName(): string {
        return "org.allbinary.game.layer.GDPrimitiveDrawing";
    }
    logUtil: LogUtil | null = null;
    animationListArray: StaticArray<BasicArrayList | null> | null = null;
    circularIndexUtil: CircularIndexUtil | null = null;
    colorAnimationInUseList: BasicArrayList | null = null;
    colorAnimationCacheList: BasicArrayList | null = null;
    aRetangleFilledAnimationInUseList: BasicArrayList | null = null;
    aRetangleFilledAnimationCacheList: BasicArrayList | null = null;
    animationList: BasicArrayList | null = null;
    composite: StaticArray<i32> | null = null;
    fill: i32 = 0;
    outline: i32 = 0;
    clearBetweenFrames: bool = false;
    strokes: JArrayList | null = null;
    strokeIndex: i32 = 0;
    nextStroke: i32 = 0;
    absolute: bool = false;
    filled: bool = false;
    fillOpacity: i32 = 0;
    outlineSize: i32 = 0;
    outlineOpacity: i32 = 0;

    jfields_GDPrimitiveDrawing(): void {
    this.logUtil = LogUtil.getInstance();
    this.animationListArray = StaticArray.fromArray<BasicArrayList | null>([new BasicArrayListD().jinit_BasicArrayListD_0(), new BasicArrayListD().jinit_BasicArrayListD_0(), new BasicArrayListD().jinit_BasicArrayListD_0(), new BasicArrayListD().jinit_BasicArrayListD_0(), new BasicArrayListD().jinit_BasicArrayListD_0(), new BasicArrayListD().jinit_BasicArrayListD_0(), new BasicArrayListD().jinit_BasicArrayListD_0(), new BasicArrayListD().jinit_BasicArrayListD_0(), new BasicArrayListD().jinit_BasicArrayListD_0()]);
    this.circularIndexUtil = CircularIndexUtil.createInstance(this.animationListArray!.length);
    this.colorAnimationInUseList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.colorAnimationCacheList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.aRetangleFilledAnimationInUseList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.aRetangleFilledAnimationCacheList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.animationList = JArrays.get(this.animationListArray, this.animationListArray!.length - 1);
    this.composite = new StaticArray<i32>(0);
    this.fill = 0xffffff;
    
    this.clearBetweenFrames = true;
    this.strokes = new JArrayList().jinit_JArrayList_0();
    this.strokeIndex = 0;
    this.nextStroke = 0;
    this.absolute = false;
    this.filled = true;
    this.fillOpacity = 255;
    this.outlineSize = 1;
    this.outlineOpacity = 255;
    }

    jinit_GDPrimitiveDrawing_0(): GDPrimitiveDrawing {
        super.jinit_Animation_0();
        this.jfields_GDPrimitiveDrawing();
        return this;
    }
    

    static over(foreground: i32, background: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        let front: i32 = foreground >>> 24;
        let back: i32 = (background >>> 24) * (255 - front) / 255; if (JThrowable.pending !== null) return 0;
        if (back == 0) {
            return foreground;
        }
        let alpha: i32 = front + back;
        let result: i32 = alpha << 24;
        for (let shift: i32 = 0; shift <= 16; shift += 8) {
            let channel: i32 = jidiv(<i32>(((foreground >> shift & 255) * front + (background >> shift & 255) * back)), <i32>(alpha)); if (JThrowable.pending !== null) return 0;
            result |= channel << shift;
        } if (JThrowable.pending !== null) return 0;
        return result;
    }
    

    paintStrokes(graphics: Graphics | null, list: BasicArrayList | null, start: i32, x: i32, y: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        let end: i32 = start;
        let left: i32 = JInteger.MAX_VALUE;
        let top: i32 = JInteger.MAX_VALUE;
        let right: i32 = JInteger.MIN_VALUE;
        let bottom: i32 = JInteger.MIN_VALUE;
        while ((end < list!.size() && (list!.get(end) instanceof Stroke)) && JThrowable.pending === null) {
            let stroke: Stroke | null = changetype<Stroke | null>(list!.get(end)); if (JThrowable.pending !== null) return 0;
            if (stroke!.rectangle || stroke!.outlineAlpha < 255 || (stroke!.opacity == 255 && this.clearBetweenFrames) || stroke!.thickness > 0 || stroke!.fill < 0) {
                break;
            }
            let radius: i32 = (stroke!.circle ? stroke!.size : (stroke!.size + 1) / 2); if (JThrowable.pending !== null) return 0;
            let bx: i32 = (stroke!.circle ? stroke!.x1 : stroke!.x2);
            let by: i32 = (stroke!.circle ? stroke!.y1 : stroke!.y2);
            { const jt = JMath.min(left, x + JMath.min(stroke!.x1, bx) - radius); if (JThrowable.pending !== null) return 0; left = jt; }; if (JThrowable.pending !== null) return 0;
            { const jt = JMath.max(right, x + JMath.max(stroke!.x1, bx) + radius + 1); if (JThrowable.pending !== null) return 0; right = jt; }; if (JThrowable.pending !== null) return 0;
            { const jt = JMath.min(top, y + JMath.min(stroke!.y1, by) - radius); if (JThrowable.pending !== null) return 0; top = jt; }; if (JThrowable.pending !== null) return 0;
            { const jt = JMath.max(bottom, y + JMath.max(stroke!.y1, by) + radius + 1); if (JThrowable.pending !== null) return 0; bottom = jt; }; if (JThrowable.pending !== null) return 0;
            end++;
        } if (JThrowable.pending !== null) return 0;
        if (end <= start + 1) {
            return start;
        }
        { const jt = JMath.max(left, graphics!.getClipX()); if (JThrowable.pending !== null) return 0; left = jt; }; if (JThrowable.pending !== null) return 0;
        { const jt = JMath.max(top, graphics!.getClipY()); if (JThrowable.pending !== null) return 0; top = jt; }; if (JThrowable.pending !== null) return 0;
        { const jt = JMath.min(right, graphics!.getClipX() + graphics!.getClipWidth()); if (JThrowable.pending !== null) return 0; right = jt; }; if (JThrowable.pending !== null) return 0;
        { const jt = JMath.min(bottom, graphics!.getClipY() + graphics!.getClipHeight()); if (JThrowable.pending !== null) return 0; bottom = jt; }; if (JThrowable.pending !== null) return 0;
        let width: i32 = right - left;
        let height: i32 = bottom - top;
        if (width <= 0 || height <= 0) {
            return end;
        }
        if (this.composite!.length < width * height) {
            this.composite = new StaticArray<i32>(width * height);
        }
        JArrays.fill(this.composite, 0, width * height, 0); if (JThrowable.pending !== null) return 0;
        for (let i: i32 = start; i < end; i++) {
            let stroke: Stroke | null = changetype<Stroke | null>(list!.get(i)); if (JThrowable.pending !== null) return 0;
            stroke!.raster(this.composite, left, top, width, height, x, y); if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        graphics!.drawRGB(this.composite, 0, width, left, top, width, height, true); if (JThrowable.pending !== null) return 0;
        return end;
    }
    

    drawBand(x: StaticArray<i32> | null, upper: StaticArray<i32> | null, lower: StaticArray<i32> | null): void {
        if (JThrowable.pending !== null) return;
        if (x!.length < 2 || x!.length != upper!.length || x!.length != lower!.length) {
            return;
        }
        jnp(JArrays.get(this.animationListArray, this.circularIndexUtil!.getIndex())).add(new Band().jinit_Band_4(x, upper, lower, this)); if (JThrowable.pending !== null) return;
    }
    

    clearShapes(): void {
        if (JThrowable.pending !== null) return;
        jnp(JArrays.get(this.animationListArray, this.circularIndexUtil!.getIndex())).clear(); if (JThrowable.pending !== null) return;
        this.strokeIndex = this.nextStroke;
    }
    

    rectangle(x: i32, y: i32, x2: i32, y2: i32): void {
        if (JThrowable.pending !== null) return;
        this.draw(false, x, y, x2, y2, 1); if (JThrowable.pending !== null) return;
        { const jo = this.strokes!.get(this.strokeIndex - 2); if (JThrowable.pending !== null) return; jnp(jo).rectangle = true; }; if (JThrowable.pending !== null) return;
    }
    

    color(changeFill: bool, value: i32): void {
        if (JThrowable.pending !== null) return;
        if (changeFill) {
            this.fill = value;
        } else {
            this.outline = value;
        }
    }
    

    draw(circle: bool, x: i32, y: i32, endX: i32, endY: i32, size: i32): void {
        if (JThrowable.pending !== null) return;
        while ((this.strokes!.size() <= this.strokeIndex) && JThrowable.pending === null) {
            this.strokes!.add1(new Stroke().jinit_Stroke_0()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let stroke: Stroke | null = changetype<Stroke | null>(this.strokes!.get(this.strokeIndex)); if (JThrowable.pending !== null) return;
        this.strokeIndex += 2;
        stroke!.circle = circle;
        stroke!.rectangle = false;
        stroke!.outlineAlpha = this.outlineOpacity;
        stroke!.x1 = x;
        stroke!.y1 = y;
        stroke!.x2 = endX;
        stroke!.y2 = endY;
        { const jo = stroke; const jt = JMath.max(1, size); if (JThrowable.pending !== null) return; jo!.size = jt; }; if (JThrowable.pending !== null) return;
        stroke!.fill = (this.filled ? this.fill : -1);
        stroke!.opacity = this.fillOpacity;
        stroke!.outline = this.outline;
        stroke!.thickness = this.outlineSize;
        jnp(JArrays.get(this.animationListArray, this.circularIndexUtil!.getIndex())).add(stroke); if (JThrowable.pending !== null) return;
    }
    

    nextFrame(): void {
        if (JThrowable.pending !== null) return;
        if (!this.clearBetweenFrames) {
            { const jt = JArrays.get(this.animationListArray, this.circularIndexUtil!.getIndex()); if (JThrowable.pending !== null) return; this.animationList = jt; }; if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.nextStroke ^= 1;
        this.strokeIndex = this.nextStroke;
        { const jt = JArrays.get(this.animationListArray, this.circularIndexUtil!.getIndex()); if (JThrowable.pending !== null) return; this.animationList = jt; }; if (JThrowable.pending !== null) return;
        this.circularIndexUtil!.next(); if (JThrowable.pending !== null) return;
        jnp(JArrays.get(this.animationListArray, this.circularIndexUtil!.getIndex())).clear(); if (JThrowable.pending !== null) return;
        this.colorAnimationCacheList!.addAllList(this.colorAnimationInUseList); if (JThrowable.pending !== null) return;
        this.colorAnimationInUseList!.clear(); if (JThrowable.pending !== null) return;
        this.aRetangleFilledAnimationCacheList!.addAllList(this.aRetangleFilledAnimationInUseList); if (JThrowable.pending !== null) return;
        this.aRetangleFilledAnimationInUseList!.clear(); if (JThrowable.pending !== null) return;
    }
    

    addFillColor(basicColor: BasicColor | null): void {
        if (JThrowable.pending !== null) return;
        if (this.colorAnimationCacheList!.size() == 0) { if (JThrowable.pending !== null) return;
            let colorAnimation: Animation | null = new Animation().jinit_Animation_0(); if (JThrowable.pending !== null) return;
            colorAnimation!.setBasicColorP(basicColor); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.animationListArray, this.circularIndexUtil!.getIndex())).add(colorAnimation); if (JThrowable.pending !== null) return;
            this.colorAnimationInUseList!.add(colorAnimation); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            let colorAnimation: Animation | null = changetype<Animation | null>(this.colorAnimationCacheList!.removeAt(this.colorAnimationCacheList!.size() - 1)); if (JThrowable.pending !== null) return;
            colorAnimation!.setBasicColorP(basicColor); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.animationListArray, this.circularIndexUtil!.getIndex())).add(colorAnimation); if (JThrowable.pending !== null) return;
            this.colorAnimationInUseList!.add(colorAnimation); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    addFillRectangle(x: i32, y: i32, x2: i32, y2: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.aRetangleFilledAnimationCacheList!.size() == 0) { if (JThrowable.pending !== null) return;
            let rectangleFilledAnimation: ARectangleFilledAnimation | null = new ARectangleFilledAnimation().jinit_ARectangleFilledAnimation_0(); if (JThrowable.pending !== null) return;
            rectangleFilledAnimation!.x = x;
            rectangleFilledAnimation!.y = y;
            rectangleFilledAnimation!.setWidth(x2 - x); if (JThrowable.pending !== null) return;
            rectangleFilledAnimation!.setHeight(y2 - y); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.animationListArray, this.circularIndexUtil!.getIndex())).add(rectangleFilledAnimation); if (JThrowable.pending !== null) return;
            this.aRetangleFilledAnimationInUseList!.add(rectangleFilledAnimation); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            let rectangleFilledAnimation: ARectangleFilledAnimation | null = changetype<ARectangleFilledAnimation | null>(this.aRetangleFilledAnimationCacheList!.removeAt(this.aRetangleFilledAnimationCacheList!.size() - 1)); if (JThrowable.pending !== null) return;
            rectangleFilledAnimation!.x = x;
            rectangleFilledAnimation!.y = y;
            rectangleFilledAnimation!.setWidth(x2 - x); if (JThrowable.pending !== null) return;
            rectangleFilledAnimation!.setHeight(y2 - y); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.animationListArray, this.circularIndexUtil!.getIndex())).add(rectangleFilledAnimation); if (JThrowable.pending !== null) return;
            this.aRetangleFilledAnimationInUseList!.add(rectangleFilledAnimation); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paintXY(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let animationList: BasicArrayList | null = this.animationList;
        let size: i32 = animationList!.size(); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < size; index++) {
            if ((animationList!.get(index) instanceof Stroke)) { if (JThrowable.pending !== null) return;
                let end: i32 = this.paintStrokes(graphics, animationList, index, x, y); if (JThrowable.pending !== null) return;
                if (end > index) {
                    index = end - 1;
                    continue;
                }
            } if (JThrowable.pending !== null) return;
            jnp((changetype<Animation | null>(animationList!.get(index)))).paintXY(graphics, x, y); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paintThreedXYZ(graphics: Graphics | null, x: i32, y: i32, z: i32): void {
        if (JThrowable.pending !== null) return;
        let animationList: BasicArrayList | null = this.animationList;
        let size: i32 = animationList!.size(); if (JThrowable.pending !== null) return;
        let animation: Animation | null = null;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = changetype<Animation | null>(animationList!.get(index)); if (JThrowable.pending !== null) return; animation = jt; }; if (JThrowable.pending !== null) return;
            animation!.paintThreedXYZ(graphics, x, y, z); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

@global export class Stroke extends Animation {

    jclassName(): string {
        return "org.allbinary.game.layer.Stroke";
    }
    x1: i32 = 0;
    y1: i32 = 0;
    x2: i32 = 0;
    y2: i32 = 0;
    size: i32 = 0;
    fill: i32 = 0;
    outline: i32 = 0;
    thickness: i32 = 0;
    opacity: i32 = 0;
    circle: bool = false;
    rectangle: bool = false;
    outlineAlpha: i32 = 0;
    pixels: StaticArray<i32> | null = null;

    jfields_Stroke(): void {
        this.x1 = 0;
        this.y1 = 0;
        this.x2 = 0;
        this.y2 = 0;
        this.size = 0;
        
        
        
        this.opacity = 0;
        this.circle = false;
        this.rectangle = false;
        this.outlineAlpha = 0;
        this.pixels = new StaticArray<i32>(0);
    }

    jinit_Stroke_0(): Stroke {
        super.jinit_Animation_0();
        this.jfields_Stroke();
        return this;
    }
        

        paintWithOutline(graphics: Graphics | null, ax: i32, ay: i32, bx: i32, by: i32): void {
            if (JThrowable.pending !== null) return;
            let sizeRadius: f64 = (this.rectangle ? 0 : ((this.circle ? this.size : (<f64>(this.size)) * 0.5)));
            let extent: i32 = JMath.toInt(JMath.ceil(sizeRadius)) + this.thickness; if (JThrowable.pending !== null) return;
            let minX: i32 = JMath.min(ax, bx); if (JThrowable.pending !== null) return;
            let minY: i32 = JMath.min(ay, by); if (JThrowable.pending !== null) return;
            let maxX: i32 = JMath.max(ax, bx); if (JThrowable.pending !== null) return;
            let maxY: i32 = JMath.max(ay, by); if (JThrowable.pending !== null) return;
            let left: i32 = JMath.max(graphics!.getClipX(), minX - extent); if (JThrowable.pending !== null) return;
            let top: i32 = JMath.max(graphics!.getClipY(), minY - extent); if (JThrowable.pending !== null) return;
            let right: i32 = JMath.min(graphics!.getClipX() + graphics!.getClipWidth(), maxX + extent + 1); if (JThrowable.pending !== null) return;
            let bottom: i32 = JMath.min(graphics!.getClipY() + graphics!.getClipHeight(), maxY + extent + 1); if (JThrowable.pending !== null) return;
            let width: i32 = right - left;
            let height: i32 = bottom - top;
            if (width <= 0 || height <= 0) {
                return;
            }
            if (this.pixels!.length < width * height) {
                this.pixels = new StaticArray<i32>(width * height);
            }
            let inside: i32 = (this.fill < 0 ? 0 : (this.opacity << 24) | (this.fill & 0xffffff));
            let outside: i32 = (this.outline < 0 ? 0 : (this.outlineAlpha << 24) | (this.outline & 0xffffff));
            let dx: f64 = (<f64>(bx - ax));
            let dy: f64 = (<f64>(by - ay));
            let length: f64 = dx * dx + dy * dy;
            let edge: f64 = sizeRadius + (<f64>(this.thickness));
            let index: i32 = 0;
            for (let row: i32 = top; row < bottom; row++) {
                for (let col: i32 = left; col < right; col++) {
                    if (this.rectangle) {
                        let distance: i32 = JMath.max(JMath.max(minX - col, col - maxX + 1), JMath.max(minY - row, row - maxY + 1)); if (JThrowable.pending !== null) return;
                        JArrays.put(this.pixels, index++, (distance <= 0 ? inside : (distance <= this.thickness ? outside : 0))); if (JThrowable.pending !== null) return;
                    } else {
                        let s: f64 = (length == 0.0 ? 0 : JMath.min(1, JMath.max(0, ((<f64>((col - ax))) * dx + (<f64>((row - ay))) * dy) / length))); if (JThrowable.pending !== null) return;
                        let x: f64 = (<f64>(col - ax)) - s * dx;
                        let y: f64 = (<f64>(row - ay)) - s * dy;
                        let square: f64 = x * x + y * y;
                        JArrays.put(this.pixels, index++, (square <= sizeRadius * sizeRadius ? inside : (square <= edge * edge ? outside : 0))); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            graphics!.drawRGB(this.pixels, 0, width, left, top, width, height, true); if (JThrowable.pending !== null) return;
        }
        

        paintFill(graphics: Graphics | null, ax: i32, ay: i32, bx: i32, by: i32): void {
            if (JThrowable.pending !== null) return;
            if (this.opacity == 0 || this.fill < 0) {
                return;
            }
            let radius: i32 = (this.circle ? this.size : (this.size + 1) / 2); if (JThrowable.pending !== null) return;
            let left: i32 = JMath.max(graphics!.getClipX(), JMath.min(ax, bx) - radius); if (JThrowable.pending !== null) return;
            let top: i32 = JMath.max(graphics!.getClipY(), JMath.min(ay, by) - radius); if (JThrowable.pending !== null) return;
            let right: i32 = JMath.min(graphics!.getClipX() + graphics!.getClipWidth(), JMath.max(ax, bx) + radius + 1); if (JThrowable.pending !== null) return;
            let bottom: i32 = JMath.min(graphics!.getClipY() + graphics!.getClipHeight(), JMath.max(ay, by) + radius + 1); if (JThrowable.pending !== null) return;
            let width: i32 = right - left;
            let height: i32 = bottom - top;
            if (width <= 0 || height <= 0) {
                return;
            }
            if (this.pixels!.length < width * height) {
                this.pixels = new StaticArray<i32>(width * height);
            }
            JArrays.fill(this.pixels, 0, width * height, 0); if (JThrowable.pending !== null) return;
            this.raster(this.pixels, left, top, width, height, ax - this.x1, ay - this.y1); if (JThrowable.pending !== null) return;
            graphics!.drawRGB(this.pixels, 0, width, left, top, width, height, true); if (JThrowable.pending !== null) return;
        }
        

        raster(buffer: StaticArray<i32> | null, minX: i32, minY: i32, width: i32, height: i32, originX: i32, originY: i32): void {
            if (JThrowable.pending !== null) return;
            if (this.opacity == 0 || this.fill < 0) {
                return;
            }
            let ax: i32 = originX + this.x1;
            let ay: i32 = originY + this.y1;
            let bx: i32 = (this.circle ? ax : originX + this.x2);
            let by: i32 = (this.circle ? ay : originY + this.y2);
            let radius: i32 = (this.circle ? this.size : (this.size + 1) / 2); if (JThrowable.pending !== null) return;
            let left: i32 = JMath.max(minX, JMath.min(ax, bx) - radius); if (JThrowable.pending !== null) return;
            let top: i32 = JMath.max(minY, JMath.min(ay, by) - radius); if (JThrowable.pending !== null) return;
            let right: i32 = JMath.min(minX + width, JMath.max(ax, bx) + radius + 1); if (JThrowable.pending !== null) return;
            let bottom: i32 = JMath.min(minY + height, JMath.max(ay, by) + radius + 1); if (JThrowable.pending !== null) return;
            let color: i32 = (this.opacity << 24) | (this.fill & 0xffffff);
            let dx: f64 = (<f64>(bx - ax));
            let dy: f64 = (<f64>(by - ay));
            let length: f64 = dx * dx + dy * dy;
            let extent: f64 = (this.circle ? this.size : (<f64>(this.size)) * 0.5);
            for (let row: i32 = top; row < bottom; row++) {
                let index: i32 = (row - minY) * width + left - minX;
                for (let col: i32 = left; col < right; col++) {
                    let t: f64 = (length == 0.0 ? 0 : JMath.max(0, JMath.min(1, ((<f64>((col - ax))) * dx + (<f64>((row - ay))) * dy) / length))); if (JThrowable.pending !== null) return;
                    let x: f64 = (<f64>(col - ax)) - t * dx;
                    let y: f64 = (<f64>(row - ay)) - t * dy;
                    if (x * x + y * y <= extent * extent) {
                        JArrays.put(buffer, index, GDPrimitiveDrawing.over(color, JArrays.get(buffer, index))); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    index++;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
        

        paintXY(graphics: Graphics | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let ax: i32 = x + this.x1;
            let ay: i32 = y + this.y1;
            if (this.rectangle || this.outlineAlpha < 255) {
                this.paintWithOutline(graphics, ax, ay, (this.circle ? ax : x + this.x2), (this.circle ? ay : y + this.y2)); if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            if (this.opacity < 255) {
                this.paintFill(graphics, ax, ay, (this.circle ? ax : x + this.x2), (this.circle ? ay : y + this.y2)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (this.circle) {
                if (this.fill >= 0 && this.opacity == 255) {
                    graphics!.setColor((<i32><u32>0xff000000) | this.fill); if (JThrowable.pending !== null) return;
                    graphics!.fillArc(ax - this.size, ay - this.size, 2 * this.size, 2 * this.size, 0, 360); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                if (this.outline >= 0) {
                    graphics!.setColor((<i32><u32>0xff000000) | this.outline); if (JThrowable.pending !== null) return;
                    for (let i: i32 = 0; i < this.thickness; i++) {
                        let radius: i32 = this.size + i;
                        graphics!.drawArc(ax - radius, ay - radius, 2 * radius, 2 * radius, 0, 360); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            let bx: i32 = x + this.x2;
            let by: i32 = y + this.y2;
            let horizontal: bool = JMath.abs(bx - ax) >= JMath.abs(by - ay); if (JThrowable.pending !== null) return;
            let first: i32 = -(this.size / 2); if (JThrowable.pending !== null) return;
            for (let index: i32 = -this.thickness; index < this.size + this.thickness; index++) {
                if (index >= 0 && index < this.size && this.opacity < 255) {
                    continue;
                }
                let color: i32 = (index < 0 || index >= this.size ? this.outline : this.fill);
                if (color < 0) {
                    continue;
                }
                graphics!.setColor((<i32><u32>0xff000000) | color); if (JThrowable.pending !== null) return;
                let dx: i32 = (horizontal ? 0 : first + index);
                let dy: i32 = (horizontal ? first + index : 0);
                graphics!.drawLine(ax + dx, ay + dy, bx + dx, by + dy); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
}

// A filled strip between two sampled curves sharing ascending horizontal coordinates. 
@global export class Band extends Animation {

    jclassName(): string {
        return "org.allbinary.game.layer.Band";
    }
    x: StaticArray<i32> | null = null;
    upper: StaticArray<i32> | null = null;
    lower: StaticArray<i32> | null = null;
    fill: i32 = 0;
    outline: i32 = 0;
    thickness: i32 = 0;

    jfields_Band(): void {
        
        
        
        
        
        
    }
        

        jinit_Band_4(x: StaticArray<i32> | null, upper: StaticArray<i32> | null, lower: StaticArray<i32> | null, painter: GDPrimitiveDrawing | null): Band {
            if (JThrowable.pending !== null) return this;
            super.jinit_Animation_0();
            this.jfields_Band();
            this.x = x;
            this.upper = upper;
            this.lower = lower;
            this.fill = (painter!.filled && painter!.fillOpacity > 0 ? painter!.fill : -1);
            this.outline = (painter!.outlineOpacity > 0 ? painter!.outline : -1);
            this.thickness = painter!.outlineSize;
            return this;
        }
        

        paintXY(graphics: Graphics | null, left: i32, top: i32): void {
            if (JThrowable.pending !== null) return;
            if (this.fill >= 0) {
                graphics!.setColor((<i32><u32>0xff000000) | this.fill); if (JThrowable.pending !== null) return;
                let min_: i32 = graphics!.getClipX() - left; if (JThrowable.pending !== null) return;
                let max_: i32 = min_ + graphics!.getClipWidth(); if (JThrowable.pending !== null) return;
                for (let i: i32 = 1; i < this.x!.length; i++) {
                    let start: i32 = JArrays.get(this.x, i - 1); if (JThrowable.pending !== null) return;
                    let width: i32 = JArrays.get(this.x, i) - start; if (JThrowable.pending !== null) return;
                    let end: i32 = JMath.min(max_, JArrays.get(this.x, i)); if (JThrowable.pending !== null) return;
                    for (let column: i32 = JMath.max(min_, start); (column < end) && JThrowable.pending === null; column++) {
                        let fraction: f64 = (<f64>((column - start))) / (<f64>(width)); if (JThrowable.pending !== null) return;
                        let a: i32 = JArrays.get(this.upper, i - 1) + (<i32>(JMath.round(fraction * (<f64>((JArrays.get(this.upper, i) - JArrays.get(this.upper, i - 1))))))); if (JThrowable.pending !== null) return;
                        let b: i32 = JArrays.get(this.lower, i - 1) + (<i32>(JMath.round(fraction * (<f64>((JArrays.get(this.lower, i) - JArrays.get(this.lower, i - 1))))))); if (JThrowable.pending !== null) return;
                        graphics!.drawLine(left + column, top + a, left + column, top + b); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (this.outline < 0) {
                return;
            }
            graphics!.setColor((<i32><u32>0xff000000) | this.outline); if (JThrowable.pending !== null) return;
            for (let offset: i32 = 0; offset < this.thickness; offset++) {
                for (let i: i32 = 1; i < this.x!.length; i++) {
                    graphics!.drawLine(left + JArrays.get(this.x, i - 1), top + JArrays.get(this.upper, i - 1) - offset, left + JArrays.get(this.x, i), top + JArrays.get(this.upper, i) - offset); if (JThrowable.pending !== null) return;
                    graphics!.drawLine(left + JArrays.get(this.x, i - 1), top + JArrays.get(this.lower, i - 1) + offset, left + JArrays.get(this.x, i), top + JArrays.get(this.lower, i) + offset); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                let last: i32 = this.x!.length - 1;
                graphics!.drawLine(left + JArrays.get(this.x, last) + offset, top + JArrays.get(this.upper, last), left + JArrays.get(this.x, last) + offset, top + JArrays.get(this.lower, last)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
}

