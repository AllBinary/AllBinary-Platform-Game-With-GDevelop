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
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureFactory.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLImageCacheFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GraphicsFeatureFactory.dart';
import 'package:allbinary/org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.dart';

class GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory extends GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    

    GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory() : super("Early OpenGL Image Animations") {
        
    }
    

    @override
    void init([dynamic level = jnone]) {
        super.initImageCache(OpenGLImageCacheFactory.getInstance(), level);
    }
    

    @override
    bool isFeature() {
        Features features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) && features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
    }
}

