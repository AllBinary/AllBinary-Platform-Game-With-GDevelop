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
// package org.allbinary.game.layer.special

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/CollidableCompositeLayer.dart';

class TempGameLayerUtil {
    static final TempGameLayerUtil instance = TempGameLayerUtil();
    late List<CollidableCompositeLayer?> gameLayerArray;

    // Java field initializers run after the base constructor
    void initFieldsTempGameLayerUtil() {
    this.gameLayerArray = List<CollidableCompositeLayer?>.filled(5, null);
    }

    TempGameLayerUtil() {
        this.initFieldsTempGameLayerUtil();
    }
    

    static TempGameLayerUtil getInstance() {
        return TempGameLayerUtil.instance;
    }
    

    void clear() {
        for (int index = 0; index < 5; index++) {
            this.gameLayerArray[index] = null;
        }
    }
    

    void clear2() {
        this.clear();
    }
}

