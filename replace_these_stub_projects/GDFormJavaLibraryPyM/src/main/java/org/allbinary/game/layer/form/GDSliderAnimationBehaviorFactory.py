# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer.form

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layer.GDAnimationBehaviorBaseFactory import GDAnimationBehaviorBaseFactory


@java_inherited_overloads
class GDSliderAnimationBehaviorFactory(GDAnimationBehaviorBaseFactory):
    instance: GDSliderAnimationBehaviorFactory = None

    def __init__(self) -> None:
        super().__init__()
    

    @staticmethod
    def getInstance() -> GDSliderAnimationBehaviorFactory:
        return GDSliderAnimationBehaviorFactory.instance
    

    def create(self) -> GDAnimationBehaviorBase:
        from org.allbinary.game.layer.form.GDSliderAnimationBehavior import GDSliderAnimationBehavior
        from org.allbinary.game.layer.GDAnimationBehaviorBase import GDAnimationBehaviorBase
        return GDSliderAnimationBehavior()
# from org.allbinary.game.layer.GDAnimationBehaviorBase import GDAnimationBehaviorBase


def _GDSliderAnimationBehaviorFactory_instance() -> object:
    return GDSliderAnimationBehaviorFactory()

lazy_static(GDSliderAnimationBehaviorFactory, "instance", _GDSliderAnimationBehaviorFactory_instance)

