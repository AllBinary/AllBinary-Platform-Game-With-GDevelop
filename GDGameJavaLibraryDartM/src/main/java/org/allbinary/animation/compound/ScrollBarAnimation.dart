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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.animation.compound

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/J2MEUtil.dart';
import 'package:allbinary/org/allbinary/animation/AnimationBehavior.dart';
import 'package:allbinary/org/allbinary/animation/IndexedAnimation.dart';
import 'package:allbinary/org/allbinary/logic/math/PrimitiveIntUtil.dart';

//Similar to Slider
class ScrollBarAnimation extends IndexedAnimation {
    late List<IndexedAnimation?> animationInterfaceArray;
    int width = 0;
    int height = 0;
    int dy = 0;
    int value = 0;
    bool hasFocus = false;

    // Java field initializers run after the base constructor
    void initFieldsScrollBarAnimation() {
    
    
    
    
    this.value = 0;
    this.hasFocus = false;
    }
    

    ScrollBarAnimation(List<IndexedAnimation?> animationInterfaceArray, int width, int height, dynamic animationBehavior) : super(animationBehavior) {
        this.initFieldsScrollBarAnimation();
        
        this.animationInterfaceArray = animationInterfaceArray;
        this.dy = this.animationInterfaceArray[3]!.getDy();
        this.width = width;
        this.height = height;
    }
    

    int dxhack() {
        if (J2MEUtil.isHTML()) {
            return jint(this.height * 2) ~/ 3;
        } else {
            return this.height;
        }
    }
    

    @override
    void setFrame(int frameIndex) {
        for (int index = this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index]!.setFrame(frameIndex);
        }
    }
    

    @override
    int getFrame() {
        return this.animationInterfaceArray[0]!.getFrame();
    }
    

    @override
    int getSize() {
        return this.animationInterfaceArray[0]!.getSize();
    }
    

    @override
    void previousFrame() {
        for (int index = this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index]!.previousFrame();
        }
    }
    

    @override
    void setSequence(covariant List<int> sequence) {
    }
    

    @override
    List<int> getSequence() {
        return PrimitiveIntUtil.getArrayInstance();
    }
    

    @override
    void nextFrame() {
        for (int index = this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index]!.nextFrame();
        }
    }
    

    @override
    void paintXY(dynamic graphics, int x, int y) {
        int size = this.animationInterfaceArray.length;
        for (int index = 0; index < size; index++) {
            this.animationInterfaceArray[index]!.paintXY(graphics, x, y);
        }
    }
    

    @override
    void paintThreedXYZ(covariant Graphics graphics, int x, int y, int z) {
        int size = this.animationInterfaceArray.length;
        for (int index = 0; index < size; index++) {
            this.animationInterfaceArray[index]!.paintThreedXYZ(graphics, x, y, z);
        }
    }
    

    List<IndexedAnimation?> getAnimationInterfaceArray() {
        return this.animationInterfaceArray;
    }
    

    void setAnimationInterfaceArray(List<IndexedAnimation?> animationInterfaceArray) {
        this.animationInterfaceArray = animationInterfaceArray;
    }
    

    void setValue(int value) {
        if (value >= 0 && value < 101) {
            this.value = value;
            final int newDy = jint(this.dy + (jint(value * this.height) ~/ 100));
            this.animationInterfaceArray[3]!.setDy(newDy);
        }
    }
    

    void setValue2(int thumbY) {
        int usedThumbX = thumbY;
        final int maxY = this.height;
        if (thumbY >= this.dy && thumbY < jint(this.dy + this.height)) {
        } else if (thumbY < 0) {
            usedThumbX = 0;
        } else if (thumbY > maxY) {
            usedThumbX = maxY;
        }
        int value = jint((jint(100 * usedThumbX) ~/ this.height));
        if (value > 100) {
            value = 100;
        }
        this.setValue(value);
    }
    

    int getThumbDy() {
        return this.animationInterfaceArray[3]!.getDy();
    }
    

    int getThumbHeight() {
        return this.animationInterfaceArray[3]!.getHeight();
    }
    

    int getValue() {
        return this.value;
    }
    

    void setFocus(bool hasFocus) {
        this.hasFocus = hasFocus;
    }
}

