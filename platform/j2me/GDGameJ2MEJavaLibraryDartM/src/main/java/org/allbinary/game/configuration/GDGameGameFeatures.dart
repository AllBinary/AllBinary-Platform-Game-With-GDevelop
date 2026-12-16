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
// package org.allbinary.game.configuration

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GameFeatureChoiceGroups.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GameFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/SensorFeatureFactory.dart';
import 'package:allbinary/org/allbinary/init/InitInterface.dart';
import 'package:allbinary/org/allbinary/game/configuration/GameConfigurationSingleton.dart';
import 'package:allbinary/org/allbinary/game/configuration/GameConfigurationCentral.dart';

class GDGameGameFeatures implements InitInterface {
    late String GRAPHICS_OPTIONS;

    // Java field initializers run after the base constructor
    void initFieldsGDGameGameFeatures() {
    this.GRAPHICS_OPTIONS = "Graphics Options";
    }
    

    GDGameGameFeatures() {
        this.initFieldsGDGameGameFeatures();
    }
    

    @override
    void init() {
        SensorFeatureFactory sensorFeatureFactory = SensorFeatureFactory.getInstance();
        GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
        GameConfigurationSingleton gameConfigurationSingleton = GameConfigurationSingleton.getInstance();
        GameConfigurationCentral gameConfigurationCentral = GameConfigurationCentral.getInstance();
        gameConfigurationSingleton.add(gameConfigurationCentral.VIBRATION);
        gameConfigurationSingleton.add(gameConfigurationCentral.ORIENTATION);
        gameConfigurationSingleton.add(gameConfigurationCentral.SPEED);
        BasicArrayList multipleList = BasicArrayListD();
        multipleList.add(gameFeatureFactory.SOUND);
        multipleList.add(gameFeatureFactory.SCREEN_SHAKE);
        GameFeatureChoiceGroups.getMultipleInstance().add(this.GRAPHICS_OPTIONS, multipleList);
    }
}

