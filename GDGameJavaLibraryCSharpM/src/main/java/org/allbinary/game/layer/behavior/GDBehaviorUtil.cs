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

namespace org.allbinary.game.layer.behavior;

public class GDBehaviorUtil
{
    private static readonly GDBehaviorUtil instance = new GDBehaviorUtil();
    public static GDBehaviorUtil getInstance()
    {
        return GDBehaviorUtil.instance;
    }

    public readonly int PATHFINDING_BEHAVIOR_INDEX = 0;
    public readonly int DRAGGABLE_BEHAVIOR_INDEX = 1;
    public readonly int PHYSICS2_BEHAVIOR_INDEX = 2;
    public readonly int TOPDOWNMOVEMENT_BEHAVIOR_INDEX;
    public readonly int SPRITEPROJECTION_BEHAVIOR_INDEX;
    public readonly int MAX;
    public virtual GDBehavior getInstance(int index)
    {
        if (index == this.PATHFINDING_BEHAVIOR_INDEX) {
            return PathFindingBehavior.getInstance();
        } else if (index == this.DRAGGABLE_BEHAVIOR_INDEX) {
            return DraggableBehavior.getInstance();
        } else {
            throw new SystemException();
        }
    }

    public GDBehaviorUtil()
    {
        this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX = this.PHYSICS2_BEHAVIOR_INDEX + 1;
        this.SPRITEPROJECTION_BEHAVIOR_INDEX = this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1;
        this.MAX = this.SPRITEPROJECTION_BEHAVIOR_INDEX + 1;
    }

}

