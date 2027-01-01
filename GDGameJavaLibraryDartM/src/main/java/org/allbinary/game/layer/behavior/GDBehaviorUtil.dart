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
import 'package:allbinary/org/allbinary/game/layer/behavior/DraggableBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/behavior/PathFindingBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/behavior/GDBehavior.dart';

class GDBehaviorUtil {
    static final GDBehaviorUtil instance = GDBehaviorUtil();
    int PATHFINDING_BEHAVIOR_INDEX = 0;
    int DRAGGABLE_BEHAVIOR_INDEX = 0;
    int PHYSICS2_BEHAVIOR_INDEX = 0;
    int TOPDOWNMOVEMENT_BEHAVIOR_INDEX = 0;
    int SPRITEPROJECTION_BEHAVIOR_INDEX = 0;
    int MAX = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDBehaviorUtil() {
    this.PATHFINDING_BEHAVIOR_INDEX = 0;
    this.DRAGGABLE_BEHAVIOR_INDEX = 1;
    this.PHYSICS2_BEHAVIOR_INDEX = 2;
    this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX = jint(this.PHYSICS2_BEHAVIOR_INDEX + 1);
    this.SPRITEPROJECTION_BEHAVIOR_INDEX = jint(this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1);
    this.MAX = jint(this.SPRITEPROJECTION_BEHAVIOR_INDEX + 1);
    }

    GDBehaviorUtil() {
        this.initFieldsGDBehaviorUtil();
    }
    

    static GDBehaviorUtil getInstance() {
        return GDBehaviorUtil.instance;
    }
    

    GDBehavior getInstance1(int index) {
        if (index == this.PATHFINDING_BEHAVIOR_INDEX) {
            return PathFindingBehavior.getInstance();
        } else if (index == this.DRAGGABLE_BEHAVIOR_INDEX) {
            return DraggableBehavior.getInstance();
        } else {
            throw JException('RuntimeException', '');
        }
    }
}

