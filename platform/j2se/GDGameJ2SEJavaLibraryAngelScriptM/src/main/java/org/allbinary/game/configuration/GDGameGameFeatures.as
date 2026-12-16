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
// package org.allbinary.game.configuration

class GDGameGameFeatures : JObjectBase, InitInterface
{
    string GRAPHICS_OPTIONS_GDGameGameFeatures;

    // Java field initializers run after the super constructor
    void jfields_GDGameGameFeatures()
    {
    this.GRAPHICS_OPTIONS_GDGameGameFeatures = "Graphics Options";
    }
    

    GDGameGameFeatures@ jinit_GDGameGameFeatures()
    {
        this.jfields_GDGameGameFeatures();
        return this;
    }
    

    void init()
    {
        SensorFeatureFactory@ sensorFeatureFactory = SensorFeatureFactory::getInstance();
        GameFeatureFactory@ gameFeatureFactory = GameFeatureFactory::getInstance();
        GameConfigurationSingleton@ gameConfigurationSingleton = GameConfigurationSingleton::getInstance();
        GameConfigurationCentral@ gameConfigurationCentral = GameConfigurationCentral::getInstance();
        gameConfigurationSingleton.add(gameConfigurationCentral.VIBRATION);
        gameConfigurationSingleton.add(gameConfigurationCentral.ORIENTATION);
        gameConfigurationSingleton.add(gameConfigurationCentral.SPEED);
        BasicArrayList@ multipleList = BasicArrayListD().jinit_BasicArrayListD();
        multipleList.add(gameFeatureFactory.SOUND);
        multipleList.add(gameFeatureFactory.SCREEN_SHAKE);
        GameFeatureChoiceGroups::getMultipleInstance().add(this.GRAPHICS_OPTIONS_GDGameGameFeatures, multipleList);
    }
}

