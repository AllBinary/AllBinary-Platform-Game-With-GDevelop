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

//
class GDGameTouchButtonsBuilder : JObjectBase
{

    GDGameTouchButtonsBuilder@ jinit_GDGameTouchButtonsBuilder()
    {
        return this;
    }
}

namespace GDGameTouchButtonsBuilder
{
    

    BaseTouchInput@ getInstance(SensorGameUpdateProcessor@ sensorGameUpdateProcessor)
    {
        if (sensorGameUpdateProcessor.isAnySensor()) {
            return GDGameWithSensorTouchButtonsBuilder().jinit_GDGameWithSensorTouchButtonsBuilder();
        } else if (TouchScreenFactory::getInstance().isMultiTouch()) {
            return GDGameMultiTouchButtonsBuilder().jinit_GDGameMultiTouchButtonsBuilder();
        } else {
            return GDGameMultiTouchButtonsBuilder().jinit_GDGameMultiTouchButtonsBuilder();
        }
        return null;
    }
}

