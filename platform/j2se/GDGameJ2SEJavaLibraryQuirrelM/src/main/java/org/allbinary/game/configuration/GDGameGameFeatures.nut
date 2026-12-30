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

::GDGameGameFeatures <- class(::JObject) {
    static jclassname = "GDGameGameFeatures";
    static jpackage = "org.allbinary.game.configuration";
    static jinterfaces = " InitInterface ";
    GRAPHICS_OPTIONS = null;

    function initFields_GDGameGameFeatures() {
        this.GRAPHICS_OPTIONS = "Graphics Options";
    }
    

    function jinit_GDGameGameFeatures_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGameGameFeatures();
        return this;
    }
    

    function init_0() {
        local sensorFeatureFactory = ::SensorFeatureFactory.getInstance_0();
        local gameFeatureFactory = ::GameFeatureFactory.getInstance_0();
        local gameConfigurationSingleton = ::GameConfigurationSingleton.getInstance_0();
        local gameConfigurationCentral = ::GameConfigurationCentral.getInstance_0();
        gameConfigurationSingleton.add_1(gameConfigurationCentral.VIBRATION);
        gameConfigurationSingleton.add_1(gameConfigurationCentral.ORIENTATION);
        gameConfigurationSingleton.add_1(gameConfigurationCentral.SPEED);
        local multipleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        multipleList.add_1(gameFeatureFactory.SOUND);
        multipleList.add_1(gameFeatureFactory.SCREEN_SHAKE);
        ::GameFeatureChoiceGroups.getMultipleInstance_0().add_2(this.GRAPHICS_OPTIONS, multipleList);
    }
}


