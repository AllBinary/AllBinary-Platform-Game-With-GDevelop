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

class PlacementAllBinaryJ2METiledLayer : AllBinaryJ2METiledLayer
{
    int[]@ colorArray_PlacementAllBinaryJ2METiledLayer;

    // Java field initializers run after the super constructor
    void jfields_PlacementAllBinaryJ2METiledLayer()
    {
    @this.colorArray_PlacementAllBinaryJ2METiledLayer = array<int> = {BasicColorFactory::getInstance().RED.intValue(), BasicColorFactory::getInstance().GREEN.intValue(), BasicColorFactory::getInstance().YELLOW.intValue(), BasicColorFactory::getInstance().BLUE.intValue()};
    }
    

    PlacementAllBinaryJ2METiledLayer@ jinit_PlacementAllBinaryJ2METiledLayer(JInteger@ dataId, TiledLayer@ tiledLayer, int[]@[]@ i_Map2DArray, int debugColor)
    {
        this.jinit_AllBinaryJ2METiledLayer(dataId, tiledLayer, i_Map2DArray, debugColor);
        this.jfields_PlacementAllBinaryJ2METiledLayer();
        return this;
    }
    

    void setPosition(int x, int y, int z)
    {
        AllBinaryJ2METiledLayer::setPosition(x, y, z);
    }
    

    void paint(Graphics@ graphics)
    {
        AllBinaryJ2METiledLayer::paint(graphics);
    }
    

    void paintPlacementDebug(Graphics@ graphics)
    {
    }
}

