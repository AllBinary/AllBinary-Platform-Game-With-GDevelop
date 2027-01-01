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
module org_allbinary_game_layer_GDRectOnlyPrimitiveDrawing;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_vector_ARectangleFilledAnimation;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_logic_communication_log_LogUtil;

class GDRectOnlyPrimitiveDrawing : org_allbinary_animation_Animation.Animation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias ARectangleFilledAnimation = org_allbinary_animation_vector_ARectangleFilledAnimation.ARectangleFilledAnimation;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    private ARectangleFilledAnimation rectangleFilledAnimation; alias rectangleFilledAnimation_jfield = rectangleFilledAnimation;
    int x; alias x_jfield = x;
    int y; alias y_jfield = y;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDRectOnlyPrimitiveDrawing()
{
    this.logUtil = LogUtil.getInstance();
    this.rectangleFilledAnimation = new ARectangleFilledAnimation();
}

this()
{
    this.jfields_GDRectOnlyPrimitiveDrawing();
}
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_Animation.Animation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintXY") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_Animation.Animation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintThreedXYZ") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintThreedXYZ").length > 0) alias paintThreedXYZ = org_allbinary_animation_Animation.Animation.paintThreedXYZ;
    

    override void nextFrame()
    {
    }
    

    void addFillColor(BasicColor basicColor)
    {
        this.rectangleFilledAnimation.setBasicColorP(basicColor);
    }
    

    void addFillRectangle(int x, int y, int x2, int y2)
    {
        this.rectangleFilledAnimation.x = x;
        this.rectangleFilledAnimation.y = y;
        this.rectangleFilledAnimation.setWidth(x2 - x);
        this.rectangleFilledAnimation.setHeight(y2 - y);
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.rectangleFilledAnimation.paintXY(graphics, this.x, this.y);
    }
    

    override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
    }
}

