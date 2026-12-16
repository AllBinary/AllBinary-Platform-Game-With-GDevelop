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

class GDPrimitiveDrawingLinesOnly : Animation
{
    LogUtil@ logUtil;
    PointFactory@ pointFactory_GDPrimitiveDrawingLinesOnly;
    AllBinaryLayer@ NULL_ALLBINARY_LAYER_GDPrimitiveDrawingLinesOnly;
    Animation@ colorAnimation_GDPrimitiveDrawingLinesOnly;
    LinePathAnimation@ linePathAnimation_GDPrimitiveDrawingLinesOnly;
    BasicArrayList@ pointList_GDPrimitiveDrawingLinesOnly;

    // Java field initializers run after the super constructor
    void jfields_GDPrimitiveDrawingLinesOnly()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.pointFactory_GDPrimitiveDrawingLinesOnly = PointFactory::getInstance();
    @this.NULL_ALLBINARY_LAYER_GDPrimitiveDrawingLinesOnly = AllBinaryLayer::NULL_ALLBINARY_LAYER;
    @this.colorAnimation_GDPrimitiveDrawingLinesOnly = Animation().jinit_Animation();
    @this.linePathAnimation_GDPrimitiveDrawingLinesOnly = LinePathAnimation().jinit_LinePathAnimation();
    @this.pointList_GDPrimitiveDrawingLinesOnly = BasicArrayListD().jinit_BasicArrayListD();
    }

    GDPrimitiveDrawingLinesOnly@ jinit_GDPrimitiveDrawingLinesOnly()
    {
        this.jinit_Animation();
        this.jfields_GDPrimitiveDrawingLinesOnly();
        return this;
    }
    

    void nextFrame()
    {
    }
    

    void clear()
    {
        this.pointList_GDPrimitiveDrawingLinesOnly.clear();
    }
    

    void addFillColor(BasicColor@ basicColor)
    {
        this.colorAnimation_GDPrimitiveDrawingLinesOnly.setBasicColorP(basicColor);
    }
    

    void addLineV2(int x, int y, int x2, int y2, int thickness)
    {
        this.pointList_GDPrimitiveDrawingLinesOnly.add(this.pointFactory_GDPrimitiveDrawingLinesOnly.createXY(x, y));
        this.pointList_GDPrimitiveDrawingLinesOnly.add(this.pointFactory_GDPrimitiveDrawingLinesOnly.createXY(x2, y2));
    }
    

    void paintXY(Graphics@ graphics, int x, int y)
    {
        this.colorAnimation_GDPrimitiveDrawingLinesOnly.paintXY(graphics, x, y);
        int size = this.pointList_GDPrimitiveDrawingLinesOnly.size();
        GPoint@ point;
        GPoint@ nextPoint;
        for (int index = 1; index < size; index += 2) {
            @point = cast<GPoint>(this.pointList_GDPrimitiveDrawingLinesOnly.get(index - 1));
            @nextPoint = cast<GPoint>(this.pointList_GDPrimitiveDrawingLinesOnly.get(index));
            this.linePathAnimation_GDPrimitiveDrawingLinesOnly.paint(graphics, point, nextPoint, this.NULL_ALLBINARY_LAYER_GDPrimitiveDrawingLinesOnly);
        }
    }
    

    void paintThreedXYZ(Graphics@ graphics, int x, int y, int z)
    {
    }
}

