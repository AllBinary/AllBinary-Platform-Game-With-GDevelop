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
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/animation/AnimationBehaviorFactory.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/IndexedAnimation.dart';
import 'package:allbinary/org/allbinary/media/ScaleProperties.dart';
import 'package:allbinary/org/allbinary/animation/compound/CompoundAnimationInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/animation/compound/ScrollBarAnimation.dart';

class ScrollBarAnimationInterfaceFactory extends CompoundAnimationInterfaceFactory {
    int width = 0;
    int height = 0;
    late ScaleProperties scaleProperties;

    // Java field initializers run after the base constructor
    void initFieldsScrollBarAnimationInterfaceFactory() {
    
    
    this.scaleProperties = ScaleProperties.instance;
    }
    

    ScrollBarAnimationInterfaceFactory(List<AnimationInterfaceFactoryInterface?> basicAnimationInterfaceFactoryInterfaceArray, int width, int height, AnimationBehaviorFactory animationBehaviorFactory) : super(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) {
        this.initFieldsScrollBarAnimationInterfaceFactory();
        
        this.width = width;
        this.height = height;
    }
    

    @override
    List<Animation?> createArray(int size) {
        return List<IndexedAnimation?>.filled(size, null);
    }
    

    @override
    Animation createAnimation(covariant List<Animation?> animationInterfaceArray) {
        return ScrollBarAnimation((animationInterfaceArray as List<IndexedAnimation?>), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight, this.animationBehaviorFactory.getOrCreateInstance());
    }
    

    @override
    void setInitialScale(covariant ScaleProperties scaleProperties) {
        this.scaleProperties = scaleProperties;
    }
}

