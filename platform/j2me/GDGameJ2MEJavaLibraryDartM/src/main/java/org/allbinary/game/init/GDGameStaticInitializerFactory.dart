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
import 'package:allbinary/org/allbinary/game/resource/ResourceInitialization.dart';
import 'package:allbinary/org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.dart';
import 'package:allbinary/org/allbinary/game/init/BasicBuildGameInitializerFactory.dart';
import 'package:allbinary/org/allbinary/game/init/J2MEGDGameStaticInitializer.dart';
import 'package:allbinary/org/allbinary/game/init/GDGameResourceInitialization.dart';
import 'package:allbinary/org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.dart';
import 'package:allbinary/org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.dart';
import 'package:allbinary/org/allbinary/game/init/GameInitializationInterface.dart';

class GDGameStaticInitializerFactory extends BasicBuildGameInitializerFactory {
    static GameInitializationInterface STATIC = J2MEGDGameStaticInitializer(<ResourceInitialization?>[GDGameJ2MEEarlyResourceInitialization(), GDGameResourceInitialization(), GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(), GDGameJ2MEAnimationInterfaceFactoryResourceInitialization()], 15);
    

    @override
    GameInitializationInterface getInstance() {
        return GDGameStaticInitializerFactory.STATIC;
    }
}

