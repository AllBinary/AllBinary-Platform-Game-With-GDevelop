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

class GDRectOnlyPrimitiveDrawing : Animation
{
    LogUtil@ logUtil;
    ARectangleFilledAnimation@ rectangleFilledAnimation_GDRectOnlyPrimitiveDrawing;
    int x;
    int y;

    // Java field initializers run after the super constructor
    void jfields_GDRectOnlyPrimitiveDrawing()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.rectangleFilledAnimation_GDRectOnlyPrimitiveDrawing = ARectangleFilledAnimation().jinit_ARectangleFilledAnimation();
    
    
    }

    GDRectOnlyPrimitiveDrawing@ jinit_GDRectOnlyPrimitiveDrawing()
    {
        this.jinit_Animation();
        this.jfields_GDRectOnlyPrimitiveDrawing();
        return this;
    }
    

    void nextFrame()
    {
    }
    

    void addFillColor(BasicColor@ basicColor)
    {
        this.rectangleFilledAnimation_GDRectOnlyPrimitiveDrawing.setBasicColorP(basicColor);
    }
    

    void addFillRectangle(int x, int y, int x2, int y2)
    {
        this.rectangleFilledAnimation_GDRectOnlyPrimitiveDrawing.x = x;
        this.rectangleFilledAnimation_GDRectOnlyPrimitiveDrawing.y = y;
        this.rectangleFilledAnimation_GDRectOnlyPrimitiveDrawing.setWidth(x2 - x);
        this.rectangleFilledAnimation_GDRectOnlyPrimitiveDrawing.setHeight(y2 - y);
    }
    

    void paintXY(Graphics@ graphics, int x, int y)
    {
        this.rectangleFilledAnimation_GDRectOnlyPrimitiveDrawing.paintXY(graphics, this.x, this.y);
    }
    

    void paintThreedXYZ(Graphics@ graphics, int x, int y, int z)
    {
    }
}

