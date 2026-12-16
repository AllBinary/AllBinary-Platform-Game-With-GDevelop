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
module org_allbinary_input_motion_button_GDGameNeededTouchButtonsBuilder;

import jall;
static import org_allbinary_input_gyro_SensorGameUpdateProcessor;
static import org_allbinary_input_motion_button_TouchScreenFactory;
static import org_allbinary_input_motion_button_GDGameNeededMultiTouchButtonsBuilder;
static import org_allbinary_input_motion_button_GDGameNeededWithSensorTouchButtonsBuilder;
static import org_allbinary_input_motion_button_BaseTouchInput;

class GDGameNeededTouchButtonsBuilder : JObjectBase
{
    alias SensorGameUpdateProcessor = org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor;
    alias TouchScreenFactory = org_allbinary_input_motion_button_TouchScreenFactory.TouchScreenFactory;
    alias GDGameNeededMultiTouchButtonsBuilder = org_allbinary_input_motion_button_GDGameNeededMultiTouchButtonsBuilder.GDGameNeededMultiTouchButtonsBuilder;
    alias GDGameNeededWithSensorTouchButtonsBuilder = org_allbinary_input_motion_button_GDGameNeededWithSensorTouchButtonsBuilder.GDGameNeededWithSensorTouchButtonsBuilder;
    alias BaseTouchInput = org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput;
    

    static BaseTouchInput getInstance(SensorGameUpdateProcessor sensorGameUpdateProcessor)
    {
        if (sensorGameUpdateProcessor.isAnySensor()) {
            return new GDGameNeededWithSensorTouchButtonsBuilder();
        } else if (TouchScreenFactory.getInstance().isMultiTouch()) {
            return new GDGameNeededMultiTouchButtonsBuilder();
        } else {
            return new GDGameNeededMultiTouchButtonsBuilder();
        }
        return null;
    }
}

