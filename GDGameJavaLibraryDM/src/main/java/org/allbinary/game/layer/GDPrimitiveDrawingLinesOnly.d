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
module org_allbinary_game_layer_GDPrimitiveDrawingLinesOnly;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_layer_LinePathAnimation;

class GDPrimitiveDrawingLinesOnly : org_allbinary_animation_Animation.Animation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias LinePathAnimation = org_allbinary_game_layer_LinePathAnimation.LinePathAnimation;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    private PointFactory pointFactory; alias pointFactory_jfield = pointFactory;
    private AllBinaryLayer NULL_ALLBINARY_LAYER; alias NULL_ALLBINARY_LAYER_jfield = NULL_ALLBINARY_LAYER;
    private Animation colorAnimation; alias colorAnimation_jfield = colorAnimation;
    private LinePathAnimation linePathAnimation; alias linePathAnimation_jfield = linePathAnimation;
    private BasicArrayList pointList; alias pointList_jfield = pointList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDPrimitiveDrawingLinesOnly()
{
    this.logUtil = LogUtil.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.NULL_ALLBINARY_LAYER = AllBinaryLayer.NULL_ALLBINARY_LAYER;
    this.colorAnimation = new Animation();
    this.linePathAnimation = new LinePathAnimation();
    this.pointList = new BasicArrayListD();
}

this()
{
    this.jfields_GDPrimitiveDrawingLinesOnly();
}
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_Animation.Animation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintXY") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_Animation.Animation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintThreedXYZ") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintThreedXYZ").length > 0) alias paintThreedXYZ = org_allbinary_animation_Animation.Animation.paintThreedXYZ;
    

    override void nextFrame()
    {
    }
    

    void clear()
    {
        this.pointList.clear();
    }
    

    void addFillColor(BasicColor basicColor)
    {
        this.colorAnimation.setBasicColorP(basicColor);
    }
    

    void addLineV2(int x, int y, int x2, int y2, int thickness)
    {
        this.pointList.add(this.pointFactory.createXY(x, y));
        this.pointList.add(this.pointFactory.createXY(x2, y2));
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.colorAnimation.paintXY(graphics, x, y);
        int size = this.pointList.size();
        GPoint point;
        GPoint nextPoint;
        for (int index = 1; index < size; index += 2) {
            point = jcast!(GPoint)(this.pointList.get(index - 1));
            nextPoint = jcast!(GPoint)(this.pointList.get(index));
            this.linePathAnimation.paint(graphics, point, nextPoint, this.NULL_ALLBINARY_LAYER);
        }
    }
    

    override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
    }
}

