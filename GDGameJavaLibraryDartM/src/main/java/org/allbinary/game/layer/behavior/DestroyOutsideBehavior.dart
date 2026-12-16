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
// package org.allbinary.game.layer.behavior

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/behavior/GDBehavior.dart';

class DestroyOutsideBehavior extends GDBehavior {
    late GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton;

    // Java field initializers run after the base constructor
    void initFieldsDestroyOutsideBehavior() {
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    }

    DestroyOutsideBehavior() {
        this.initFieldsDestroyOutsideBehavior();
    }
    

    @override
    bool process(dynamic gameLayerList, int index, covariant Graphics graphics) {
        final GDGameLayer gameLayer = jJavaCast<GDGameLayer>(gameLayerList.get(index));
        final dynamic gdObject = gameLayer.gdObject;
        if (gdObject == null) {
            return false;
        }
        if (gdObject.xP > this.SceneWindowWidth() + gdObject.Width(graphics)) {
            return true;
        }
        if (gdObject.yP > this.SceneWindowHeight() + gdObject.Width(graphics)) {
            return true;
        }
        if (gdObject.yP < -gdObject.Width(graphics)) {
            return true;
        }
        if (gdObject.xP < -gdObject.Height(graphics)) {
            return true;
        }
        return false;
    }
    

    int SceneWindowWidth() {
        return this.gameTickDisplayInfoSingleton.getLastWidth();
    }
    

    int SceneWindowHeight() {
        return this.gameTickDisplayInfoSingleton.getLastHeight();
    }
}

