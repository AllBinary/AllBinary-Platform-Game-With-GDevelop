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
using SensorGameUpdateProcessor = org.allbinary.input.gyro.SensorGameUpdateProcessor;

namespace org.allbinary.input.motion.button;

public class GDGameNeededTouchButtonsBuilder
{
    public static BaseTouchInput getInstance(SensorGameUpdateProcessor sensorGameUpdateProcessor)
    {
        if (sensorGameUpdateProcessor.isAnySensor()) {
            return new GDGameNeededWithSensorTouchButtonsBuilder();
        } else if (TouchScreenFactory.getInstance().isMultiTouch()) {
            return new GDGameNeededMultiTouchButtonsBuilder();
        } else {
            return new GDGameNeededMultiTouchButtonsBuilder();
        }
    }

}

