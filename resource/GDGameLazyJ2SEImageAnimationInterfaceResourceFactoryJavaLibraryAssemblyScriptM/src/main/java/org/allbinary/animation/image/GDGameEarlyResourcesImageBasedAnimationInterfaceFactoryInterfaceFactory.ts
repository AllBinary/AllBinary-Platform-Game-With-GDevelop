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
// import org.allbinary.game.resource.ResourceLoadingLevelFactory
// import org.allbinary.graphics.opengles.OpenGLFeatureFactory
// import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
// import org.allbinary.image.ImageCache
// import org.allbinary.image.ImageCacheFactory
// import org.allbinary.logic.StdUtil

@global export class GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory {

    jclassName(): string {
        return "org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    }
    @lazy static readonly DEFAULT_EARLY_IMAGE_ANIMATIONS: string | null = "Early Image Animations";
    

    jinit_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1(name: string | null): GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4(name, jnp(StdUtil.getInstance()).createHashtable(), jnp(StdUtil.getInstance()).createHashtable(), jnp(StdUtil.getInstance()).createHashtable()); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    init(level: i32): void {
        if (JThrowable.pending !== null) return;
        this.initImageCache(ImageCacheFactory.getInstance(), level); if (JThrowable.pending !== null) return;
    }
    

    initImageCache(imageCache: ImageCache | null, level: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.isInitialized()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        super.init(level); if (JThrowable.pending !== null) return;
    }
    

    isFeature(): bool {
        if (JThrowable.pending !== null) return false;
        let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) return false;
        if (features!.isFeature(jnp(GraphicsFeatureFactory.getInstance()).IMAGE_GRAPHICS) && features!.isFeature(jnp(GraphicsFeatureFactory.getInstance()).IMAGE_TO_ARRAY_GRAPHICS) && !features!.isDefault(jnp(OpenGLFeatureFactory.getInstance()).OPENGL)) { if (JThrowable.pending !== null) return false;
            return true;
        } else { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    isLoadingLevel(level: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (level == jnp(ResourceLoadingLevelFactory.getInstance()).LOAD_EARLY!.getLevel()) { if (JThrowable.pending !== null) return false;
            return true;
        } else { if (JThrowable.pending !== null) return false;
            return super.isLoadingLevel(level);
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    addRectangles(): void {
    }
}

