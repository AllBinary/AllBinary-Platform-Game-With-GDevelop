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
import 'package:allbinary/org/allbinary/animation/NullRotationAnimationFactory.dart';
import 'package:allbinary/org/allbinary/game/identification/GroupFactory.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/graphics/RectangleFactory.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayerFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRotationBehaviorFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

class NullGDGameLayerFactory extends GDGameLayerFactory {
    static final NullGDGameLayerFactory NULL_GD_GAME_LAYER_FACTORY = NullGDGameLayerFactory();
    

    NullGDGameLayerFactory() : super(BasicArrayListUtil.getInstance().getImmutableInstance(), BasicArrayListUtil.getInstance().getImmutableInstance(), GroupFactory.getInstance().NULL_GROUP_ARRAY, BasicArrayListUtil.getInstance().getImmutableInstance(), <AnimationInterfaceFactoryInterface?>[NullRotationAnimationFactory.getFactoryInstance()], <BasicAnimationInterfaceFactoryInterface?>[NullRotationAnimationFactory.getFactoryInstance()], RectangleFactory.SINGLETON, RectangleFactory.ARRAY_OF_ARRAYS, GDRotationBehaviorFactory.getInstance(), false) {
        
    }
    

    @override
    GDGameLayer create([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone, dynamic p4 = jnone, dynamic p5 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<GDObject>(p0)) {
            return this.create$1(p0);
        }
        if (!identical(p5, jnone) && p0 is int && jMatchesJavaReference<String>(p1) && jMatchesJavaReference<GDObject>(p2) && p3 is double && p4 is double) {
            return this.create$6(p0, p1, p2, p3, p4, p5);
        }
        throw JException('NoSuchMethodError', 'create');
    }

    dynamic create$6(covariant dynamic p0, covariant dynamic p1, covariant dynamic p2, covariant dynamic p3, covariant dynamic p4, covariant dynamic p5) {
        return super.create(p0, p1, p2, p3, p4, p5);
    }

    GDGameLayer create$1(dynamic gdObject) {
        throw JException('RuntimeException', '');
    }
}

