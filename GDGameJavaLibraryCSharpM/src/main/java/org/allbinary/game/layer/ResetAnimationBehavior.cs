/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
using IndexedAnimation = org.allbinary.animation.IndexedAnimation;
//using LogUtil = org.allbinary.logic.communication.log.LogUtil;
//using StringMaker = org.allbinary.logic.@string.StringMaker;
//using FrameUtil = org.allbinary.math.FrameUtil;
//using CommonStrings = org.allbinary.@string.CommonStrings;

namespace org.allbinary.game.layer;

public class ResetAnimationBehavior
{
    private static readonly ResetAnimationBehavior instance = new ResetAnimationBehavior();
    public static ResetAnimationBehavior getInstance()
    {
        return ResetAnimationBehavior.instance;
    }

    public virtual void resetAnimation(IndexedAnimation[] indexedAnimationInterfaceArray, int animationIndex)
    {
        indexedAnimationInterfaceArray[animationIndex].setFrame(0);
    }

}

