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
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using PathFindingLayerInterface = org.allbinary.game.layer.PathFindingLayerInterface;
using GDObject = org.allbinary.game.layout.GDObject;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.layer.behavior;

public class PathFindingBehavior : GDBehavior
{
    private static readonly PathFindingBehavior instance = new PathFindingBehavior();
    public static PathFindingBehavior getInstance()
    {
        return PathFindingBehavior.instance;
    }

    private PathFindingBehavior()
    {
    }

    public override bool process(BasicArrayList gameLayerList, int index, Graphics graphics)
    {
        GDGameLayer gameLayer = ((GDGameLayer) gameLayerList.get(index));
        GDObject gdObject = gameLayer.gdObject;
        if (gdObject == null) {
            return false;
        }
        return false;
    }

    // throws Exception
    public virtual void setTarget(GDGameLayer sourceGameLayer, GDGameLayer targetGameLayer, int x, int y)
    {
        targetGameLayer.setAllBinaryGameLayerManager(sourceGameLayer.allBinaryGameLayerManagerP);
        PathFindingLayerInterface pathFindingLayerInterface = (((PathFindingLayerInterface) sourceGameLayer));
        pathFindingLayerInterface.setTarget(((PathFindingLayerInterface) targetGameLayer));
    }

}

