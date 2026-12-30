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
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory import BaseResourceAnimationInterfaceFactoryInterfaceFactory


@java_inherited_overloads
class GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(BaseResourceAnimationInterfaceFactoryInterfaceFactory):
    DEFAULT_IMAGE_ANIMATIONS: str = "Image Animations"
    

    def __init__(self, name: str) -> None:
        from org.allbinary.logic.StdUtil import StdUtil
        super().__init__(name, StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable())
    

    # throws Exception
    def init(self, level: int) -> None:
        from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
        self.initImageCache(ImageCacheFactory.getInstance(), level)
    

    # throws Exception
    def initImageCache(self, imageCache: ImageCache, level: int) -> None:
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        from org.allbinary.image.ImageCache import ImageCache
        if java_predicate(self, "isInitialized"):
            return
        portion: int = 120
        loadingString: str = (_js if (_js := str(self)) is not None else "null") + " Loading: "
        index: int = 0
        progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
        progressCanvas.addNormalPortion(portion, (loadingString if loadingString is not None else "null") + str(((index := index + 1) - 1 if index < 1073741823 else ((index := index + 1) - 1 if index != 2147483647 else (index := -2147483648) + 4294967295))))
        self.addRectangles()
        progressCanvas.addNormalPortion(portion, (loadingString if loadingString is not None else "null") + str(((index := index + 1) - 1 if index < 1073741823 else ((index := index + 1) - 1 if index != 2147483647 else (index := -2147483648) + 4294967295))))
        java_super_call(super(), "init", level)
    

    def isLoadingLevel(self, level: int) -> bool:
        if level > 0 and level < (_jw if (_jw := 2147483647 - 100) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            return True
        else:
            return java_super_call(super(), "isLoadingLevel", level)
    

    def isFeature(self) -> bool:
        from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
        features: Features = Features.getInstance()
        if features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) and features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) and not (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)):
            return True
        else:
            return False
    

    # throws Exception
    def addRectangles(self) -> None:
        pass
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
# from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
# from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
# from org.allbinary.image.ImageCache import ImageCache
# from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
# from org.allbinary.logic.StdUtil import StdUtil


