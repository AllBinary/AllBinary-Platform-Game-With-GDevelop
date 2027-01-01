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

class GDRectOnlyPrimitiveDrawing extends Animation {
    late LogUtil logUtil;
    late ARectangleFilledAnimation rectangleFilledAnimation;
    int x = 0;
    int y = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDRectOnlyPrimitiveDrawing() {
    this.logUtil = LogUtil.getInstance();
    this.rectangleFilledAnimation = ARectangleFilledAnimation();
    this.x = 0;
    this.y = 0;
    }

    GDRectOnlyPrimitiveDrawing() {
        this.initFieldsGDRectOnlyPrimitiveDrawing();
    }
    

    @override
    void nextFrame() {
    }
    

    void addFillColor(BasicColor basicColor) {
        this.rectangleFilledAnimation.setBasicColorP(basicColor);
    }
    

    void addFillRectangle(int x, int y, int x2, int y2) {
        this.rectangleFilledAnimation.x = x;
        this.rectangleFilledAnimation.y = y;
        this.rectangleFilledAnimation.setWidth(jint(x2 - x));
        this.rectangleFilledAnimation.setHeight(jint(y2 - y));
    }
    

    @override
    void paintXY(dynamic graphics, int x, int y) {
        this.rectangleFilledAnimation.paintXY(graphics, this.x, this.y);
    }
    

    @override
    void paintThreedXYZ(covariant Graphics graphics, int x, int y, int z) {
    }
}

