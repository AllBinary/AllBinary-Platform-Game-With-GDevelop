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
package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.game.TiledLayer;
import org.allbinary.graphics.color.BasicColorFactory;

class PlacementAllBinaryJ2METiledLayer extends AllBinaryJ2METiledLayer {
    public function new(dataId : Null<Int>, tiledLayer : TiledLayer, i_Map2DArray : haxe.ds.Vector<haxe.ds.Vector<Int>>, debugColor : Int) {
        super(dataId, tiledLayer, i_Map2DArray, debugColor);
        this.colorArray = haxe.ds.Vector.fromArrayCopy(([jre.lang.JavaObject.intValue(BasicColorFactory.getInstance().RED), jre.lang.JavaObject.intValue(BasicColorFactory.getInstance().GREEN), jre.lang.JavaObject.intValue(BasicColorFactory.getInstance().YELLOW), jre.lang.JavaObject.intValue(BasicColorFactory.getInstance().BLUE)] : Array<Int>));
    }

    public override function setPosition(x : Int, y : Int, z : Int) : Void {
        super.setPosition(x, y, z);
    }

    public override function paint(graphics : Graphics) : Void {
        super.paint(graphics);
    }

    private final colorArray : haxe.ds.Vector<Int>;
    public function paintPlacementDebug(graphics : Graphics) : Void {
    }

}

