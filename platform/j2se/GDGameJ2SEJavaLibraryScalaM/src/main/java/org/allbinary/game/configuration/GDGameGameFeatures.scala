/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.configuration

import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.allbinary.game.configuration.GameConfigurationCentral
import _root_.org.allbinary.game.configuration.GameConfigurationSingleton
import _root_.org.allbinary.game.configuration.feature.GameFeatureChoiceGroups
import _root_.org.allbinary.game.configuration.feature.GameFeatureFactory
import _root_.org.allbinary.game.configuration.feature.SensorFeatureFactory
import _root_.org.allbinary.init.InitInterface

class GDGameGameFeatures() extends InitInterface {

    private val GRAPHICS_OPTIONS : String = "Graphics Options"

    def init() : Unit = {
        //BasicArrayList exclusiveOrientationSensorList = new BasicArrayListD();
        var sensorFeatureFactory : SensorFeatureFactory = SensorFeatureFactory.getInstance()
        var gameFeatureFactory : GameFeatureFactory = GameFeatureFactory.getInstance()
        /*         BasicArrayList exclusiveOrientationTypeList = new BasicArrayListD();         exclusiveOrientationTypeList.add(GameFeature.YAW_AND_PITCH);         exclusiveOrientationTypeList.add(GameFeature.PITCH_AND_ROLL);         */
        var gameConfigurationSingleton : GameConfigurationSingleton = GameConfigurationSingleton.getInstance()
        var gameConfigurationCentral : GameConfigurationCentral = GameConfigurationCentral.getInstance()
        gameConfigurationSingleton.add(gameConfigurationCentral.VIBRATION)
        gameConfigurationSingleton.add(gameConfigurationCentral.ORIENTATION)
        // gameConfigurationSingleton.add(gameConfigurationCentral.CONTROL_LEVEL);
        gameConfigurationSingleton.add(gameConfigurationCentral.SPEED)
        var multipleList : BasicArrayList = new BasicArrayListD()
        multipleList.add(gameFeatureFactory.SOUND)
        multipleList.add(gameFeatureFactory.SCREEN_SHAKE)
        // graphicsOptionsBasicArrayList.add(GameFeature.);
        GameFeatureChoiceGroups.getMultipleInstance().add(this.GRAPHICS_OPTIONS, multipleList)
    }

}

object GDGameGameFeatures {
}


