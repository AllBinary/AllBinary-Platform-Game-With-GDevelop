/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.game.layout

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/AndroidUtil.dart';
import 'package:allbinary/org/allbinary/J2MEUtil.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/layer/SWTUtil.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureFactory.dart';

class GDConfig {
    static final GDConfig instance = GDConfig();
    bool fingerControls = false;
    bool exactText = false;

    // Java field initializers run after the base constructor
    void initFieldsGDConfig() {
    this.fingerControls = false;
    this.exactText = false;
    }

    GDConfig() {
        this.initFieldsGDConfig();
    }
    

    static GDConfig getInstance() {
        return GDConfig.instance;
    }
    

    double getScale() {
        if (AndroidUtil.isAndroid()) {
            return 0.75;
        } else {
            return 1.0;
        }
    }
    

    double getScale2() {
        if (AndroidUtil.isAndroid()) {
            return 0.75;
        } else {
            return 2.0;
        }
    }
    

    double getInverseScale() {
        if (AndroidUtil.isAndroid()) {
            return 1.0;
        } else {
            return 0.75;
        }
    }
    

    int getScaleHack() {
        if (SWTUtil.isSWT || AndroidUtil.isAndroid()) {
            return 2;
        } else {
            return 3;
        }
    }
    

    double getFontScale(double fontSize) {
        if (AndroidUtil.isAndroid()) {
            return fontSize;
        } else {
            return fontSize / 2.0;
        }
    }
    

    double getGameScale(double androidScale, double htmlScale, double j2seScale) {
        if (AndroidUtil.isAndroid()) {
            return androidScale;
        } else {
            if (J2MEUtil.isHTML()) {
                return htmlScale;
            } else {
                return j2seScale;
            }
        }
    }
    

    void setFingerControls(bool fingerControls) {
        this.fingerControls = fingerControls;
    }
    

    bool isFingerControls() {
        return this.fingerControls;
    }
    

    void setExactText(bool exactText) {
        this.exactText = exactText;
    }
    

    double getTextScale(double layoutScale) {
        return (this.exactText ? 1.0 : this.getScaleThreed(layoutScale));
    }
    

    double getScaleThreed(double layoutScale) {
        final Features features = Features.getInstance();
        final OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        bool isThreed = false;
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            isThreed = true;
        }
        if (AndroidUtil.isAndroid() && isThreed) {
            return layoutScale;
        } else {
            return 1.0;
        }
    }
}

