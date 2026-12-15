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
using AnimationBehavior = org.allbinary.animation.AnimationBehavior;
using SpecialAnimation = org.allbinary.animation.special.SpecialAnimation;

namespace org.allbinary.game.canvas;

public class GDSpecialAnimation : SpecialAnimation
{
    public GDSpecialAnimation() : base(AnimationBehavior.getInstance())
    {
        // Constructor invocation emitted in the initializer.
    }

    public virtual GDSceneGlobals getGlobals()
    {
        throw new SystemException();
    }

}

