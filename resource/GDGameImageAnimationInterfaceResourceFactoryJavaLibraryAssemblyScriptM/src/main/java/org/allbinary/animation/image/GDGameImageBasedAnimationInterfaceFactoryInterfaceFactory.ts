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
// import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
// import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
// import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// import org.allbinary.image.ImageCache
// import org.allbinary.image.ImageCacheFactory
// import org.allbinary.logic.StdUtil

@global export class GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory {

    jclassName(): string {
        return "org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory";
    }
    @lazy static readonly DEFAULT_IMAGE_ANIMATIONS: string | null = "Image Animations";
    

    jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_1(name: string | null): GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory {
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
        let portion: i32 = 120;
        let loadingString: string | null = jstr(this.toString()) + jstr(" Loading: "); if (JThrowable.pending !== null) return;
        let index: i32 = 0;
        let progressCanvas: ProgressCanvas | null = ProgressCanvasFactory.getInstance(); if (JThrowable.pending !== null) return;
        progressCanvas!.addNormalPortion(portion, jstr(loadingString) + jstr(index++)); if (JThrowable.pending !== null) return;
        this.addRectangles(); if (JThrowable.pending !== null) return;
        progressCanvas!.addNormalPortion(portion, jstr(loadingString) + jstr(index++)); if (JThrowable.pending !== null) return;
        super.init(level); if (JThrowable.pending !== null) return;
    }
    

    isLoadingLevel(level: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (level > 0 && level < JInteger.MAX_VALUE - 100) {
            return true;
        } else {
            return super.isLoadingLevel(level);
        } if (JThrowable.pending !== null) return false;
        return false;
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
    

    addRectangles(): void {
    }
}

