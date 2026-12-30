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
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.game.configuration.GameConfigurationCentral
// import org.allbinary.game.configuration.GameConfigurationSingleton
// import org.allbinary.game.configuration.feature.GameFeatureChoiceGroups
// import org.allbinary.game.configuration.feature.GameFeatureFactory
// import org.allbinary.game.configuration.feature.SensorFeatureFactory
// import org.allbinary.init.InitInterface

@global export class GDGameGameFeatures extends JObject implements InitInterface {

    jclassName(): string {
        return "org.allbinary.game.configuration.GDGameGameFeatures";
    }
    GRAPHICS_OPTIONS: string | null = null;

    jfields_GDGameGameFeatures(): void {
    this.GRAPHICS_OPTIONS = "Graphics Options";
    }
    

    jinit_GDGameGameFeatures_0(): GDGameGameFeatures {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDGameGameFeatures();
        return this;
    }
    

    init(): void {
        if (JThrowable.pending !== null) return;
        let sensorFeatureFactory: SensorFeatureFactory | null = SensorFeatureFactory.getInstance(); if (JThrowable.pending !== null) return;
        let gameFeatureFactory: GameFeatureFactory | null = GameFeatureFactory.getInstance(); if (JThrowable.pending !== null) return;
        let gameConfigurationSingleton: GameConfigurationSingleton | null = GameConfigurationSingleton.getInstance(); if (JThrowable.pending !== null) return;
        let gameConfigurationCentral: GameConfigurationCentral | null = GameConfigurationCentral.getInstance(); if (JThrowable.pending !== null) return;
        gameConfigurationSingleton!.add(gameConfigurationCentral!.VIBRATION); if (JThrowable.pending !== null) return;
        gameConfigurationSingleton!.add(gameConfigurationCentral!.ORIENTATION); if (JThrowable.pending !== null) return;
        gameConfigurationSingleton!.add(gameConfigurationCentral!.SPEED); if (JThrowable.pending !== null) return;
        let multipleList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return;
        multipleList!.add(gameFeatureFactory!.SOUND); if (JThrowable.pending !== null) return;
        multipleList!.add(gameFeatureFactory!.SCREEN_SHAKE); if (JThrowable.pending !== null) return;
        jnp(GameFeatureChoiceGroups.getMultipleInstance()).add(this.GRAPHICS_OPTIONS, multipleList); if (JThrowable.pending !== null) return;
    }
}

