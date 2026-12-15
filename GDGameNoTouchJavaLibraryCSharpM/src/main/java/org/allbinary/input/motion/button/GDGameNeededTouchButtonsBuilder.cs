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
using BaseTouchInput = org.allbinary.input.motion.button.BaseTouchInput;
//using CommonStrings = org.allbinary.@string.CommonStrings;
//using LogFactory = org.allbinary.logic.communication.log.LogFactory;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using SensorGameUpdateProcessor = org.allbinary.input.gyro.SensorGameUpdateProcessor;

namespace org.allbinary.input.motion.button;

public class GDGameNeededTouchButtonsBuilder : BaseTouchInput
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private static readonly GDGameNeededTouchButtonsBuilder instance = new GDGameNeededTouchButtonsBuilder();
    public static BaseTouchInput getInstance(SensorGameUpdateProcessor sensorGameUpdateProcessor)
    {
        return GDGameNeededTouchButtonsBuilder.instance;
    }

    public virtual void build()
    {
        this.logUtil.putF(this.commonStrings.START, this, "build");
    }

}

