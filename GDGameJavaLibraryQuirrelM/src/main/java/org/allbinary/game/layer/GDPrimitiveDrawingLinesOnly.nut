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

::GDPrimitiveDrawingLinesOnly <- class(::Animation) {
    static jclassname = "GDPrimitiveDrawingLinesOnly";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    logUtil = null;
    pointFactory = null;
    NULL_ALLBINARY_LAYER = null;
    colorAnimation = null;
    linePathAnimation = null;
    pointList = null;

    function initFields_GDPrimitiveDrawingLinesOnly() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.NULL_ALLBINARY_LAYER = ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER();
        this.colorAnimation = ::Animation().jinit_Animation_0();
        this.linePathAnimation = ::LinePathAnimation().jinit_LinePathAnimation_0();
        this.pointList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_GDPrimitiveDrawingLinesOnly_0() {
        ::Animation.jinit_Animation_0.call(this);
        this.initFields_GDPrimitiveDrawingLinesOnly();
        return this;
    }
    

    function nextFrame_0() {
    }
    

    function clear_0() {
        this.pointList.clear_0();
    }
    

    function addFillColor_1(basicColor) {
        this.colorAnimation.setBasicColorP_1(basicColor);
    }
    

    function addLineV2_5(x, y, x2, y2, thickness) {
        this.pointList.add_1(this.pointFactory.createXY_2(x, y));
        this.pointList.add_1(this.pointFactory.createXY_2(x2, y2));
    }
    

    function paintXY_3(graphics, x, y) {
        this.colorAnimation.paintXY_3(graphics, x, y);
        local size = this.pointList.size_0();
        local point = null;
        local nextPoint = null;
        for (local index = 1; (index < size); index += (index <= 2147483645 ? 2 : 2 - 4294967296)) {
            point = this.pointList.get_1(::jint(index - 1));
            nextPoint = this.pointList.get_1(index);
            this.linePathAnimation.paint_4(graphics, point, nextPoint, this.NULL_ALLBINARY_LAYER);
        }
    }
    

    function paintThreedXYZ_4(graphics, x, y, z) {
    }
}


