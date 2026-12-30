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

@global export class GDGameNeededTouchButtonsBuilder extends JObject {

    jclassName(): string {
        return "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder";
    }

    jinit_GDGameNeededTouchButtonsBuilder_0(): GDGameNeededTouchButtonsBuilder {
        super.jinit_JObject_0();
        return this;
    }
    

    static getInstance1(sensorGameUpdateProcessor: SensorGameUpdateProcessor | null): BaseTouchInput | null {
        if (JThrowable.pending !== null) return null;
        if (sensorGameUpdateProcessor!.isAnySensor()) { if (JThrowable.pending !== null) return null;
            return new GDGameNeededWithSensorTouchButtonsBuilder().jinit_GDGameNeededWithSensorTouchButtonsBuilder_0();
        } else { if (JThrowable.pending !== null) return null; if (jnp(TouchScreenFactory.getInstance()).isMultiTouch()) { if (JThrowable.pending !== null) return null;
            return new GDGameNeededMultiTouchButtonsBuilder().jinit_GDGameNeededMultiTouchButtonsBuilder_0();
        } else { if (JThrowable.pending !== null) return null;
            return new GDGameNeededMultiTouchButtonsBuilder().jinit_GDGameNeededMultiTouchButtonsBuilder_0();
        } } if (JThrowable.pending !== null) return null;
        return null;
    }
}

