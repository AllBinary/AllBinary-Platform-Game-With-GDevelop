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

public class GDSingleAnimationBehaviorFactory : GDAnimationBehaviorBaseFactory
{
    private static readonly GDSingleAnimationBehaviorFactory instance = new GDSingleAnimationBehaviorFactory();
    public new static GDAnimationBehaviorBaseFactory getInstance()
    {
        return GDSingleAnimationBehaviorFactory.instance;
    }

    public override GDAnimationBehaviorBase create()
    {
        return new GDSingleAnimationBehavior();
    }

}

