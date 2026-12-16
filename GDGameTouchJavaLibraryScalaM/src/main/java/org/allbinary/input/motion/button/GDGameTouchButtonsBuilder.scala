/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.input.motion.button

import _root_.org.allbinary.input.gyro.SensorGameUpdateProcessor

//
class GDGameTouchButtonsBuilder {
    import _root_.org.allbinary.input.motion.button.GDGameTouchButtonsBuilder.{*}

}

object GDGameTouchButtonsBuilder {
    def getInstance(sensorGameUpdateProcessor : SensorGameUpdateProcessor) : BaseTouchInput = {
        if (sensorGameUpdateProcessor.isAnySensor()) {
            return new GDGameWithSensorTouchButtonsBuilder()
        } else if (TouchScreenFactory.getInstance().isMultiTouch()) {
            return new GDGameMultiTouchButtonsBuilder()
        } else {
            return new GDGameMultiTouchButtonsBuilder()
        }
        throw new IllegalStateException()
    }

}


