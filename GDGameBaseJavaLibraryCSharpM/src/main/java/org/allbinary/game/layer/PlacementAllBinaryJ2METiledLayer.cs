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

using System;
using System.Linq;
using Graphics = javax.microedition.lcdui.Graphics;
using TiledLayer = javax.microedition.lcdui.game.TiledLayer;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;

namespace org.allbinary.game.layer;

public class PlacementAllBinaryJ2METiledLayer : AllBinaryJ2METiledLayer
{
    public PlacementAllBinaryJ2METiledLayer(int? dataId, TiledLayer tiledLayer, int[][] i_Map2DArray, int debugColor) : base(dataId, tiledLayer, i_Map2DArray, debugColor)
    {
        this.colorArray = new int[] { global::java.lang.JavaNumber.intValue(BasicColorFactory.getInstance().RED), global::java.lang.JavaNumber.intValue(BasicColorFactory.getInstance().GREEN), global::java.lang.JavaNumber.intValue(BasicColorFactory.getInstance().YELLOW), global::java.lang.JavaNumber.intValue(BasicColorFactory.getInstance().BLUE) };
        // Constructor invocation emitted in the initializer.
    }

    public override void setPosition(int x, int y, int z)
    {
        base.setPosition(x, y, z);
    }

    public override void paint(Graphics graphics)
    {
        base.paint(graphics);
    }

    private readonly int[] colorArray;
    public virtual void paintPlacementDebug(Graphics graphics)
    {
    }

}

