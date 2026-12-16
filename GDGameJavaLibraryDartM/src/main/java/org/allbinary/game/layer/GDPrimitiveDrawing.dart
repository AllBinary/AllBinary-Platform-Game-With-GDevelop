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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/animation/vector/ARectangleFilledAnimation.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/util/CircularIndexUtil.dart';

class GDPrimitiveDrawing extends Animation {
    late LogUtil logUtil;
    late List<BasicArrayList?> animationListArray;
    late CircularIndexUtil circularIndexUtil;
    late BasicArrayList colorAnimationInUseList;
    late BasicArrayList colorAnimationCacheList;
    late BasicArrayList aRetangleFilledAnimationInUseList;
    late BasicArrayList aRetangleFilledAnimationCacheList;
    late BasicArrayList animationList;

    // Java field initializers run after the base constructor
    void initFieldsGDPrimitiveDrawing() {
    this.logUtil = LogUtil.getInstance();
    this.animationListArray = <BasicArrayList?>[BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD()];
    this.circularIndexUtil = CircularIndexUtil.createInstance(this.animationListArray.length);
    this.colorAnimationInUseList = BasicArrayListD();
    this.colorAnimationCacheList = BasicArrayListD();
    this.aRetangleFilledAnimationInUseList = BasicArrayListD();
    this.aRetangleFilledAnimationCacheList = BasicArrayListD();
    this.animationList = this.animationListArray[this.animationListArray.length - 1]!;
    }

    GDPrimitiveDrawing() {
        this.initFieldsGDPrimitiveDrawing();
    }
    

    @override
    void nextFrame() {
        this.animationList = this.animationListArray[this.circularIndexUtil.getIndex()]!;
        this.circularIndexUtil.next();
        this.animationListArray[this.circularIndexUtil.getIndex()]!.clear();
        this.colorAnimationCacheList.addAllList(this.colorAnimationInUseList);
        this.colorAnimationInUseList.clear();
        this.aRetangleFilledAnimationCacheList.addAllList(this.aRetangleFilledAnimationInUseList);
        this.aRetangleFilledAnimationInUseList.clear();
    }
    

    void addFillColor(BasicColor basicColor) {
        if (this.colorAnimationCacheList.size() == 0) {
            final Animation colorAnimation = Animation();
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()]!.add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        } else {
            final Animation colorAnimation = jJavaCast<Animation>(this.colorAnimationCacheList.removeAt((this.colorAnimationCacheList.size() - 1).toInt()));
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()]!.add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        }
    }
    

    void addFillRectangle(int x, int y, int x2, int y2) {
        if (this.aRetangleFilledAnimationCacheList.size() == 0) {
            final ARectangleFilledAnimation rectangleFilledAnimation = ARectangleFilledAnimation();
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth(x2 - x);
            rectangleFilledAnimation.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil.getIndex()]!.add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        } else {
            final ARectangleFilledAnimation rectangleFilledAnimation = jJavaCast<ARectangleFilledAnimation>(this.aRetangleFilledAnimationCacheList.removeAt((this.aRetangleFilledAnimationCacheList.size() - 1).toInt()));
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth(x2 - x);
            rectangleFilledAnimation.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil.getIndex()]!.add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        }
    }
    

    @override
    void paintXY(dynamic graphics, int x, int y) {
        final BasicArrayList animationList = this.animationList;
        final int size = animationList.size();
        for (int index = 0; index < size; index++) {
            (jJavaCast<Animation>(animationList.get(index))).paintXY(graphics, x, y);
        }
    }
    

    @override
    void paintThreedXYZ(covariant Graphics graphics, int x, int y, int z) {
        final BasicArrayList animationList = this.animationList;
        final int size = animationList.size();
        late Animation animation;
        for (int index = 0; index < size; index++) {
            animation = jJavaCast<Animation>(animationList.get(index));
            animation.paintThreedXYZ(graphics, x, y, z);
        }
    }
}

