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
// package org.allbinary.game.init

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/game/resource/ResourceInitialization.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.dart';

class GDGameJ2MEAnimationInterfaceFactoryResourceInitialization extends ResourceInitialization {
    

    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization() {
    }
    

    @override
    void init() {
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.createFactory());
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS));
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory());
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory());
    }
}

