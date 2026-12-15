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
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.layer.behavior;

public class DraggableBehavior : GDBehavior
{
    private static readonly DraggableBehavior instance = new DraggableBehavior();
    public static DraggableBehavior getInstance()
    {
        return DraggableBehavior.instance;
    }

    private DraggableBehavior()
    {
    }

    public override bool process(BasicArrayList gameLayerList, int index, Graphics graphics)
    {
        return false;
    }

}

