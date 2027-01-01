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
import 'package:allbinary/org/allbinary/game/layer/GDTwodBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/GDAnimationBehaviorBase.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

class GDThreedBehavior extends GDTwodBehavior {
    late List<RotationAnimation?> rotationAnimationInterfaceArray;
    double rotationRemainderZ = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsGDThreedBehavior() {
    
    this.rotationRemainderZ = 0.0;
    }
    

    GDThreedBehavior(dynamic animationBehavior, List<RotationAnimation?> rotationAnimationInterfaceArray) : super(animationBehavior) {
        this.initFieldsGDThreedBehavior();
        
        this.rotationAnimationInterfaceArray = rotationAnimationInterfaceArray;
    }
    

    @override
    void reset(dynamic gameLayer, dynamic gdObject) {
        super.reset(gameLayer, gdObject);
        this.rotationRemainderZ = 0.0;
    }
    

    @override
    void updateRotation(covariant GDGameLayer gameLayer, int timeDelta) {
        super.updateRotation(gameLayer, timeDelta);
        final GDObject gdObject = gameLayer.gdObject;
        final double newPortion = (jfloat(jfloat(gdObject.rotationZP * jfloat((timeDelta).toDouble())) / 1000.0));
        this.rotationRemainderZ = jfloat(this.rotationRemainderZ + newPortion);
        final int angleAdjustment = jshort(JMath.toInt32(this.rotationRemainderZ));
        if (angleAdjustment != 0) {
            gdObject.angleP = jshort((gdObject.angleP + angleAdjustment));
            this.setRotationZ(gdObject, angleAdjustment);
            this.rotationRemainderZ = jfloat(this.rotationRemainderZ - (angleAdjustment).toDouble());
        } else {
        }
    }
    

    void setRotationZ(GDObject gdObject, int angleAdjustment) {
        final RotationAnimation rotationAnimation = this.rotationAnimationInterfaceArray[gdObject.animation]!;
        if (angleAdjustment > 0) {
            int value = angleAdjustment;
            while (value > 0) {
                rotationAnimation.nextRotationZ();
                value = jshort(value - 1);
            }
        } else {
            int value = angleAdjustment;
            while (value < 0) {
                rotationAnimation.previousRotationZ();
                value = jshort(value + 1);
            }
        }
    }
}

