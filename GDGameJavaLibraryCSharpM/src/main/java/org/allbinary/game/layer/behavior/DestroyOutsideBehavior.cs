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
using GDUtil = org.allbinary.game.layout.GDUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.layer.behavior;

public class DestroyOutsideBehavior : GDBehavior
{
    private readonly GDUtil gdUtil = GDUtil.getInstance();
    public override bool process(BasicArrayList gameLayerList, int index, Graphics graphics)
    {
        return this.process(gameLayerList, index, graphics, 0);
    }

    public virtual bool process(BasicArrayList gameLayerList, int index, Graphics graphics, double border)
    {
        return this.process(gameLayerList, index, graphics, border, this.SceneWindowWidth(), this.SceneWindowHeight());
    }

    public virtual bool process(BasicArrayList gameLayerList, int index, Graphics graphics, double border, int sceneWidth, int sceneHeight)
    {
        GDGameLayer gameLayer = ((GDGameLayer) gameLayerList.get(index));
        GDObject gdObject = gameLayer.gdObject;
        if (gdObject == null) {
            return false;
        }
        if (gdObject.xP > sceneWidth + gdObject.Width(graphics) + border) {
            return true;
        }
        if (gdObject.yP > sceneHeight + gdObject.Height(graphics) + border) {
            return true;
        }
        if (gdObject.yP + gdObject.Height(graphics) < -border) {
            return true;
        }
        if (gdObject.xP + gdObject.Width(graphics) < -border) {
            return true;
        }
        return false;
    }

    public virtual int SceneWindowWidth()
    {
        return this.gdUtil.SceneWindowWidth();
    }

    public virtual int SceneWindowHeight()
    {
        return this.gdUtil.SceneWindowHeight();
    }

}

