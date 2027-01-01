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
import 'package:allbinary/org/allbinary/game/layout/GDUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/behavior/GDBehavior.dart';

class DestroyOutsideBehavior extends GDBehavior {
    late GDUtil gdUtil;

    // Java field initializers run after the base constructor
    void initFieldsDestroyOutsideBehavior() {
    this.gdUtil = GDUtil.getInstance();
    }

    DestroyOutsideBehavior() {
        this.initFieldsDestroyOutsideBehavior();
    }
    

    @override
    bool process([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone, dynamic p4 = jnone, dynamic p5 = jnone]) {
        if (!identical(p3, jnone) && identical(p4, jnone) && jMatchesJavaReference<BasicArrayList>(p0) && p1 is int && jMatchesJavaReference<Graphics>(p2) && p3 is double) {
            return this.process$4(p0, p1, p2, p3);
        }
        if (!identical(p5, jnone) && jMatchesJavaReference<BasicArrayList>(p0) && p1 is int && jMatchesJavaReference<Graphics>(p2) && p3 is double && p4 is int && p5 is int) {
            return this.process$6(p0, p1, p2, p3, p4, p5);
        }
        if (!identical(p2, jnone) && identical(p3, jnone) && jMatchesJavaReference<BasicArrayList>(p0) && p1 is int && jMatchesJavaReference<Graphics>(p2)) {
            return this.process$3(p0, p1, p2);
        }
        throw JException('NoSuchMethodError', 'process');
    }

    bool process$3(dynamic gameLayerList, int index, covariant Graphics graphics) {
        return this.process(gameLayerList, index, graphics, 0.0);
    }
    

    bool process$4(dynamic gameLayerList, int index, Graphics graphics, double border) {
        return this.process(gameLayerList, index, graphics, border, this.SceneWindowWidth(), this.SceneWindowHeight());
    }
    

    bool process$6(dynamic gameLayerList, int index, Graphics graphics, double border, int sceneWidth, int sceneHeight) {
        final GDGameLayer gameLayer = jJavaCast<GDGameLayer>(gameLayerList.get(index));
        final dynamic gdObject = gameLayer.gdObject;
        if (gdObject == null) {
            return false;
        }
        if ((gdObject.xP).toDouble() > (jint(sceneWidth + (gdObject.Width(graphics) as int))).toDouble() + border) {
            return true;
        }
        if ((gdObject.yP).toDouble() > (jint(sceneHeight + (gdObject.Height(graphics) as int))).toDouble() + border) {
            return true;
        }
        if ((jint(gdObject.yP + (gdObject.Height(graphics) as int))).toDouble() < -border) {
            return true;
        }
        if ((jint(gdObject.xP + (gdObject.Width(graphics) as int))).toDouble() < -border) {
            return true;
        }
        return false;
    }
    

    int SceneWindowWidth() {
        return this.gdUtil.SceneWindowWidth();
    }
    

    int SceneWindowHeight() {
        return this.gdUtil.SceneWindowHeight();
    }
}

