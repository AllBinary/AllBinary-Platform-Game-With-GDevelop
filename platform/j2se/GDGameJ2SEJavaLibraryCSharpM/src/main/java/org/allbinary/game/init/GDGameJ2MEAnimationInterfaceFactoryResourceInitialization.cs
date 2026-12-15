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
using GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory = org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory;
using GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory = org.allbinary.animation.image.GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory;
using FeaturedAnimationInterfaceFactoryInterfaceFactory = org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory;
using ResourceInitialization = org.allbinary.game.resource.ResourceInitialization;
//using TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory = org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory;
//using TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory = org.allbinary.input.motion.button.TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory;

namespace org.allbinary.game.init;

public class GDGameJ2MEAnimationInterfaceFactoryResourceInitialization : ResourceInitialization
{
    public GDGameJ2MEAnimationInterfaceFactoryResourceInitialization()
    {
    }

    // throws Exception
    public override void init()
    {
        FeaturedAnimationInterfaceFactoryInterfaceFactory featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance();
        featuredAnimationInterfaceFactoryInterfaceFactory.add(new GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS));
        featuredAnimationInterfaceFactoryInterfaceFactory.add(new GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory());
    }

}

