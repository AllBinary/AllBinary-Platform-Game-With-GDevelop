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
using GDAnimationBehaviorBase = org.allbinary.game.layer.GDAnimationBehaviorBase;
using GDAnimationBehaviorBaseFactory = org.allbinary.game.layer.GDAnimationBehaviorBaseFactory;

namespace org.allbinary.game.layer.form;

public class GDTextInputAnimationBehaviorFactory : GDAnimationBehaviorBaseFactory
{
    private static readonly GDTextInputAnimationBehaviorFactory instance = new GDTextInputAnimationBehaviorFactory();
    public new static GDTextInputAnimationBehaviorFactory getInstance()
    {
        return GDTextInputAnimationBehaviorFactory.instance;
    }

    public override GDAnimationBehaviorBase create()
    {
        return new GDTextInputAnimationBehavior();
    }

}

