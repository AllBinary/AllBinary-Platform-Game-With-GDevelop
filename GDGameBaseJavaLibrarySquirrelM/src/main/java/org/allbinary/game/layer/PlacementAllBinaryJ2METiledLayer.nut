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

class PlacementAllBinaryJ2METiledLayer extends ::AllBinaryJ2METiledLayer {
    static jclassname = "PlacementAllBinaryJ2METiledLayer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    colorArray = null;

    function initFields_PlacementAllBinaryJ2METiledLayer() {
        this.colorArray = [::BasicColorFactory.getInstance_0().RED.intValue_0(), ::BasicColorFactory.getInstance_0().GREEN.intValue_0(), ::BasicColorFactory.getInstance_0().YELLOW.intValue_0(), ::BasicColorFactory.getInstance_0().BLUE.intValue_0()];
    }
    

    function jinit_PlacementAllBinaryJ2METiledLayer_4(dataId, tiledLayer, i_Map2DArray, debugColor) {
        base.jinit_AllBinaryJ2METiledLayer_4(dataId, tiledLayer, i_Map2DArray, debugColor);
        this.initFields_PlacementAllBinaryJ2METiledLayer();
        return this;
    }
    

    function setPosition_3(x, y, z) {
        base.setPosition_3(x, y, z);
    }
    

    function paint_1(graphics) {
        base.paint_1(graphics);
    }
    

    function paintPlacementDebug_1(graphics) {
    }
}


