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
// package org.allbinary.input.motion.button
// import org.allbinary.input.gyro.SensorGameUpdateProcessor

//
@global export class GDGameTouchButtonsBuilder extends JObject {

    jclassName(): string {
        return "org.allbinary.input.motion.button.GDGameTouchButtonsBuilder";
    }

    jinit_GDGameTouchButtonsBuilder_0(): GDGameTouchButtonsBuilder {
        super.jinit_JObject_0();
        return this;
    }
    

    static getInstance1(sensorGameUpdateProcessor: SensorGameUpdateProcessor | null): BaseTouchInput | null {
        if (JThrowable.pending !== null) return null;
        if (sensorGameUpdateProcessor!.isAnySensor()) { if (JThrowable.pending !== null) return null;
            return new GDGameWithSensorTouchButtonsBuilder().jinit_GDGameWithSensorTouchButtonsBuilder_0();
        } else { if (JThrowable.pending !== null) return null; if (jnp(TouchScreenFactory.getInstance()).isMultiTouch()) { if (JThrowable.pending !== null) return null;
            return new GDGameMultiTouchButtonsBuilder().jinit_GDGameMultiTouchButtonsBuilder_0();
        } else { if (JThrowable.pending !== null) return null;
            return new GDGameMultiTouchButtonsBuilder().jinit_GDGameMultiTouchButtonsBuilder_0();
        } } if (JThrowable.pending !== null) return null;
        return null;
    }
}

