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
// import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.game.resource.ResourceInitialization
// import org.allbinary.game.init.GDGameStaticInitializer

@global export class J2MEGDGameStaticInitializer extends GDGameStaticInitializer {

    jclassName(): string {
        return "org.allbinary.game.init.J2MEGDGameStaticInitializer";
    }
    

    jinit_J2MEGDGameStaticInitializer_2(resourceInitializationArray: StaticArray<ResourceInitialization | null> | null, portion: i32): J2MEGDGameStaticInitializer {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDGameStaticInitializer_2(resourceInitializationArray, portion);
        return this;
    }
    

    initFeatureResources(): void {
        if (JThrowable.pending !== null) return;
        jnp(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()).add(new GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_1(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS)); if (JThrowable.pending !== null) return;
    }
}

