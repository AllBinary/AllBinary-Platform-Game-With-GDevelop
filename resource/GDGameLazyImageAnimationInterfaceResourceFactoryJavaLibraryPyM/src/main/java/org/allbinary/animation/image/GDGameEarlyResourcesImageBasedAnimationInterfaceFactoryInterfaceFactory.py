#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.animation.image

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory import BaseResourceAnimationInterfaceFactoryInterfaceFactory


@java_inherited_overloads
class GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(BaseResourceAnimationInterfaceFactoryInterfaceFactory):
    DEFAULT_EARLY_IMAGE_ANIMATIONS: str = "Early Image Animations"
    

    def __init__(self, name: str) -> None:
        from org.allbinary.logic.StdUtil import StdUtil
        super().__init__(name, StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable())
    

    # throws Exception
    def init(self, level: int) -> None:
        from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
        self.initImageCache(ImageCacheFactory.getInstance(), level)
    

    # throws Exception
    def initImageCache(self, imageCache: ImageCache, level: int) -> None:
        from org.allbinary.image.ImageCache import ImageCache
        if java_predicate(self, "isInitialized"):
            return
        java_super_call(super(), "init", level)
    

    def isFeature(self) -> bool:
        from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
        features: Features = Features.getInstance()
        if features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) and features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) and not (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)):
            return True
        else:
            return False
    

    def isLoadingLevel(self, level: int) -> bool:
        from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory
        if level == ResourceLoadingLevelFactory.getInstance().LOAD_EARLY.getLevel():
            return True
        else:
            return java_super_call(super(), "isLoadingLevel", level)
    

    # throws Exception
    def addRectangles(self) -> None:
        pass
# from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
# from org.allbinary.image.ImageCache import ImageCache
# from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
# from org.allbinary.logic.StdUtil import StdUtil


