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
package org.allbinary.input.motion.button;

import org.allbinary.input.gyro.SensorGameUpdateProcessor;

class GDGameNeededTouchButtonsBuilder {
    public static function getInstance(sensorGameUpdateProcessor : SensorGameUpdateProcessor) : BaseTouchInput {
        if (sensorGameUpdateProcessor.isAnySensor()) {
            return new GDGameNeededWithSensorTouchButtonsBuilder();
        } else if (TouchScreenFactory.getInstance().isMultiTouch()) {
            return new GDGameNeededMultiTouchButtonsBuilder();
        } else {
            return new GDGameNeededMultiTouchButtonsBuilder();
        }
    }

    public function new() {
    }
}

