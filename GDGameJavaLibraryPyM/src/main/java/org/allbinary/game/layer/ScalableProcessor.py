# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layer.ScalableBaseProcessor import ScalableBaseProcessor


@java_inherited_overloads
class ScalableProcessor(ScalableBaseProcessor):
    instance: ScalableProcessor = None

    def __init__(self) -> None:
        super().__init__()
    

    @staticmethod
    def getInstance() -> ScalableProcessor:
        return ScalableProcessor.instance
    

    def process(self, gameLayer: GDGameLayer, initIndexedAnimationInterface: IndexedAnimation) -> None:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        from org.allbinary.game.layout.GDObject import GDObject
        gdObject: GDObject = gameLayer.gdObject
        initIndexedAnimationInterface.setScale(gdObject.scaleX, gdObject.scaleY)
# from org.allbinary.animation.IndexedAnimation import IndexedAnimation
# from org.allbinary.game.layout.GDObject import GDObject


def _ScalableProcessor_instance() -> object:
    return ScalableProcessor()

lazy_static(ScalableProcessor, "instance", _ScalableProcessor_instance)

