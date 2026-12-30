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
// package org.allbinary.game.init
// import org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.animation.image.GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.game.resource.ResourceInitialization
// import org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.input.motion.button.TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory

@global export class GDGameJ2MEAnimationInterfaceFactoryResourceInitialization extends ResourceInitialization {

    jclassName(): string {
        return "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryResourceInitialization";
    }
    

    jinit_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_0(): GDGameJ2MEAnimationInterfaceFactoryResourceInitialization {
        if (JThrowable.pending !== null) return this;
        super.jinit_ResourceInitialization_0();
        return this;
    }
    

    init(): void {
        if (JThrowable.pending !== null) return;
        jnp(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()).add(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.createFactory()); if (JThrowable.pending !== null) return;
        jnp(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()).add(new GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_1(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS)); if (JThrowable.pending !== null) return;
        jnp(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()).add(new TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory().jinit_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory_0()); if (JThrowable.pending !== null) return;
        jnp(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()).add(new GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_0()); if (JThrowable.pending !== null) return;
    }
}

