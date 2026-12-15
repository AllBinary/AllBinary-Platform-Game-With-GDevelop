/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
using GDObject = org.allbinary.game.layout.GDObject;
using GameTickDisplayInfoSingleton = org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.layer.behavior;

public class DestroyOutsideBehavior : GDBehavior
{
    private readonly GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    public override bool process(BasicArrayList gameLayerList, int index, Graphics graphics)
    {
        GDGameLayer gameLayer = ((GDGameLayer) gameLayerList.get(index));
        GDObject gdObject = gameLayer.gdObject;
        if (gdObject == null) {
            return false;
        }
        if (gdObject.xP > this.SceneWindowWidth() + gdObject.Width(graphics)) {
            return true;
        }
        if (gdObject.yP > this.SceneWindowHeight() + gdObject.Width(graphics)) {
            return true;
        }
        if (gdObject.yP < -gdObject.Width(graphics)) {
            return true;
        }
        if (gdObject.xP < -gdObject.Height(graphics)) {
            return true;
        }
        return false;
    }

    public virtual int SceneWindowWidth()
    {
        return this.gameTickDisplayInfoSingleton.getLastWidth();
    }

    public virtual int SceneWindowHeight()
    {
        return this.gameTickDisplayInfoSingleton.getLastHeight();
    }

}

