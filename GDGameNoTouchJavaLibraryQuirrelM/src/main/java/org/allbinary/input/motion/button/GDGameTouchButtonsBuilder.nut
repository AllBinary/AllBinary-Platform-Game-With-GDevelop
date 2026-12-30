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

::GDGameTouchButtonsBuilder <- class(::BaseTouchInput) {
    static jclassname = "GDGameTouchButtonsBuilder";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGameTouchButtonsBuilder"];
    logUtil = null;

    function initFields_GDGameTouchButtonsBuilder() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_GDGameTouchButtonsBuilder_0() {
        if (::GDGameTouchButtonsBuilder.jclinitstate[0] != 3) ::jclinit(::GDGameTouchButtonsBuilder);
        ::BaseTouchInput.jinit_BaseTouchInput_0.call(this);
        this.initFields_GDGameTouchButtonsBuilder();
        return this;
    }
    function staticGet_instance() {
        if (::GDGameTouchButtonsBuilder.jclinitstate[0] != 3) {
            ::jclinit(::GDGameTouchButtonsBuilder);
            if (!("GDGameTouchButtonsBuilder.instance" in ::jstatic)) {
                ::jstatic["GDGameTouchButtonsBuilder.instance"] <- null;
                ::jstatic["GDGameTouchButtonsBuilder.instance"] <- ::GDGameTouchButtonsBuilder().jinit_GDGameTouchButtonsBuilder_0();
            }
        }
        return ::jstatic["GDGameTouchButtonsBuilder.instance"];
    }
    function staticSet_instance(value) {
        if (::GDGameTouchButtonsBuilder.jclinitstate[0] != 3) ::jclinit(::GDGameTouchButtonsBuilder);
        ::jstatic["GDGameTouchButtonsBuilder.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGameTouchButtonsBuilder, ["instance"]);
    }
    

    function getInstance_1(sensorGameUpdateProcessor) {
        return ::GDGameTouchButtonsBuilder.staticGet_instance();
    }
    

    function build_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "build");
    }
}


