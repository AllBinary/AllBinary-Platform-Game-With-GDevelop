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

using System;
using System.Linq;
using Graphics = javax.microedition.lcdui.Graphics;
using Animation = org.allbinary.animation.Animation;
using ARectangleFilledAnimation = org.allbinary.animation.vector.ARectangleFilledAnimation;
using BasicColor = org.allbinary.graphics.color.BasicColor;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;

namespace org.allbinary.game.layer;

public class GDRectOnlyPrimitiveDrawing : Animation
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly ARectangleFilledAnimation rectangleFilledAnimation = new ARectangleFilledAnimation();
    public int x = 0;
    public int y = 0;
    public override void nextFrame()
    {
    }

    public virtual void addFillColor(BasicColor basicColor)
    {
        this.rectangleFilledAnimation.setBasicColorP(basicColor);
    }

    public virtual void addFillRectangle(int x, int y, int x2, int y2)
    {
        this.rectangleFilledAnimation.x = x;
        this.rectangleFilledAnimation.y = y;
        this.rectangleFilledAnimation.setWidth(x2 - x);
        this.rectangleFilledAnimation.setHeight(y2 - y);
    }

    public override void paintXY(Graphics graphics, int x, int y)
    {
        this.rectangleFilledAnimation.paintXY(graphics, this.x, this.y);
    }

    public override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
    }

}

