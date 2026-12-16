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
static import org_allbinary_input_motion_button_BaseTouchInput;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_input_gyro_SensorGameUpdateProcessor;

class GDGameNeededTouchButtonsBuilder : org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput
{
    alias BaseTouchInput = org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias SensorGameUpdateProcessor = org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor;
    LogUtil logUtil;
    private static __gshared GDGameNeededTouchButtonsBuilder jcell_instance;
    private static ref GDGameNeededTouchButtonsBuilder instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDGameNeededTouchButtonsBuilder();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameNeededTouchButtonsBuilder()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_GDGameNeededTouchButtonsBuilder();
}
    

    static BaseTouchInput getInstance(SensorGameUpdateProcessor sensorGameUpdateProcessor)
    {
        return GDGameNeededTouchButtonsBuilder.instance;
    }
    

    void build()
    {
        this.logUtil.putF(this.commonStrings.START, this, "build");
    }
}

