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
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/IndexedAnimation.dart';
import 'package:allbinary/org/allbinary/animation/NullRotationAnimationFactory.dart';
import 'package:allbinary/org/allbinary/animation/RotationAnimation.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/graphics/GraphicsStrings.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/math/FrameUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/GDAnimationBehaviorBase.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

class GDRotationBehavior extends GDAnimationBehaviorBase {
    late FrameUtil frameUtil;
    late List<RotationAnimation?> rotationAnimationInterfaceArrayP;

    // Java field initializers run after the base constructor
    void initFieldsGDRotationBehavior() {
    this.frameUtil = FrameUtil.getInstance();
    this.rotationAnimationInterfaceArrayP = NullRotationAnimationFactory.getFactoryInstance().NULL_ROTATION_ANIMATION_ARRAY;
    }

    GDRotationBehavior() {
        this.initFieldsGDRotationBehavior();
    }
    

    @override
    List<IndexedAnimation?> init(dynamic gdObject, dynamic animationInterfaceFactoryInterfaceArray) {
        final int size = animationInterfaceFactoryInterfaceArray.length;
        final List<RotationAnimation?> initIndexedAnimationInterfaceArray = List<RotationAnimation?>.filled(size, null);
        for (int index = 0; index < size; index++) {
            try {
                initIndexedAnimationInterfaceArray[index] = jJavaCast<RotationAnimation>(animationInterfaceFactoryInterfaceArray[index]!.getInstance1(0));
            } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
                {
                    final dynamic e = jcaught;
                final CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(jToString(StringMaker().append(jToString(animationInterfaceFactoryInterfaceArray[index]!)).append(" index: ").appendint(index)), this, commonStrings.CONSTRUCTOR, e);
                this.logUtil.put(jToString(gdObject), this, commonStrings.CONSTRUCTOR, e);
                }
            }
        }
        this.rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray;
        return initIndexedAnimationInterfaceArray;
    }
    

    @override
    void setAnimationArray(covariant List<IndexedAnimation?> rotationAnimationInterfaceArray) {
        this.rotationAnimationInterfaceArrayP = (rotationAnimationInterfaceArray as List<RotationAnimation?>);
    }
    

    List<RotationAnimation?> getRotationAnimationInterfaceArray() {
        return this.rotationAnimationInterfaceArrayP;
    }
    

    @override
    void set(dynamic gameLayer, dynamic gdObject) {
        final int size = this.rotationAnimationInterfaceArrayP.length;
        for (int index = 0; index < size; index++) {
            this.rotationAnimationInterfaceArrayP[index]!.setFrame(this.frameUtil.getFrameForAngle(0, 1));
        }
    }
    

    @override
    void setRotation(covariant GDGameLayer gameLayer, int angleAdjustment) {
        final GDObject gdObject = gameLayer.gdObject;
        late RotationAnimation rotationAnimation;
        rotationAnimation = (this.rotationAnimationInterfaceArrayP[gdObject.animation] as dynamic);
        if (angleAdjustment > 0) {
            int value = angleAdjustment;
            while (value > 0) {
                rotationAnimation.nextRotation();
                value = jshort(value - 1);
            }
        } else {
            int value = angleAdjustment;
            while (value < 0) {
                rotationAnimation.previousRotation();
                value = jshort(value + 1);
            }
        }
    }
    

    @override
    void toString2(dynamic gdObject, dynamic stringBuffer) {
        final RotationAnimation rotationAnimation = this.rotationAnimationInterfaceArrayP[gdObject.animation]!;
        stringBuffer.append(GraphicsStrings.getInstance().ANGLE).appendint(rotationAnimation.getAngleInfoP().getAngle());
    }
}

