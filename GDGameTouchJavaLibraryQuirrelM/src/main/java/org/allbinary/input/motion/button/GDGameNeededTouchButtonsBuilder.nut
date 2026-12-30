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

::GDGameNeededTouchButtonsBuilder <- class(::JObject) {
    static jclassname = "GDGameNeededTouchButtonsBuilder";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";

    function initFields_GDGameNeededTouchButtonsBuilder() {
    }

    function jinit_GDGameNeededTouchButtonsBuilder_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGameNeededTouchButtonsBuilder();
        return this;
    }
    

    function getInstance_1(sensorGameUpdateProcessor) {
        if (sensorGameUpdateProcessor.isAnySensor_0()) {
            return ::GDGameNeededWithSensorTouchButtonsBuilder().jinit_GDGameNeededWithSensorTouchButtonsBuilder_0();
        } else if (::TouchScreenFactory.getInstance_0().isMultiTouch_0()) {
            return ::GDGameNeededMultiTouchButtonsBuilder().jinit_GDGameNeededMultiTouchButtonsBuilder_0();
        } else {
            return ::GDGameNeededMultiTouchButtonsBuilder().jinit_GDGameNeededMultiTouchButtonsBuilder_0();
        }
    }
}


