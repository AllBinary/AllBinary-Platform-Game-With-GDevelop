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
// package org.allbinary.game.gd.input

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/input/GameKeyFactory.dart';
import 'package:allbinary/org/allbinary/game/input/mapping/GameInputMapping.dart';

class GDGameGameInputMappingFactory {
    static final GDGameGameInputMappingFactory SINGLETON = GDGameGameInputMappingFactory();
    late List<GameInputMapping?> gameInputMappingArray;

    // Java field initializers run after the base constructor
    void initFieldsGDGameGameInputMappingFactory() {
    this.gameInputMappingArray = List<GameInputMapping?>.filled(7, null);
    }
    

    static GDGameGameInputMappingFactory getInstance() {
        return GDGameGameInputMappingFactory.SINGLETON;
    }
    

    GDGameGameInputMappingFactory() {
        this.initFieldsGDGameGameInputMappingFactory();
        final GameKeyFactory gameKeyFactory = GameKeyFactory.getInstance();
        this.gameInputMappingArray[0] = GameInputMapping("Fire", gameKeyFactory.KEY_NUM1);
        this.gameInputMappingArray[1] = GameInputMapping("Up", gameKeyFactory.UP);
        this.gameInputMappingArray[2] = GameInputMapping("Left", gameKeyFactory.LEFT);
        this.gameInputMappingArray[3] = GameInputMapping("Right", gameKeyFactory.RIGHT);
        this.gameInputMappingArray[4] = GameInputMapping("Down", gameKeyFactory.DOWN);
        this.gameInputMappingArray[5] = GameInputMapping("Zoom Out", gameKeyFactory.KEY_NUM3);
        this.gameInputMappingArray[6] = GameInputMapping("Zoom In", gameKeyFactory.KEY_NUM0);
    }
    

    List<GameInputMapping?> get() {
        return this.gameInputMappingArray;
    }
}

