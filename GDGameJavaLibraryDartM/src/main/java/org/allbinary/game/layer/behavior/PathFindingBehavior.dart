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
// package org.allbinary.game.layer.behavior

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/behavior/GDBehavior.dart';

class PathFindingBehavior extends GDBehavior {
    static final PathFindingBehavior instance = PathFindingBehavior();
    

    static PathFindingBehavior getInstance() {
        return PathFindingBehavior.instance;
    }
    

    PathFindingBehavior() {
    }
    

    @override
    bool process([dynamic gameLayerList = jnone, dynamic index = jnone, dynamic graphics = jnone]) {
        final GDGameLayer gameLayer = jJavaCast<GDGameLayer>(gameLayerList.get(index));
        final dynamic gdObject = gameLayer.gdObject;
        if (gdObject == null) {
            return false;
        }
        return false;
    }
    

    void setTarget(GDGameLayer sourceGameLayer, GDGameLayer targetGameLayer, int x, int y) {
        targetGameLayer.setAllBinaryGameLayerManager(sourceGameLayer.allBinaryGameLayerManagerP);
        final PathFindingLayerInterface pathFindingLayerInterface = (((sourceGameLayer as dynamic) as PathFindingLayerInterface));
        pathFindingLayerInterface.setTarget(((targetGameLayer as dynamic) as PathFindingLayerInterface));
    }
}

