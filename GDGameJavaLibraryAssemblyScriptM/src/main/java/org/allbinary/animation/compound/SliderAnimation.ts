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
// import javax.microedition.lcdui.Graphics
// import org.allbinary.J2MEUtil
// import org.allbinary.animation.Animation
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.IndexedAnimation
// import org.allbinary.animation.text.CustomTextAnimation
// import org.allbinary.game.layer.SWTUtil
// import org.allbinary.logic.math.PrimitiveIntUtil

//Similar to ScollBar
@global export class SliderAnimation extends IndexedAnimation {

    jclassName(): string {
        return "org.allbinary.animation.compound.SliderAnimation";
    }
    animationInterfaceArray: StaticArray<IndexedAnimation | null> | null = null;
    width: i32 = 0;
    height: i32 = 0;
    dx: i32 = 0;
    value: i32 = 0;
    hasFocus: bool = false;

    jfields_SliderAnimation(): void {
    
    
    
    
    this.value = 0;
    this.hasFocus = false;
    }
    

    jinit_SliderAnimation_4(animationInterfaceArray: StaticArray<IndexedAnimation | null> | null, width: i32, height: i32, animationBehavior: AnimationBehavior | null): SliderAnimation {
        if (JThrowable.pending !== null) return this;
        super.jinit_IndexedAnimation_1(animationBehavior);
        this.jfields_SliderAnimation();
        this.animationInterfaceArray = animationInterfaceArray;
        { const jt = jnp(JArrays.get(this.animationInterfaceArray, 3)).getDx(); if (JThrowable.pending !== null) return this; this.dx = jt; }; if (JThrowable.pending !== null) return this;
        this.width = width;
        this.height = height;
        let animation: Animation | null = JArrays.get(this.animationInterfaceArray, 4); if (JThrowable.pending !== null) return this;
        if (SWTUtil.isSWT) {
            let h: i32 = this.dxhack(); if (JThrowable.pending !== null) return this;
            animation!.setDy(-h / 3 * 2); if (JThrowable.pending !== null) return this;
        } else {
            let h: i32 = this.dxhack(); if (JThrowable.pending !== null) return this;
            animation!.setDy(-h + (h / 10)); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
    

    dxhack(): i32 {
        if (JThrowable.pending !== null) return 0;
        if (J2MEUtil.isHTML()) { if (JThrowable.pending !== null) return 0;
            return this.height * 2 / 3;
        } else { if (JThrowable.pending !== null) return 0;
            return this.height;
        } if (JThrowable.pending !== null) return 0;
        return 0;
    }
    

    setFrame(frameIndex: i32): void {
        if (JThrowable.pending !== null) return;
        for (let index: i32 = this.animationInterfaceArray!.length; --index >= 0; ) {
            jnp(JArrays.get(this.animationInterfaceArray, index)).setFrame(frameIndex); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    getFrame(): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.animationInterfaceArray, 0)).getFrame();
    }
    

    getSize(): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.animationInterfaceArray, 0)).getSize();
    }
    

    previousFrame(): void {
        if (JThrowable.pending !== null) return;
        for (let index: i32 = this.animationInterfaceArray!.length; --index >= 0; ) {
            jnp(JArrays.get(this.animationInterfaceArray, index)).previousFrame(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    setSequence(sequence: StaticArray<i32> | null): void {
    }
    

    getSequence(): StaticArray<i32> | null {
        if (JThrowable.pending !== null) return null;
        return PrimitiveIntUtil.getArrayInstance();
    }
    

    nextFrame(): void {
        if (JThrowable.pending !== null) return;
        for (let index: i32 = this.animationInterfaceArray!.length; --index >= 0; ) {
            jnp(JArrays.get(this.animationInterfaceArray, index)).nextFrame(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paintXY(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let size: i32 = this.animationInterfaceArray!.length;
        for (let index: i32 = 0; index < size; index++) {
            jnp(JArrays.get(this.animationInterfaceArray, index)).paintXY(graphics, x, y); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paintThreedXYZ(graphics: Graphics | null, x: i32, y: i32, z: i32): void {
        if (JThrowable.pending !== null) return;
        let size: i32 = this.animationInterfaceArray!.length;
        for (let index: i32 = 0; index < size; index++) {
            jnp(JArrays.get(this.animationInterfaceArray, index)).paintThreedXYZ(graphics, x, y, z); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    getAnimationInterfaceArray(): StaticArray<IndexedAnimation | null> | null {
        return this.animationInterfaceArray;
    }
    

    setAnimationInterfaceArray(animationInterfaceArray: StaticArray<IndexedAnimation | null> | null): void {
        if (JThrowable.pending !== null) return;
        this.animationInterfaceArray = animationInterfaceArray;
    }
    

    setValue(value: i32): void {
        if (JThrowable.pending !== null) return;
        if (value >= 0 && value < 101) {
            this.value = value;
            let newDx: i32 = this.dx + (value * this.width / 100); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.animationInterfaceArray, 3)).setDx(newDx); if (JThrowable.pending !== null) return;
            let customTextAnimation: CustomTextAnimation | null = (changetype<CustomTextAnimation | null>(JArrays.get(this.animationInterfaceArray, 4))); if (JThrowable.pending !== null) return;
            customTextAnimation!.setText(JInteger.toString1(this.value)); if (JThrowable.pending !== null) return;
            customTextAnimation!.setDx(newDx + (this.getThumbWidth() / 2) - (customTextAnimation!.getWidth() / 2)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    setValue2(thumbX: i32): void {
        if (JThrowable.pending !== null) return;
        let usedThumbX: i32 = thumbX;
        let maxX: i32 = this.width;
        if (thumbX >= this.dx && thumbX < this.dx + this.width) {
        } else if (thumbX < 0) {
            usedThumbX = 0;
        } else if (thumbX > maxX) {
            usedThumbX = maxX;
        }
        let value: i32 = (jidiv(<i32>(100 * usedThumbX), <i32>(this.width))); if (JThrowable.pending !== null) return;
        if (value > 100) {
            value = 100;
        }
        this.setValue(value); if (JThrowable.pending !== null) return;
    }
    

    getThumbDx(): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.animationInterfaceArray, 3)).getDx();
    }
    

    getThumbWidth(): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(JArrays.get(this.animationInterfaceArray, 3)).getWidth();
    }
    

    getValue(): i32 {
        return this.value;
    }
    

    setFocus(hasFocus: bool): void {
        if (JThrowable.pending !== null) return;
        this.hasFocus = hasFocus;
    }
}

