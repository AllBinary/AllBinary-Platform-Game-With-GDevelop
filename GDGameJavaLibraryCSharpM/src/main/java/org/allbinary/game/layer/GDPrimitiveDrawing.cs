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
//using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using CircularIndexUtil = org.allbinary.util.CircularIndexUtil;

namespace org.allbinary.game.layer;

public class GDPrimitiveDrawing : Animation
{
    public readonly LogUtil logUtil;
    public readonly BasicArrayList[] animationListArray;
    private readonly CircularIndexUtil circularIndexUtil;
    public readonly BasicArrayList colorAnimationInUseList;
    public readonly BasicArrayList colorAnimationCacheList;
    public readonly BasicArrayList aRetangleFilledAnimationInUseList;
    public readonly BasicArrayList aRetangleFilledAnimationCacheList;
    public BasicArrayList animationList;
    public override void nextFrame()
    {
        this.animationList = this.animationListArray[this.circularIndexUtil.getIndex()];
        this.circularIndexUtil.next();
        this.animationListArray[this.circularIndexUtil.getIndex()].clear();
        this.colorAnimationCacheList.addAllList(this.colorAnimationInUseList);
        this.colorAnimationInUseList.clear();
        this.aRetangleFilledAnimationCacheList.addAllList(this.aRetangleFilledAnimationInUseList);
        this.aRetangleFilledAnimationInUseList.clear();
    }

    public virtual void addFillColor(BasicColor basicColor)
    {
        if (this.colorAnimationCacheList.size() == 0) {
            Animation colorAnimation_swtLocal1 = new Animation();
            colorAnimation_swtLocal1.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(colorAnimation_swtLocal1);
            this.colorAnimationInUseList.add(colorAnimation_swtLocal1);
        } else {
            Animation colorAnimation_swtLocal0 = ((Animation) this.colorAnimationCacheList.removeAt(this.colorAnimationCacheList.size() - 1));
            colorAnimation_swtLocal0.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(colorAnimation_swtLocal0);
            this.colorAnimationInUseList.add(colorAnimation_swtLocal0);
        }
    }

    public virtual void addFillRectangle(int x, int y, int x2, int y2)
    {
        if (this.aRetangleFilledAnimationCacheList.size() == 0) {
            ARectangleFilledAnimation rectangleFilledAnimation_swtLocal3 = new ARectangleFilledAnimation();
            rectangleFilledAnimation_swtLocal3.x = x;
            rectangleFilledAnimation_swtLocal3.y = y;
            rectangleFilledAnimation_swtLocal3.setWidth(x2 - x);
            rectangleFilledAnimation_swtLocal3.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(rectangleFilledAnimation_swtLocal3);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation_swtLocal3);
        } else {
            ARectangleFilledAnimation rectangleFilledAnimation_swtLocal2 = ((ARectangleFilledAnimation) this.aRetangleFilledAnimationCacheList.removeAt(this.aRetangleFilledAnimationCacheList.size() - 1));
            rectangleFilledAnimation_swtLocal2.x = x;
            rectangleFilledAnimation_swtLocal2.y = y;
            rectangleFilledAnimation_swtLocal2.setWidth(x2 - x);
            rectangleFilledAnimation_swtLocal2.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(rectangleFilledAnimation_swtLocal2);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation_swtLocal2);
        }
    }

    public override void paintXY(Graphics graphics, int x, int y)
    {
        BasicArrayList animationList = this.animationList;
        int size = animationList.size();
        for (int index = 0; index < size; index++) {
            (((Animation) animationList.get(index))).paintXY(graphics, x, y);
        }
    }

    public override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
        BasicArrayList animationList = this.animationList;
        int size = animationList.size();
        Animation animation = null;
        for (int index = 0; index < size; index++) {
            animation = ((Animation) animationList.get(index));
            animation.paintThreedXYZ(graphics, x, y, z);
        }
    }

    public GDPrimitiveDrawing()
    {
        this.logUtil = LogUtil.getInstance();
        this.animationListArray = new BasicArrayList[] { new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD() };
        this.circularIndexUtil = CircularIndexUtil.createInstance(this.animationListArray.Length);
        this.colorAnimationInUseList = new BasicArrayListD();
        this.colorAnimationCacheList = new BasicArrayListD();
        this.aRetangleFilledAnimationInUseList = new BasicArrayListD();
        this.aRetangleFilledAnimationCacheList = new BasicArrayListD();
        this.animationList = this.animationListArray[this.animationListArray.Length - 1];
    }

}

