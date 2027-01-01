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
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/media/ScaleProperties.dart';
import 'package:allbinary/org/allbinary/game/layer/GDPrimitiveDrawing.dart';

class GDPrimitiveDrawingAnimationFactory implements AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface {
    bool clearBetweenFrames = false;
    bool absolute = false;
    bool filled = false;
    int outlineSize = 0;
    int outlineColor = 0;
    int fillColor = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDPrimitiveDrawingAnimationFactory() {
    
    
    
    
    
    
    }
    

    GDPrimitiveDrawingAnimationFactory() : this.with5(false, true, 1, 0, 0xffffff);
    

    GDPrimitiveDrawingAnimationFactory.with5(bool absolute, bool filled, int outlineSize, int outlineColor, int fillColor) : this.with6(absolute, filled, outlineSize, outlineColor, fillColor, true);
    

    GDPrimitiveDrawingAnimationFactory.with6(bool absolute, bool filled, int outlineSize, int outlineColor, int fillColor, bool clearBetweenFrames) {
        this.initFieldsGDPrimitiveDrawingAnimationFactory();
        this.clearBetweenFrames = clearBetweenFrames;
        this.absolute = absolute;
        this.filled = filled;
        this.outlineSize = (0 > outlineSize ? 0 : outlineSize);
        this.outlineColor = outlineColor;
        this.fillColor = fillColor;
    }
    

    GDPrimitiveDrawing drawing() {
        final GDPrimitiveDrawing drawing = GDPrimitiveDrawing();
        drawing.clearBetweenFrames = this.clearBetweenFrames;
        drawing.absolute = this.absolute;
        drawing.filled = this.filled;
        drawing.outlineSize = this.outlineSize;
        drawing.color(false, this.outlineColor);
        drawing.color(true, this.fillColor);
        return drawing;
    }
    

    @override
    Animation getInstance1(int instanceId) {
        return this.drawing();
    }
    

    @override
    Animation getInstanceAnimation(dynamic animationInterface) {
        return this.drawing();
    }
    

    @override
    void setInitialScale(covariant ScaleProperties scaleProperties) {
    }
}

