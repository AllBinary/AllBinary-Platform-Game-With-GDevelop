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
using FrameUtil = org.allbinary.math.FrameUtil;

namespace org.allbinary.game.layer;

public class ResetRotationAnimationBehavior : ResetAnimationBehavior
{
    private static readonly ResetRotationAnimationBehavior instance = new ResetRotationAnimationBehavior();
    public new static ResetRotationAnimationBehavior getInstance()
    {
        return ResetRotationAnimationBehavior.instance;
    }

    private readonly FrameUtil frameUtil = FrameUtil.getInstance();
    public override void resetAnimation(IndexedAnimation[] indexedAnimationInterfaceArray, int animationIndex)
    {
        indexedAnimationInterfaceArray[animationIndex].setFrame(this.frameUtil.getFrameForAngle(unchecked(((short) 0)), 1));
    }

}

