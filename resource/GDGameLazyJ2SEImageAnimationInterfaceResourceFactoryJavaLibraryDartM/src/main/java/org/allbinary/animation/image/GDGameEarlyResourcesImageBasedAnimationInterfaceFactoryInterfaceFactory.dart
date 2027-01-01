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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.animation.image

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/resource/ResourceLoadingLevelFactory.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureFactory.dart';
import 'package:allbinary/org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GraphicsFeatureFactory.dart';
import 'package:allbinary/org/allbinary/image/ImageCache.dart';
import 'package:allbinary/org/allbinary/image/ImageCacheFactory.dart';
import 'package:allbinary/org/allbinary/logic/StdUtil.dart';

class GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory {
    static const String DEFAULT_EARLY_IMAGE_ANIMATIONS = "Early Image Animations";
    

    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(String name) : super(name, StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable()) {
        
    }
    

    @override
    void init([dynamic level = jnone]) {
        this.initImageCache(ImageCacheFactory.getInstance(), level);
    }
    

    @override
    void initImageCache(dynamic imageCache, int level) {
        if (this.isInitialized()) {
            return;
        }
        super.init(level);
    }
    

    @override
    bool isFeature() {
        Features features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) && !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
    }
    

    @override
    bool isLoadingLevel(int level) {
        if (level == ResourceLoadingLevelFactory.getInstance().LOAD_EARLY.getLevel()) {
            return true;
        } else {
            return super.isLoadingLevel(level);
        }
    }
    

    void addRectangles() {
    }
}

