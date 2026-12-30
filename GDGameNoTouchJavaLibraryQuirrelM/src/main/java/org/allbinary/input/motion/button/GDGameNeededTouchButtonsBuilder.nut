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

::GDGameNeededTouchButtonsBuilder <- class(::BaseTouchInput) {
    static jclassname = "GDGameNeededTouchButtonsBuilder";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGameNeededTouchButtonsBuilder"];
    logUtil = null;

    function initFields_GDGameNeededTouchButtonsBuilder() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_GDGameNeededTouchButtonsBuilder_0() {
        if (::GDGameNeededTouchButtonsBuilder.jclinitstate[0] != 3) ::jclinit(::GDGameNeededTouchButtonsBuilder);
        ::BaseTouchInput.jinit_BaseTouchInput_0.call(this);
        this.initFields_GDGameNeededTouchButtonsBuilder();
        return this;
    }
    function staticGet_instance() {
        if (::GDGameNeededTouchButtonsBuilder.jclinitstate[0] != 3) {
            ::jclinit(::GDGameNeededTouchButtonsBuilder);
            if (!("GDGameNeededTouchButtonsBuilder.instance" in ::jstatic)) {
                ::jstatic["GDGameNeededTouchButtonsBuilder.instance"] <- null;
                ::jstatic["GDGameNeededTouchButtonsBuilder.instance"] <- ::GDGameNeededTouchButtonsBuilder().jinit_GDGameNeededTouchButtonsBuilder_0();
            }
        }
        return ::jstatic["GDGameNeededTouchButtonsBuilder.instance"];
    }
    function staticSet_instance(value) {
        if (::GDGameNeededTouchButtonsBuilder.jclinitstate[0] != 3) ::jclinit(::GDGameNeededTouchButtonsBuilder);
        ::jstatic["GDGameNeededTouchButtonsBuilder.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGameNeededTouchButtonsBuilder, ["instance"]);
    }
    

    function getInstance_1(sensorGameUpdateProcessor) {
        return ::GDGameNeededTouchButtonsBuilder.staticGet_instance();
    }
    

    function build_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "build");
    }
}


