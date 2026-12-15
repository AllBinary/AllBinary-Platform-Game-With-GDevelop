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
using CollidableCompositeLayer = org.allbinary.game.layer.CollidableCompositeLayer;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;

namespace org.allbinary.game.combat.destroy;

public class GDDestroyableSimpleBehavior : DestroyableSimpleBehavior
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    public GDDestroyableSimpleBehavior(CollidableCompositeLayer ownerLayer) : base(ownerLayer)
    {
        // Constructor invocation emitted in the initializer.
    }

    public override void setDestroyed(bool destroyed)
    {
        base.setDestroyed(destroyed);
    }

}

