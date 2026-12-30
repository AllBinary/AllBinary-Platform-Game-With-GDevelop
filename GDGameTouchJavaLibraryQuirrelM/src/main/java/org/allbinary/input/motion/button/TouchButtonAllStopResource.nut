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

::TouchButtonAllStopResource <- class(::JObject) {
    static jclassname = "TouchButtonAllStopResource";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";

    function initFields_TouchButtonAllStopResource() {
    }

    function jinit_TouchButtonAllStopResource_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TouchButtonAllStopResource();
        return this;
    }
    function staticGet_RESOURCE() {
        if (!("TouchButtonAllStopResource.RESOURCE" in ::jstatic)) {
            ::jstatic["TouchButtonAllStopResource.RESOURCE"] <- null;
            ::jstatic["TouchButtonAllStopResource.RESOURCE"] <- "/touch_button_all_stop_64_by_64.png";
        }
        return ::jstatic["TouchButtonAllStopResource.RESOURCE"];
    }
    function staticSet_RESOURCE(value) {
        ::jstatic["TouchButtonAllStopResource.RESOURCE"] <- value;
        return value;
    };
}


