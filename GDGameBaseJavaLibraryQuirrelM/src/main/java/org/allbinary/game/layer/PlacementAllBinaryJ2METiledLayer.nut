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

::PlacementAllBinaryJ2METiledLayer <- class(::AllBinaryJ2METiledLayer) {
    static jclassname = "PlacementAllBinaryJ2METiledLayer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    colorArray = null;

    function initFields_PlacementAllBinaryJ2METiledLayer() {
        this.colorArray = [::jcall(::BasicColorFactory.getInstance_0().RED, "intValue_0"), ::jcall(::BasicColorFactory.getInstance_0().GREEN, "intValue_0"), ::jcall(::BasicColorFactory.getInstance_0().YELLOW, "intValue_0"), ::jcall(::BasicColorFactory.getInstance_0().BLUE, "intValue_0")];
    }
    

    function jinit_PlacementAllBinaryJ2METiledLayer_4(dataId, tiledLayer, i_Map2DArray, debugColor) {
        ::AllBinaryJ2METiledLayer.jinit_AllBinaryJ2METiledLayer_4.call(this, dataId, tiledLayer, i_Map2DArray, debugColor);
        this.initFields_PlacementAllBinaryJ2METiledLayer();
        return this;
    }
    

    function setPosition_3(x, y, z) {
        ::AllBinaryJ2METiledLayer.setPosition_3.call(this, x, y, z);
    }
    

    function paint_1(graphics) {
        ::AllBinaryJ2METiledLayer.paint_1.call(this, graphics);
    }
    

    function paintPlacementDebug_1(graphics) {
    }
}


