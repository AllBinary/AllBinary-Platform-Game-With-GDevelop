/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/animation/NullRotationAnimationFactory.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/special/GDConditionWithGroupActions.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/graphics/RectangleFactory.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/layer/LayerInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayerFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRotationBehaviorFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';

class GDFlagLayerInterfaceFactory implements LayerInterfaceFactoryInterface {
    static final GDFlagLayerInterfaceFactory instance = GDFlagLayerInterfaceFactory();
    static const String NAME = "GDFlagLayerInterfaceFactory";
    late LogUtil logUtil;
    int index = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDFlagLayerInterfaceFactory() {
    this.logUtil = LogUtil.getInstance();
    this.index = 0;
    }
    

    static GDFlagLayerInterfaceFactory getInstance() {
        return GDFlagLayerInterfaceFactory.instance;
    }
    

    GDFlagLayerInterfaceFactory() {
        this.initFieldsGDFlagLayerInterfaceFactory();
    }
    

    @override
    AllBinaryLayer getNextInstance(covariant ABHashtable hashtable, int x, int y, int z) {
        final BasicArrayList gameLayerList = BasicArrayListD();
        final BasicArrayList gameLayerDestroyedList = BasicArrayListD();
        final BasicArrayList behaviorList = BasicArrayListD();
        final List<Group?> groupInterface = <Group?>[];
        final List<AnimationInterfaceFactoryInterface?> animationInterfaceFactoryInterfaceArray = <AnimationInterfaceFactoryInterface?>[NullRotationAnimationFactory.getFactoryInstance()];
        final List<BasicAnimationInterfaceFactoryInterface?> proceduralAnimationInterfaceFactoryInterfaceArray = <BasicAnimationInterfaceFactoryInterface?>[NullRotationAnimationFactory.getFactoryInstance()];
        final Rectangle layerInfo = RectangleFactory.SINGLETON;
        final List<List<Rectangle?>?> rectangleArrayOfArrays = RectangleFactory.ARRAY_OF_ARRAYS;
        final GDGameLayerFactory gameLayerFactory = GDGameLayerFactory(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance(), false);
        final GDObject gdObject = GDObject(0, 0, GDFlagLayerInterfaceFactory.NAME, StringUtil.getInstance().EMPTY_STRING);
        gdObject.set(StringUtil.getInstance().EMPTY_STRING, x, y, z);
        final GDGameLayer layer = gameLayerFactory.create(-1, GDFlagLayerInterfaceFactory.NAME, gdObject, 0.0, 0.0, GDConditionWithGroupActions());
        layer.setAllBinaryGameLayerManager(jJavaCast<AllBinaryGameLayerManager>(hashtable.get(AllBinaryGameLayerManager.ID)));
        return layer;
    }
}

