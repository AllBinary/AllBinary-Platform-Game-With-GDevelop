/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.input.motion.button

import _root_.org.allbinary.input.motion.button.BaseTouchInput
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.communication.log.LogFactory
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.input.gyro.SensorGameUpdateProcessor

class GDGameNeededTouchButtonsBuilder extends BaseTouchInput {
    import _root_.org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder.{*}

    val logUtil : LogUtil = LogUtil.getInstance()

    def build() : Unit = {
        this.logUtil.putF(this.commonStrings.START, this, "build")
    }

}

object GDGameNeededTouchButtonsBuilder {
    private val instance : GDGameNeededTouchButtonsBuilder = new GDGameNeededTouchButtonsBuilder()

    def getInstance(sensorGameUpdateProcessor : SensorGameUpdateProcessor) : BaseTouchInput = {
        return GDGameNeededTouchButtonsBuilder.instance
    }

}


