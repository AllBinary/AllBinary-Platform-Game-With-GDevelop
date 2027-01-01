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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/game/TiledLayer.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryJ2METiledLayer.dart';

class PlacementAllBinaryJ2METiledLayer extends AllBinaryJ2METiledLayer {
    dynamic colorArray;

    // Java field initializers run after the base constructor
    void initFieldsPlacementAllBinaryJ2METiledLayer() {
    this.colorArray = jTagJavaArray('INT', <int>[BasicColorFactory.getInstance().RED.intValue(), BasicColorFactory.getInstance().GREEN.intValue(), BasicColorFactory.getInstance().YELLOW.intValue(), BasicColorFactory.getInstance().BLUE.intValue()]);
    }
    

    PlacementAllBinaryJ2METiledLayer(int dataId, TiledLayer tiledLayer, List<List<int>?> i_Map2DArray, int debugColor) : super(dataId, tiledLayer, i_Map2DArray, debugColor) {
        this.initFieldsPlacementAllBinaryJ2METiledLayer();
        
    }
    

    @override
    void setPosition(int x, int y, int z) {
        super.setPosition(x, y, z);
    }
    

    @override
    void paint([dynamic graphics = jnone]) {
        super.paint(graphics);
    }
    

    void paintPlacementDebug(Graphics graphics) {
    }
}

