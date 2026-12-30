# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.game.layout

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDConfig:
    instance: GDConfig = None

    def _init_fields(self) -> None:
        if "fingerControls" not in vars(self): self.fingerControls: bool = False
        if "exactText" not in vars(self): self.exactText: bool = False

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> GDConfig:
        return GDConfig.instance
    

    def getScale(self) -> float:
        from org.allbinary.AndroidUtil import AndroidUtil
        if java_predicate(AndroidUtil, "isAndroid"):
            return 0.75
        else:
            return 1.0
    

    def getScale2(self) -> float:
        from org.allbinary.AndroidUtil import AndroidUtil
        if java_predicate(AndroidUtil, "isAndroid"):
            return 0.75
        else:
            return 2.0
    

    def getInverseScale(self) -> float:
        from org.allbinary.AndroidUtil import AndroidUtil
        if java_predicate(AndroidUtil, "isAndroid"):
            return 1.0
        else:
            return 0.75
    

    def getScaleHack(self) -> int:
        from org.allbinary.AndroidUtil import AndroidUtil
        from org.allbinary.game.layer.SWTUtil import SWTUtil
        if SWTUtil.isSWT or java_predicate(AndroidUtil, "isAndroid"):
            return 2
        else:
            return 3
    

    def getFontScale(self, fontSize: float) -> float:
        from org.allbinary.AndroidUtil import AndroidUtil
        if java_predicate(AndroidUtil, "isAndroid"):
            return fontSize
        else:
            return fontSize / 2.0
    

    def getGameScale(self, androidScale: float, htmlScale: float, j2seScale: float) -> float:
        from org.allbinary.AndroidUtil import AndroidUtil
        from org.allbinary.J2MEUtil import J2MEUtil
        if java_predicate(AndroidUtil, "isAndroid"):
            return androidScale
        else:
            if java_predicate(J2MEUtil, "isHTML"):
                return htmlScale
            else:
                return j2seScale
    

    def setFingerControls(self, fingerControls: bool) -> None:
        self.fingerControls = fingerControls
    

    def isFingerControls(self) -> bool:
        return self.fingerControls
    

    def setExactText(self, exactText: bool) -> None:
        self.exactText = exactText
    

    def getTextScale(self, layoutScale: float) -> float:
        return (1.0 if self.exactText else self.getScaleThreed(layoutScale))
    

    def getScaleThreed(self, layoutScale: float) -> float:
        from org.allbinary.AndroidUtil import AndroidUtil
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
        features: Features = Features.getInstance()
        openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        isThreed: bool = False
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) or features.isFeature(openGLFeatureFactory.OPENGL_3D):
            isThreed = True
        if java_predicate(AndroidUtil, "isAndroid") and isThreed:
            return layoutScale
        else:
            return 1.0
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.layer.SWTUtil import SWTUtil
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory


def _GDConfig_instance() -> object:
    return GDConfig()

lazy_static(GDConfig, "instance", _GDConfig_instance)

