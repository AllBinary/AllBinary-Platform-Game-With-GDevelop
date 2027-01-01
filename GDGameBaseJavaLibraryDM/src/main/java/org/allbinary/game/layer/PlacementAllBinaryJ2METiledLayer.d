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
module org_allbinary_game_layer_PlacementAllBinaryJ2METiledLayer;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_game_TiledLayer;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_game_layer_AllBinaryJ2METiledLayer;

class PlacementAllBinaryJ2METiledLayer : org_allbinary_game_layer_AllBinaryJ2METiledLayer.AllBinaryJ2METiledLayer
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias TiledLayer = javax_microedition_lcdui_game_TiledLayer.TiledLayer;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias AllBinaryJ2METiledLayer = org_allbinary_game_layer_AllBinaryJ2METiledLayer.AllBinaryJ2METiledLayer;
    private int[] colorArray; alias colorArray_jfield = colorArray;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PlacementAllBinaryJ2METiledLayer()
{
    this.colorArray = jtyped(cast(int[])[BasicColorFactory.getInstance().RED.intValue(), BasicColorFactory.getInstance().GREEN.intValue(), BasicColorFactory.getInstance().YELLOW.intValue(), BasicColorFactory.getInstance().BLUE.intValue()]);
}
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryJ2METiledLayer.AllBinaryJ2METiledLayer, "setPosition") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryJ2METiledLayer.AllBinaryJ2METiledLayer, "setPosition").length > 0) alias setPosition = org_allbinary_game_layer_AllBinaryJ2METiledLayer.AllBinaryJ2METiledLayer.setPosition;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryJ2METiledLayer.AllBinaryJ2METiledLayer, "paint") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryJ2METiledLayer.AllBinaryJ2METiledLayer, "paint").length > 0) alias paint = org_allbinary_game_layer_AllBinaryJ2METiledLayer.AllBinaryJ2METiledLayer.paint;
    

    this(Integer dataId, TiledLayer tiledLayer, int[][] i_Map2DArray, int debugColor)
    {
        super(dataId, tiledLayer, i_Map2DArray, debugColor);
        this.jfields_PlacementAllBinaryJ2METiledLayer();
    }
    

    override void setPosition(int x, int y, int z)
    {
        super.setPosition(x, y, z);
    }
    

    override void paint(Graphics graphics)
    {
        super.paint(graphics);
    }
    

    void paintPlacementDebug(Graphics graphics)
    {
    }
}

