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
module org_allbinary_input_motion_button_GDGameTouchButtonsBuilder;

import jall;
static import org_allbinary_input_gyro_SensorGameUpdateProcessor;
static import org_allbinary_input_motion_button_TouchScreenFactory;
static import org_allbinary_input_motion_button_GDGameMultiTouchButtonsBuilder;
static import org_allbinary_input_motion_button_GDGameWithSensorTouchButtonsBuilder;
static import org_allbinary_input_motion_button_BaseTouchInput;

//
class GDGameTouchButtonsBuilder : JObjectBase
{
    alias SensorGameUpdateProcessor = org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor;
    alias TouchScreenFactory = org_allbinary_input_motion_button_TouchScreenFactory.TouchScreenFactory;
    alias GDGameMultiTouchButtonsBuilder = org_allbinary_input_motion_button_GDGameMultiTouchButtonsBuilder.GDGameMultiTouchButtonsBuilder;
    alias GDGameWithSensorTouchButtonsBuilder = org_allbinary_input_motion_button_GDGameWithSensorTouchButtonsBuilder.GDGameWithSensorTouchButtonsBuilder;
    alias BaseTouchInput = org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput;
    

    static BaseTouchInput getInstance(SensorGameUpdateProcessor sensorGameUpdateProcessor)
    {
        if (sensorGameUpdateProcessor.isAnySensor()) {
            return new GDGameWithSensorTouchButtonsBuilder();
        } else if (TouchScreenFactory.getInstance().isMultiTouch()) {
            return new GDGameMultiTouchButtonsBuilder();
        } else {
            return new GDGameMultiTouchButtonsBuilder();
        }
        return null;
    }
}

