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
// import org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.animation.image.GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.game.resource.ResourceInitialization

@global export class GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization extends ResourceInitialization {

    jclassName(): string {
        return "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization";
    }
    

    jinit_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_0(): GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization {
        if (JThrowable.pending !== null) return this;
        super.jinit_ResourceInitialization_0();
        return this;
    }
    

    init(): void {
        if (JThrowable.pending !== null) return;
        let featuredAnimationInterfaceFactoryInterfaceFactory: FeaturedAnimationInterfaceFactoryInterfaceFactory | null = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance(); if (JThrowable.pending !== null) return;
        featuredAnimationInterfaceFactoryInterfaceFactory!.add(new GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS)); if (JThrowable.pending !== null) return;
        featuredAnimationInterfaceFactoryInterfaceFactory!.add(new GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_0()); if (JThrowable.pending !== null) return;
    }
}

