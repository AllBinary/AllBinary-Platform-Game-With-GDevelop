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

namespace org.allbinary.game.layer;

public class GDSoftJoystickAnimationBehaviorBaseFactory : GDAnimationBehaviorBaseFactory
{
    private static readonly GDSoftJoystickAnimationBehaviorBaseFactory instance = new GDSoftJoystickAnimationBehaviorBaseFactory();
    public new static GDAnimationBehaviorBaseFactory getInstance()
    {
        return GDSoftJoystickAnimationBehaviorBaseFactory.instance;
    }

    public override GDAnimationBehaviorBase create()
    {
        return new GDSoftJoystickAnimationBehavior();
    }

}

