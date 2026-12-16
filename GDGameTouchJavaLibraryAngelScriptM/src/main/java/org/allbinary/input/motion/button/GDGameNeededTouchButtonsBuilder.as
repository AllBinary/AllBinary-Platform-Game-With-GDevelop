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

class GDGameNeededTouchButtonsBuilder : JObjectBase
{

    GDGameNeededTouchButtonsBuilder@ jinit_GDGameNeededTouchButtonsBuilder()
    {
        return this;
    }
}

namespace GDGameNeededTouchButtonsBuilder
{
    

    BaseTouchInput@ getInstance(SensorGameUpdateProcessor@ sensorGameUpdateProcessor)
    {
        if (sensorGameUpdateProcessor.isAnySensor()) {
            return GDGameNeededWithSensorTouchButtonsBuilder().jinit_GDGameNeededWithSensorTouchButtonsBuilder();
        } else if (TouchScreenFactory::getInstance().isMultiTouch()) {
            return GDGameNeededMultiTouchButtonsBuilder().jinit_GDGameNeededMultiTouchButtonsBuilder();
        } else {
            return GDGameNeededMultiTouchButtonsBuilder().jinit_GDGameNeededMultiTouchButtonsBuilder();
        }
        return null;
    }
}

