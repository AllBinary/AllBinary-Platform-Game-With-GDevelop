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
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/game/layer/LinePathAnimation.dart';

class GDPrimitiveDrawingLinesOnly extends Animation {
    late LogUtil logUtil;
    late PointFactory pointFactory;
    late AllBinaryLayer NULL_ALLBINARY_LAYER;
    late Animation colorAnimation;
    late LinePathAnimation linePathAnimation;
    late BasicArrayList pointList;

    // Java field initializers run after the base constructor
    void initFieldsGDPrimitiveDrawingLinesOnly() {
    this.logUtil = LogUtil.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.NULL_ALLBINARY_LAYER = AllBinaryLayer.NULL_ALLBINARY_LAYER;
    this.colorAnimation = Animation();
    this.linePathAnimation = LinePathAnimation();
    this.pointList = BasicArrayListD();
    }

    GDPrimitiveDrawingLinesOnly() {
        this.initFieldsGDPrimitiveDrawingLinesOnly();
    }
    

    @override
    void nextFrame() {
    }
    

    void clear() {
        this.pointList.clear();
    }
    

    void addFillColor(BasicColor basicColor) {
        this.colorAnimation.setBasicColorP(basicColor);
    }
    

    void addLineV2(int x, int y, int x2, int y2, int thickness) {
        this.pointList.add(this.pointFactory.createXY(x, y));
        this.pointList.add(this.pointFactory.createXY(x2, y2));
    }
    

    @override
    void paintXY(dynamic graphics, int x, int y) {
        this.colorAnimation.paintXY(graphics, x, y);
        final int size = this.pointList.size();
        late GPoint point;
        late GPoint nextPoint;
        for (int index = 1; index < size; index = jint(index + 2)) {
            point = jJavaCast<GPoint>(this.pointList.get(index - 1));
            nextPoint = jJavaCast<GPoint>(this.pointList.get(index));
            this.linePathAnimation.paint(graphics, point, nextPoint, this.NULL_ALLBINARY_LAYER);
        }
    }
    

    @override
    void paintThreedXYZ(covariant Graphics graphics, int x, int y, int z) {
    }
}

