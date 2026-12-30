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
# package org.allbinary.game.configuration

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.init.InitInterface import InitInterface


class GDGameGameFeatures(InitInterface):

    def _init_fields(self) -> None:
        self.GRAPHICS_OPTIONS: str = "Graphics Options"
    

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def init(self) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
        from org.allbinary.game.configuration.GameConfigurationSingleton import GameConfigurationSingleton
        from org.allbinary.game.configuration.feature.GameFeatureChoiceGroups import GameFeatureChoiceGroups
        from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
        from org.allbinary.game.configuration.feature.SensorFeatureFactory import SensorFeatureFactory
        sensorFeatureFactory: SensorFeatureFactory = SensorFeatureFactory.getInstance()
        gameFeatureFactory: GameFeatureFactory = GameFeatureFactory.getInstance()
        gameConfigurationSingleton: GameConfigurationSingleton = GameConfigurationSingleton.getInstance()
        gameConfigurationCentral: GameConfigurationCentral = GameConfigurationCentral.getInstance()
        gameConfigurationSingleton.add(gameConfigurationCentral.VIBRATION)
        gameConfigurationSingleton.add(gameConfigurationCentral.ORIENTATION)
        gameConfigurationSingleton.add(gameConfigurationCentral.SPEED)
        multipleList: BasicArrayList = BasicArrayListD()
        multipleList.add(gameFeatureFactory.SOUND)
        multipleList.add(gameFeatureFactory.SCREEN_SHAKE)
        GameFeatureChoiceGroups.getMultipleInstance().add(self.GRAPHICS_OPTIONS, multipleList)
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
# from org.allbinary.game.configuration.GameConfigurationSingleton import GameConfigurationSingleton
# from org.allbinary.game.configuration.feature.GameFeatureChoiceGroups import GameFeatureChoiceGroups
# from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
# from org.allbinary.game.configuration.feature.SensorFeatureFactory import SensorFeatureFactory


