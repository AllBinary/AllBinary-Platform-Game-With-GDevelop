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
# package org.allbinary.media.audio

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDGameSoundsFactory:
    STATIC: SoundsFactoryInterface = None
    

    @staticmethod
    def getInstance() -> SoundsFactoryInterface:
        from org.allbinary.media.audio.SoundsFactoryInterface import SoundsFactoryInterface
        return GDGameSoundsFactory.STATIC
# from org.allbinary.media.audio.SoundsFactoryInterface import SoundsFactoryInterface


def _GDGameSoundsFactory_STATIC() -> object:
    from org.allbinary.media.audio.GDGameSounds import GDGameSounds
    from org.allbinary.media.audio.SoundsFactoryInterface import SoundsFactoryInterface
    return GDGameSounds()

lazy_static(GDGameSoundsFactory, "STATIC", _GDGameSoundsFactory_STATIC)

