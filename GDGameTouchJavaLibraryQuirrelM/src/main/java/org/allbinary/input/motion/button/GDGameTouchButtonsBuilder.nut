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

//
::GDGameTouchButtonsBuilder <- class(::JObject) {
    static jclassname = "GDGameTouchButtonsBuilder";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";

    function initFields_GDGameTouchButtonsBuilder() {
    }

    function jinit_GDGameTouchButtonsBuilder_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGameTouchButtonsBuilder();
        return this;
    }
    

    function getInstance_1(sensorGameUpdateProcessor) {
        if (sensorGameUpdateProcessor.isAnySensor_0()) {
            return ::GDGameWithSensorTouchButtonsBuilder().jinit_GDGameWithSensorTouchButtonsBuilder_0();
        } else if (::TouchScreenFactory.getInstance_0().isMultiTouch_0()) {
            return ::GDGameMultiTouchButtonsBuilder().jinit_GDGameMultiTouchButtonsBuilder_0();
        } else {
            return ::GDGameMultiTouchButtonsBuilder().jinit_GDGameMultiTouchButtonsBuilder_0();
        }
    }
}


