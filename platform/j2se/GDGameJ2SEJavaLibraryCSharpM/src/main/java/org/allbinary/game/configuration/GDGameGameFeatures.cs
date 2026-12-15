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

using System;
using System.Linq;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using GameConfigurationCentral = org.allbinary.game.configuration.GameConfigurationCentral;
using GameConfigurationSingleton = org.allbinary.game.configuration.GameConfigurationSingleton;
using GameFeatureChoiceGroups = org.allbinary.game.configuration.feature.GameFeatureChoiceGroups;
using GameFeatureFactory = org.allbinary.game.configuration.feature.GameFeatureFactory;
using SensorFeatureFactory = org.allbinary.game.configuration.feature.SensorFeatureFactory;
using InitInterface = org.allbinary.init.InitInterface;

namespace org.allbinary.game.configuration;

public class GDGameGameFeatures : InitInterface
{
    private readonly string GRAPHICS_OPTIONS = "Graphics Options";
    public GDGameGameFeatures()
    {
    }

    public virtual void init()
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

