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
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/animation/AnimationBehavior.dart';
import 'package:allbinary/org/allbinary/animation/IndexedAnimation.dart';
import 'package:allbinary/org/allbinary/animation/text/CustomTextAnimation.dart';
import 'package:allbinary/org/allbinary/game/layer/SWTUtil.dart';
import 'package:allbinary/org/allbinary/logic/math/PrimitiveIntUtil.dart';

//Similar to ScollBar
class SliderAnimation extends IndexedAnimation {
    late List<IndexedAnimation?> animationInterfaceArray;
    int width = 0;
    int height = 0;
    int dx = 0;
    int value = 0;
    bool hasFocus = false;

    // Java field initializers run after the base constructor
    void initFieldsSliderAnimation() {
    
    
    
    
    this.value = 0;
    this.hasFocus = false;
    }
    

    SliderAnimation(List<IndexedAnimation?> animationInterfaceArray, int width, int height, dynamic animationBehavior) : super(animationBehavior) {
        this.initFieldsSliderAnimation();
        
        this.animationInterfaceArray = animationInterfaceArray;
        this.dx = this.animationInterfaceArray[3]!.getDx();
        this.width = width;
        this.height = height;
        final Animation animation = this.animationInterfaceArray[4]!;
        if (SWTUtil.isSWT) {
            final int h = this.dxhack();
            animation.setDy(jint(-h) ~/ 3 * 2);
        } else {
            final int h = this.dxhack();
            animation.setDy(jint(-h + (h ~/ 10)));
        }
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
            final int newDx = jint(this.dx + (jint(value * this.width) ~/ 100));
            this.animationInterfaceArray[3]!.setDx(newDx);
            final CustomTextAnimation customTextAnimation = (((this.animationInterfaceArray[4] as dynamic) as CustomTextAnimation));
            customTextAnimation.setText(jstr(this.value));
            customTextAnimation.setDx(jint(newDx + ((this.getThumbWidth() ~/ 2) as int) - ((customTextAnimation.getWidth() ~/ 2) as int)));
        }
    }
    

    void setValue2(int thumbX) {
        int usedThumbX = thumbX;
        final int maxX = this.width;
        if (thumbX >= this.dx && thumbX < jint(this.dx + this.width)) {
        } else if (thumbX < 0) {
            usedThumbX = 0;
        } else if (thumbX > maxX) {
            usedThumbX = maxX;
        }
        int value = jint((jint(100 * usedThumbX) ~/ this.width));
        if (value > 100) {
            value = 100;
        }
        this.setValue(value);
    }
    

    int getThumbDx() {
        return this.animationInterfaceArray[3]!.getDx();
    }
    

    int getThumbWidth() {
        return this.animationInterfaceArray[3]!.getWidth();
    }
    

    int getValue() {
        return this.value;
    }
    

    void setFocus(bool hasFocus) {
        this.hasFocus = hasFocus;
    }
}

