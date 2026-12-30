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
// package org.allbinary.animation.image
// import org.allbinary.graphics.opengles.OpenGLFeatureFactory
// import org.allbinary.image.opengles.OpenGLImageCacheFactory
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.feature.GraphicsFeatureFactory

@global export class GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory extends GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {

    jclassName(): string {
        return "org.allbinary.animation.image.GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory";
    }
    

    jinit_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_0(): GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1("Early OpenGL Image Animations");
        return this;
    }
    

    init(level: i32): void {
        if (JThrowable.pending !== null) return;
        super.initImageCache(OpenGLImageCacheFactory.getInstance(), level); if (JThrowable.pending !== null) return;
    }
    

    isFeature(): bool {
        if (JThrowable.pending !== null) return false;
        let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) return false;
        if (features!.isFeature(jnp(GraphicsFeatureFactory.getInstance()).IMAGE_GRAPHICS) && features!.isFeature(jnp(GraphicsFeatureFactory.getInstance()).IMAGE_TO_ARRAY_GRAPHICS) && features!.isDefault(jnp(OpenGLFeatureFactory.getInstance()).OPENGL)) { if (JThrowable.pending !== null) return false;
            return true;
        } else { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
}

