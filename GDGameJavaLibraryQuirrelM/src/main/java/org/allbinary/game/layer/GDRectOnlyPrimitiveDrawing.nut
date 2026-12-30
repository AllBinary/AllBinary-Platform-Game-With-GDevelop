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

::GDRectOnlyPrimitiveDrawing <- class(::Animation) {
    static jclassname = "GDRectOnlyPrimitiveDrawing";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    logUtil = null;
    rectangleFilledAnimation = null;
    x = 0;
    y = 0;

    function initFields_GDRectOnlyPrimitiveDrawing() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.rectangleFilledAnimation = ::ARectangleFilledAnimation().jinit_ARectangleFilledAnimation_0();
        ;
        ;
    }

    function jinit_GDRectOnlyPrimitiveDrawing_0() {
        ::Animation.jinit_Animation_0.call(this);
        this.initFields_GDRectOnlyPrimitiveDrawing();
        return this;
    }
    

    function nextFrame_0() {
    }
    

    function addFillColor_1(basicColor) {
        this.rectangleFilledAnimation.setBasicColorP_1(basicColor);
    }
    

    function addFillRectangle_4(x, y, x2, y2) {
        this.rectangleFilledAnimation.x = x;
        this.rectangleFilledAnimation.y = y;
        this.rectangleFilledAnimation.setWidth_1(::jint(x2 - x));
        this.rectangleFilledAnimation.setHeight_1(::jint(y2 - y));
    }
    

    function paintXY_3(graphics, x, y) {
        this.rectangleFilledAnimation.paintXY_3(graphics, this.x, this.y);
    }
    

    function paintThreedXYZ_4(graphics, x, y, z) {
    }
}


