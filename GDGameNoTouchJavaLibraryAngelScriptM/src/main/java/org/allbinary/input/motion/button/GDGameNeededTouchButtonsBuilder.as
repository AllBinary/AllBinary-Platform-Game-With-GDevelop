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

class GDGameNeededTouchButtonsBuilder : BaseTouchInput
{
    LogUtil@ logUtil;

    // Java field initializers run after the super constructor
    void jfields_GDGameNeededTouchButtonsBuilder()
    {
    @this.logUtil = LogUtil::getInstance();
    }

    GDGameNeededTouchButtonsBuilder@ jinit_GDGameNeededTouchButtonsBuilder()
    {
        this.jinit_BaseTouchInput();
        this.jfields_GDGameNeededTouchButtonsBuilder();
        return this;
    }
    

    void build()
    {
        this.logUtil.putF(this.commonStrings.START, this, "build");
    }
}

namespace GDGameNeededTouchButtonsBuilder
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDGameNeededTouchButtonsBuilder().jinit_GDGameNeededTouchButtonsBuilder();
    }

    GDGameNeededTouchButtonsBuilder@ jcell_instance;
    GDGameNeededTouchButtonsBuilder@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDGameNeededTouchButtonsBuilder@ value) property { jclinit(); @jcell_instance = value; }
    

    BaseTouchInput@ getInstance(SensorGameUpdateProcessor@ sensorGameUpdateProcessor)
    {
        return GDGameNeededTouchButtonsBuilder::instance;
    }
}

