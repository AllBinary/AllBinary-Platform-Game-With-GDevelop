/*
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

/* Generated Code Do Not Modify */
package org.allbinary.game.configuration

import org.allbinary.util.BasicArrayList
import org.allbinary.util.BasicArrayListD
import org.allbinary.game.configuration.feature.Feature
import org.allbinary.game.configuration.feature.GameFeature
import org.allbinary.game.configuration.feature.GameFeatureChoiceGroups
import org.allbinary.game.configuration.feature.GameFeatureFactory
import org.allbinary.init.InitInterface
import org.allbinary.game.configuration.feature.SensorFeatureFactory

open class GDGameGameFeatures : java.lang.Object, InitInterface {
    private val GRAPHICS_OPTIONS: String = "Graphics Options"

    constructor() : super() {
    }

    public override fun init() {
        val sensorFeatureFactory: SensorFeatureFactory = SensorFeatureFactory.getInstance()
        val gameFeatureFactory: GameFeatureFactory = GameFeatureFactory.getInstance()
        val gameConfigurationSingleton: GameConfigurationSingleton = GameConfigurationSingleton.getInstance()
        val gameConfigurationCentral: GameConfigurationCentral = GameConfigurationCentral.getInstance()
        gameConfigurationSingleton.add(gameConfigurationCentral.VIBRATION)
        gameConfigurationSingleton.add(gameConfigurationCentral.ORIENTATION)
        gameConfigurationSingleton.add(gameConfigurationCentral.SPEED)
        val multipleList: BasicArrayList = BasicArrayListD()
        multipleList.add(gameFeatureFactory.SOUND)
        multipleList.add(gameFeatureFactory.SCREEN_SHAKE)
        GameFeatureChoiceGroups.getMultipleInstance().add(this.GRAPHICS_OPTIONS, multipleList)
    }

}


