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
import 'package:allbinary/org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.dart';
import 'package:allbinary/javax/microedition/lcdui/CommandListener.dart';
import 'package:allbinary/org/allbinary/game/configuration/GDGameGameFeatures.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.dart';
import 'package:allbinary/org/allbinary/game/init/GDGameStaticInitializer.dart';

class J2MEGDGameStaticInitializer extends GDGameStaticInitializer {
    bool platformGameInitialized = false;

    // Java field initializers run after the base constructor
    void initFieldsJ2MEGDGameStaticInitializer() {
    this.platformGameInitialized = false;
    }
    

    J2MEGDGameStaticInitializer(List<ResourceInitialization?> resourceInitializationArray, int portion) : super(resourceInitializationArray, portion) {
        this.initFieldsJ2MEGDGameStaticInitializer();
        
    }
    

    @override
    void initKey(int portion) {
        super.initKey(portion);
    }
    

    @override
    void init(dynamic abeClientInformation, dynamic commandListener, int level) {
        super.init(abeClientInformation, commandListener, level);
        if (this.isPlatformGameInitialized()) {
            return;
        }
        this.setPlatformGameInitialized(true);
        ProgressCanvasFactory.getInstance().addNormalPortion(50, "Game Options");
        GDGameGameFeatures().init();
    }
    

    void setPlatformGameInitialized(bool platformGameInitialized) {
        this.platformGameInitialized = platformGameInitialized;
    }
    

    bool isPlatformGameInitialized() {
        return this.platformGameInitialized;
    }
}

