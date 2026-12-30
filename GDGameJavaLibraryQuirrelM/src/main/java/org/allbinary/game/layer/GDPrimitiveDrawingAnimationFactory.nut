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
// package org.allbinary.game.layer

::GDPrimitiveDrawingAnimationFactory <- class(::JObject) {
    static jclassname = "GDPrimitiveDrawingAnimationFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ";
    clearBetweenFrames = false;
    absolute = false;
    filled = false;
    outlineSize = 0;
    outlineColor = 0;
    fillColor = 0;

    function initFields_GDPrimitiveDrawingAnimationFactory() {
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_GDPrimitiveDrawingAnimationFactory_0() {
        this.jinit_GDPrimitiveDrawingAnimationFactory_5(false, true, 1, 0, 0xffffff);
        return this;
    }
    

    function jinit_GDPrimitiveDrawingAnimationFactory_5(absolute, filled, outlineSize, outlineColor, fillColor) {
        this.jinit_GDPrimitiveDrawingAnimationFactory_6(absolute, filled, outlineSize, outlineColor, fillColor, true);
        return this;
    }
    

    function jinit_GDPrimitiveDrawingAnimationFactory_6(absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPrimitiveDrawingAnimationFactory();
        this.clearBetweenFrames = clearBetweenFrames;
        this.absolute = absolute;
        this.filled = filled;
        this.outlineSize = ::Math.max_2(0, outlineSize);
        this.outlineColor = outlineColor;
        this.fillColor = fillColor;
        return this;
    }
    

    function drawing_0() {
        local drawing = ::GDPrimitiveDrawing().jinit_GDPrimitiveDrawing_0();
        drawing.clearBetweenFrames = this.clearBetweenFrames;
        drawing.absolute = this.absolute;
        drawing.filled = this.filled;
        drawing.outlineSize = this.outlineSize;
        drawing.color_2(false, this.outlineColor);
        drawing.color_2(true, this.fillColor);
        return drawing;
    }
    

    function getInstance_1(instanceId) {
        return this.drawing_0();
    }
    

    function getInstanceAnimation_1(animationInterface) {
        return this.drawing_0();
    }
    

    function setInitialScale_1(scaleProperties) {
    }
}


