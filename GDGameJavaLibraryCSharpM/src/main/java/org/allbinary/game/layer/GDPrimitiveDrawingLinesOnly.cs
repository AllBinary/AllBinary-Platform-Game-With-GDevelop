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
using GPoint = org.allbinary.graphics.GPoint;
using PointFactory = org.allbinary.graphics.PointFactory;
using BasicColor = org.allbinary.graphics.color.BasicColor;
using AllBinaryLayer = org.allbinary.layer.AllBinaryLayer;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;

namespace org.allbinary.game.layer;

public class GDPrimitiveDrawingLinesOnly : Animation
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly PointFactory pointFactory = PointFactory.getInstance();
    private readonly AllBinaryLayer NULL_ALLBINARY_LAYER = AllBinaryLayer.NULL_ALLBINARY_LAYER;
    private readonly Animation colorAnimation = new Animation();
    private readonly LinePathAnimation linePathAnimation = new LinePathAnimation();
    private readonly BasicArrayList pointList = new BasicArrayListD();
    public override void nextFrame()
    {
    }

    public virtual void clear()
    {
        this.pointList.clear();
    }

    public virtual void addFillColor(BasicColor basicColor)
    {
        this.colorAnimation.setBasicColorP(basicColor);
    }

    public virtual void addLineV2(int x, int y, int x2, int y2, int thickness)
    {
        this.pointList.add(this.pointFactory.createXY(x, y));
        this.pointList.add(this.pointFactory.createXY(x2, y2));
    }

    public override void paintXY(Graphics graphics, int x, int y)
    {
        this.colorAnimation.paintXY(graphics, x, y);
        int size = this.pointList.size();
        GPoint point = null;
        GPoint nextPoint = null;
        for (int index = 1; index < size; index += 2) {
            point = ((GPoint) this.pointList.get(index - 1));
            nextPoint = ((GPoint) this.pointList.get(index));
            this.linePathAnimation.paint(graphics, point, nextPoint, this.NULL_ALLBINARY_LAYER);
        }
    }

    public override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
    }

}

