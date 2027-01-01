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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/NullAnimationFactory.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/special/GDConditionWithGroupActions.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/RemoteInfo.dart';
import 'package:allbinary/org/allbinary/game/physics/velocity/VelocityProperties.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/view/ViewPosition.dart';
import 'package:allbinary/org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

class GDGameLayerFactory {
    late LogUtil logUtil;
    late BasicArrayList behaviorList;
    late List<Group?> groupInterface;
    late List<AnimationInterfaceFactoryInterface?> animationInterfaceFactoryInterfaceArray;
    late List<BasicAnimationInterfaceFactoryInterface?> proceduralAnimationInterfaceFactoryInterfaceArray;
    late Rectangle layerInfo;
    dynamic rectangleArrayOfArrays;
    dynamic animationBehaviorFactory;
    late BasicArrayList gameLayerList;
    late BasicArrayList gameLayerDestroyedList;
    bool resetAnimationBehavior = false;

    // Java field initializers run after the base constructor
    void initFieldsGDGameLayerFactory() {
    this.logUtil = LogUtil.getInstance();
    
    
    
    
    
    
    
    
    
    
    }
    

    GDGameLayerFactory(BasicArrayList gameLayerList, BasicArrayList gameLayerDestroyedList, List<Group?> groupInterface, BasicArrayList behaviorList, List<AnimationInterfaceFactoryInterface?> animationInterfaceFactoryInterfaceArray, List<BasicAnimationInterfaceFactoryInterface?> proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle layerInfo, List<List<Rectangle?>?> rectangleArrayOfArrays, dynamic animationBehaviorFactory, bool resetAnimationBehavior) {
        this.initFieldsGDGameLayerFactory();
        this.groupInterface = groupInterface;
        this.behaviorList = behaviorList;
        this.animationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray;
        this.proceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray;
        this.layerInfo = layerInfo;
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.gameLayerList = gameLayerList;
        this.gameLayerDestroyedList = gameLayerDestroyedList;
        this.resetAnimationBehavior = resetAnimationBehavior;
    }
    

    GDGameLayer create([dynamic layoutIndex = jnone, dynamic name = jnone, dynamic gdObject = jnone, dynamic scaleX = jnone, dynamic scaleY = jnone, dynamic collidableBehavior = jnone]) {
        if (!name.startsWith(gdObject.name)) {
            final String animationName = (this.animationInterfaceFactoryInterfaceArray.length > 0 ? jToString(this.animationInterfaceFactoryInterfaceArray[0]!) : "empty");
            this.logUtil.put(jToString(StringMaker().append(name).append(" GDObject name: ").append(gdObject.name).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(this.animationInterfaceFactoryInterfaceArray.length).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(animationName)), this, "create", JException('Exception', ''));
        }
        final Rectangle rectangle = Rectangle(PointFactory.getInstance().ZERO_ZERO, JMath.toInt32((jfloat(jfloat((this.layerInfo.getWidth()).toDouble()) * scaleX))), JMath.toInt32((jfloat(jfloat((this.layerInfo.getHeight()).toDouble()) * scaleY))));
        gdObject.updateScale(scaleX, scaleY);
        final GDGameLayer gameLayer = GDGameLayer(NullAnimationFactory.getFactoryInstance().getInstance1(0), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, VelocityProperties(9600, 9600), RemoteInfo.REMOTE_INFO, this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, this.animationBehaviorFactory.create(), this.resetAnimationBehavior);
        return gameLayer;
    }
}

