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
module org_allbinary_game_layer_GDPrimitiveDrawing;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_vector_ARectangleFilledAnimation;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_CircularIndexUtil;

class GDPrimitiveDrawing : org_allbinary_animation_Animation.Animation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias ARectangleFilledAnimation = org_allbinary_animation_vector_ARectangleFilledAnimation.ARectangleFilledAnimation;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    LogUtil logUtil;
    BasicArrayList[] animationListArray;
    private CircularIndexUtil circularIndexUtil;
    BasicArrayList colorAnimationInUseList;
    BasicArrayList colorAnimationCacheList;
    BasicArrayList aRetangleFilledAnimationInUseList;
    BasicArrayList aRetangleFilledAnimationCacheList;
    BasicArrayList animationList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDPrimitiveDrawing()
{
    this.logUtil = LogUtil.getInstance();
    this.animationListArray = jtyped(cast(BasicArrayList[])[new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD()]);
    this.circularIndexUtil = CircularIndexUtil.createInstance(cast(int) this.animationListArray.length);
    this.colorAnimationInUseList = new BasicArrayListD();
    this.colorAnimationCacheList = new BasicArrayListD();
    this.aRetangleFilledAnimationInUseList = new BasicArrayListD();
    this.aRetangleFilledAnimationCacheList = new BasicArrayListD();
    this.animationList = this.animationListArray[cast(int) this.animationListArray.length - 1];
}

this()
{
    this.jfields_GDPrimitiveDrawing();
}
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_Animation.Animation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintXY") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_Animation.Animation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintThreedXYZ") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintThreedXYZ").length > 0) alias paintThreedXYZ = org_allbinary_animation_Animation.Animation.paintThreedXYZ;
    

    override void nextFrame()
    {
        this.animationList = this.animationListArray[this.circularIndexUtil.getIndex()];
        this.circularIndexUtil.next();
        this.animationListArray[this.circularIndexUtil.getIndex()].clear();
        this.colorAnimationCacheList.addAllList(this.colorAnimationInUseList);
        this.colorAnimationInUseList.clear();
        this.aRetangleFilledAnimationCacheList.addAllList(this.aRetangleFilledAnimationInUseList);
        this.aRetangleFilledAnimationInUseList.clear();
    }
    

    void addFillColor(BasicColor basicColor)
    {
        if (this.colorAnimationCacheList.size() == 0) {
            Animation colorAnimation = new Animation();
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        } else {
            Animation colorAnimation = jcast!(Animation)(this.colorAnimationCacheList.removeAt(this.colorAnimationCacheList.size() - 1));
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        }
    }
    

    void addFillRectangle(int x, int y, int x2, int y2)
    {
        if (this.aRetangleFilledAnimationCacheList.size() == 0) {
            ARectangleFilledAnimation rectangleFilledAnimation = new ARectangleFilledAnimation();
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth(x2 - x);
            rectangleFilledAnimation.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        } else {
            ARectangleFilledAnimation rectangleFilledAnimation = jcast!(ARectangleFilledAnimation)(this.aRetangleFilledAnimationCacheList.removeAt(this.aRetangleFilledAnimationCacheList.size() - 1));
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth(x2 - x);
            rectangleFilledAnimation.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        }
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        BasicArrayList animationList = this.animationList;
        int size = animationList.size();
        for (int index = 0; index < size; index++) {
            (jcast!(Animation)(animationList.get(index))).paintXY(graphics, x, y);
        }
    }
    

    override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
        BasicArrayList animationList = this.animationList;
        int size = animationList.size();
        Animation animation;
        for (int index = 0; index < size; index++) {
            animation = jcast!(Animation)(animationList.get(index));
            animation.paintThreedXYZ(graphics, x, y, z);
        }
    }
}

