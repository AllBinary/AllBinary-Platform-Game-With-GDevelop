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
import 'package:allbinary/org/allbinary/animation/RotationAnimation.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/layer/GDAnimationBehaviorBase.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

class GDTwodBehavior {
    dynamic animationBehavior;
    double rotationRemainder = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsGDTwodBehavior() {
    
    this.rotationRemainder = 0.0;
    }
    

    GDTwodBehavior(dynamic animationBehavior) {
        this.initFieldsGDTwodBehavior();
        this.animationBehavior = animationBehavior;
    }
    

    void process(GDObject gdObject, RotationAnimation rotationAnimation) {
    }
    

    void reset(dynamic gameLayer, dynamic gdObject) {
        this.rotationRemainder = 0.0;
        this.animationBehavior.set(gameLayer, gdObject);
    }
    

    void updateRotation(GDGameLayer gameLayer, int timeDelta) {
        final GDObject gdObject = gameLayer.gdObject;
        final double newPortion = (jfloat(jfloat(gdObject.rotationP * jfloat((timeDelta).toDouble())) / 1000.0));
        this.rotationRemainder = jfloat(this.rotationRemainder + newPortion);
        final int angleAdjustment = jshort(JMath.toInt32(this.rotationRemainder));
        if (angleAdjustment != 0) {
            int adjustedAngle2 = gdObject.angleP + angleAdjustment;
            while (adjustedAngle2 > 359) {
                adjustedAngle2 = jint(adjustedAngle2 - 360);
            }
            while (adjustedAngle2 < 0) {
                adjustedAngle2 = jint(adjustedAngle2 + 360);
            }
            gdObject.setAngle(jshort(adjustedAngle2));
            gdObject.angleP = jshort(adjustedAngle2);
            this.getAnimationBehavior().setRotation(gameLayer, angleAdjustment);
            this.rotationRemainder = jfloat(this.rotationRemainder - (angleAdjustment).toDouble());
        } else {
        }
    }
    

    dynamic getAnimationBehavior() {
        return this.animationBehavior;
    }
}

