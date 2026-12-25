package org.allbinary.game.init;

import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.animation.image.GDGameEarlyResourcesOpenGLThreedBasedAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.animation.image.GDGameGameResourcesOpenGLThreedBasedAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.animation.image.GDGameOpenGLThreedBasedAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.game.resource.ResourceInitialization;

/**
 * Start of the game parts in the browser: the 3D animations of the desktop without its file and touch resources.
 */
public class GDGameStaticInitializerFactory extends BasicBuildGameInitializerFactory
{
    private static final GameInitializationInterface STATIC = new GDGameStaticInitializer(
        new ResourceInitialization[] {
            new ResourceInitialization(),
            new GDGameResourceInitialization(),
            new ResourceInitialization()
            {
                @Override
                public void init() throws Exception
                {
                    FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(
                        new GDGameEarlyResourcesOpenGLThreedBasedAnimationInterfaceFactoryInterfaceFactory());
                }
            },
            new ResourceInitialization()
            {
                @Override
                public void init() throws Exception
                {
                    final FeaturedAnimationInterfaceFactoryInterfaceFactory factory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance();
                    factory.add(new GDGameGameResourcesOpenGLThreedBasedAnimationInterfaceFactoryInterfaceFactory());
                    factory.add(new GDGameOpenGLThreedBasedAnimationInterfaceFactoryInterfaceFactory());
                }
            }
        }, 15);

    @Override
    public GameInitializationInterface getInstance()
    {
        return GDGameStaticInitializerFactory.STATIC;
    }
}
