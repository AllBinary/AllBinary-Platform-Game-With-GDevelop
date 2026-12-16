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
static import org_allbinary_input_motion_button_BaseTouchInput;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_input_gyro_SensorGameUpdateProcessor;

class GDGameTouchButtonsBuilder : org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput
{
    alias BaseTouchInput = org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias SensorGameUpdateProcessor = org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor;
    LogUtil logUtil;
    private static __gshared GDGameTouchButtonsBuilder jcell_instance;
    private static ref GDGameTouchButtonsBuilder instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDGameTouchButtonsBuilder();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameTouchButtonsBuilder()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_GDGameTouchButtonsBuilder();
}
    

    static BaseTouchInput getInstance(SensorGameUpdateProcessor sensorGameUpdateProcessor)
    {
        return GDGameTouchButtonsBuilder.instance;
    }
    

    void build()
    {
        this.logUtil.putF(this.commonStrings.START, this, "build");
    }
}

