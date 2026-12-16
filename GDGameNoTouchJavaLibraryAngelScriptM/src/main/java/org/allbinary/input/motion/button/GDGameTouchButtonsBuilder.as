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

class GDGameTouchButtonsBuilder : BaseTouchInput
{
    LogUtil@ logUtil;

    // Java field initializers run after the super constructor
    void jfields_GDGameTouchButtonsBuilder()
    {
    @this.logUtil = LogUtil::getInstance();
    }

    GDGameTouchButtonsBuilder@ jinit_GDGameTouchButtonsBuilder()
    {
        this.jinit_BaseTouchInput();
        this.jfields_GDGameTouchButtonsBuilder();
        return this;
    }
    

    void build()
    {
        this.logUtil.putF(this.commonStrings.START, this, "build");
    }
}

namespace GDGameTouchButtonsBuilder
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDGameTouchButtonsBuilder().jinit_GDGameTouchButtonsBuilder();
    }

    GDGameTouchButtonsBuilder@ jcell_instance;
    GDGameTouchButtonsBuilder@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDGameTouchButtonsBuilder@ value) property { jclinit(); @jcell_instance = value; }
    

    BaseTouchInput@ getInstance(SensorGameUpdateProcessor@ sensorGameUpdateProcessor)
    {
        return GDGameTouchButtonsBuilder::instance;
    }
}

