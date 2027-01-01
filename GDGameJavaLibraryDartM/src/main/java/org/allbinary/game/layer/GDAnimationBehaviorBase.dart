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
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

class GDAnimationBehaviorBase {
    static final GDAnimationBehaviorBase instance = GDAnimationBehaviorBase();
    late LogUtil logUtil;

    // Java field initializers run after the base constructor
    void initFieldsGDAnimationBehaviorBase() {
    this.logUtil = LogUtil.getInstance();
    }

    GDAnimationBehaviorBase() {
        this.initFieldsGDAnimationBehaviorBase();
    }
    

    static GDAnimationBehaviorBase getInstance() {
        return GDAnimationBehaviorBase.instance;
    }
    

    List<IndexedAnimation?> init(dynamic gdObject, dynamic animationInterfaceFactoryInterfaceArray) {
        final int size = animationInterfaceFactoryInterfaceArray.length;
        final List<IndexedAnimation?> initIndexedAnimationInterfaceArray = List<IndexedAnimation?>.filled(size, null);
        for (int index = 0; index < size; index++) {
            try {
                initIndexedAnimationInterfaceArray[index] = jJavaCast<IndexedAnimation>(animationInterfaceFactoryInterfaceArray[index]!.getInstance1(gdObject.hashCode));
            } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
                {
                    final dynamic e = jcaught;
                final CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(jToString(StringMaker().append(jToString(animationInterfaceFactoryInterfaceArray[index]!)).append(" index: ").appendint(index)), this, commonStrings.CONSTRUCTOR, e);
                this.logUtil.put(jToString(gdObject), this, commonStrings.CONSTRUCTOR, e);
                }
            }
        }
        return initIndexedAnimationInterfaceArray;
    }
    

    void setAnimationArray(List<IndexedAnimation?> rotationAnimationInterfaceArray) {
    }
    

    bool hasFocus() {
        return false;
    }
    

    void setFocus(bool focused) {
    }
    

    void add(dynamic gameLayer) {
    }
    

    void set(dynamic gameLayer, dynamic gdObject) {
    }
    

    void setRotation(GDGameLayer gameLayer, int angleAdjustment) {
    }
    

    void animate(GDObject gdObject, List<IndexedAnimation?> initIndexedAnimationInterfaceArray, int timeDelta) {
    }
    

    void toString2(dynamic gdObject, dynamic stringBuffer) {
    }
}

