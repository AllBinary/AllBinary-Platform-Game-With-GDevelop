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
module org_allbinary_game_configuration_GDGameGameFeatures;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_configuration_GameConfigurationCentral;
static import org_allbinary_game_configuration_GameConfigurationSingleton;
static import org_allbinary_game_configuration_feature_GameFeatureChoiceGroups;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_game_configuration_feature_SensorFeatureFactory;
static import org_allbinary_init_InitInterface;

class GDGameGameFeatures : JObjectBase, org_allbinary_init_InitInterface.InitInterface
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias GameConfigurationCentral = org_allbinary_game_configuration_GameConfigurationCentral.GameConfigurationCentral;
    alias GameConfigurationSingleton = org_allbinary_game_configuration_GameConfigurationSingleton.GameConfigurationSingleton;
    alias GameFeatureChoiceGroups = org_allbinary_game_configuration_feature_GameFeatureChoiceGroups.GameFeatureChoiceGroups;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias SensorFeatureFactory = org_allbinary_game_configuration_feature_SensorFeatureFactory.SensorFeatureFactory;
    alias InitInterface = org_allbinary_init_InitInterface.InitInterface;
    private string GRAPHICS_OPTIONS = "Graphics Options"; alias GRAPHICS_OPTIONS_jfield = GRAPHICS_OPTIONS;
    

    this()
    {
    }
    

    void init_()
    {
        SensorFeatureFactory sensorFeatureFactory = SensorFeatureFactory.getInstance();
        GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
        GameConfigurationSingleton gameConfigurationSingleton = GameConfigurationSingleton.getInstance();
        GameConfigurationCentral gameConfigurationCentral = GameConfigurationCentral.getInstance();
        gameConfigurationSingleton.add(gameConfigurationCentral.VIBRATION);
        gameConfigurationSingleton.add(gameConfigurationCentral.ORIENTATION);
        gameConfigurationSingleton.add(gameConfigurationCentral.SPEED);
        BasicArrayList multipleList = new BasicArrayListD();
        multipleList.add(gameFeatureFactory.SOUND);
        multipleList.add(gameFeatureFactory.SCREEN_SHAKE);
        GameFeatureChoiceGroups.getMultipleInstance().add(this.GRAPHICS_OPTIONS, multipleList);
    }
}

