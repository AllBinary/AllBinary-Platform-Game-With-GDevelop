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

class GDPrimitiveDrawing : Animation
{
    LogUtil@ logUtil;
    BasicArrayList@[]@ animationListArray;
    CircularIndexUtil@ circularIndexUtil_GDPrimitiveDrawing;
    BasicArrayList@ colorAnimationInUseList;
    BasicArrayList@ colorAnimationCacheList;
    BasicArrayList@ aRetangleFilledAnimationInUseList;
    BasicArrayList@ aRetangleFilledAnimationCacheList;
    BasicArrayList@ animationList;

    // Java field initializers run after the super constructor
    void jfields_GDPrimitiveDrawing()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.animationListArray = array<BasicArrayList@> = {BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD()};
    @this.circularIndexUtil_GDPrimitiveDrawing = CircularIndexUtil::createInstance(int(this.animationListArray.length()));
    @this.colorAnimationInUseList = BasicArrayListD().jinit_BasicArrayListD();
    @this.colorAnimationCacheList = BasicArrayListD().jinit_BasicArrayListD();
    @this.aRetangleFilledAnimationInUseList = BasicArrayListD().jinit_BasicArrayListD();
    @this.aRetangleFilledAnimationCacheList = BasicArrayListD().jinit_BasicArrayListD();
    @this.animationList = this.animationListArray[int(this.animationListArray.length()) - 1];
    }

    GDPrimitiveDrawing@ jinit_GDPrimitiveDrawing()
    {
        this.jinit_Animation();
        this.jfields_GDPrimitiveDrawing();
        return this;
    }
    

    void nextFrame()
    {
        @this.animationList = this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()];
        this.circularIndexUtil_GDPrimitiveDrawing.next();
        this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()].clear();
        this.colorAnimationCacheList.addAllList(this.colorAnimationInUseList);
        this.colorAnimationInUseList.clear();
        this.aRetangleFilledAnimationCacheList.addAllList(this.aRetangleFilledAnimationInUseList);
        this.aRetangleFilledAnimationInUseList.clear();
    }
    

    void addFillColor(BasicColor@ basicColor)
    {
        if (this.colorAnimationCacheList.size() == 0) {
            Animation@ colorAnimation = Animation().jinit_Animation();
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()].add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        } else {
            Animation@ colorAnimation = cast<Animation>(this.colorAnimationCacheList.removeAt(this.colorAnimationCacheList.size() - 1));
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()].add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        }
    }
    

    void addFillRectangle(int x, int y, int x2, int y2)
    {
        if (this.aRetangleFilledAnimationCacheList.size() == 0) {
            ARectangleFilledAnimation@ rectangleFilledAnimation = ARectangleFilledAnimation().jinit_ARectangleFilledAnimation();
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth(x2 - x);
            rectangleFilledAnimation.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()].add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        } else {
            ARectangleFilledAnimation@ rectangleFilledAnimation = cast<ARectangleFilledAnimation>(this.aRetangleFilledAnimationCacheList.removeAt(this.aRetangleFilledAnimationCacheList.size() - 1));
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth(x2 - x);
            rectangleFilledAnimation.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()].add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        }
    }
    

    void paintXY(Graphics@ graphics, int x, int y)
    {
        BasicArrayList@ animationList = this.animationList;
        int size = animationList.size();
        for (int index = 0; index < size; index++) {
            (cast<Animation>(animationList.get(index))).paintXY(graphics, x, y);
        }
    }
    

    void paintThreedXYZ(Graphics@ graphics, int x, int y, int z)
    {
        BasicArrayList@ animationList = this.animationList;
        int size = animationList.size();
        Animation@ animation;
        for (int index = 0; index < size; index++) {
            @animation = cast<Animation>(animationList.get(index));
            animation.paintThreedXYZ(graphics, x, y, z);
        }
    }
}

