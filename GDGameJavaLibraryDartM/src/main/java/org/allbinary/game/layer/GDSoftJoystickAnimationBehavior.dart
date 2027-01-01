/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/IndexedAnimation.dart';
import 'package:allbinary/org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.dart';
import 'package:allbinary/org/allbinary/game/layout/GDConfig.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/TouchMotionGestureFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/GDAnimationBehaviorBase.dart';
import 'package:allbinary/org/allbinary/game/layer/SoftJoystickInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

class GDSoftJoystickAnimationBehavior extends GDAnimationBehaviorBase {
    late TouchMotionGestureFactory touchMotionGestureFactory;
    int initialX = 0;
    int initialY = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDSoftJoystickAnimationBehavior() {
    this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    this.initialX = 0;
    this.initialY = 0;
    }

    GDSoftJoystickAnimationBehavior() {
        this.initFieldsGDSoftJoystickAnimationBehavior();
    }
    

    @override
    List<IndexedAnimation?> init(dynamic gdObject, dynamic animationInterfaceFactoryInterfaceArray) {
        final List<IndexedAnimation?> indexedAnimationArray = super.init(gdObject, animationInterfaceFactoryInterfaceArray);
        final SimultaneousCompoundIndexedAnimation simultaneousCompoundIndexedAnimation = ((indexedAnimationArray[0] as dynamic) as SimultaneousCompoundIndexedAnimation);
        final Animation animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1]!;
        if (GDConfig.getInstance().isFingerControls()) {
            animation.setDx(gdObject.width >> 2);
            animation.setDy(gdObject.height >> 2);
        }
        this.initialX = animation.getDx();
        this.initialY = animation.getDy();
        return indexedAnimationArray;
    }
    

    @override
    void set(dynamic gameLayer, dynamic gdObject) {
        final SimultaneousCompoundIndexedAnimation simultaneousCompoundIndexedAnimation = ((gameLayer.getIndexedAnimationInterfaceArray()[0] as dynamic) as SimultaneousCompoundIndexedAnimation);
        final Animation animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1]!;
        final SoftJoystickInterface softJoystickInterface = ((gdObject as dynamic) as SoftJoystickInterface);
        final GPoint point = softJoystickInterface.getPoint();
        if (identical(point, PointFactory.getInstance().ZERO_ZERO)) {
            animation.setDx(this.initialX);
            animation.setDy(this.initialY);
        } else {
            animation.setDx(jint(point.getX() - (gameLayer.getXP() as int) - ((gameLayer.getWidth() >> 2) as int)));
            animation.setDy(jint(point.getY() - (gameLayer.getYP() as int) - ((gameLayer.getHeight() >> 2) as int)));
        }
    }
}

