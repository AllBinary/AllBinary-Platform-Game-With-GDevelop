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
using FeaturedAnimationInterfaceFactoryInterfaceFactory = org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory;
using ResourceInitialization = org.allbinary.game.resource.ResourceInitialization;
using GDGameStaticInitializer = org.allbinary.game.init.GDGameStaticInitializer;

namespace org.allbinary.game.init;

public class J2MEGDGameStaticInitializer : GDGameStaticInitializer
{
    public J2MEGDGameStaticInitializer(ResourceInitialization[] resourceInitializationArray, int portion) : base(resourceInitializationArray, portion)
    {
        // Constructor invocation emitted in the initializer.
    }

    // throws Exception
    public virtual void initFeatureResources()
    {
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(new GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS));
    }

}

