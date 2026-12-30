/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer

::ScalableProcessor <- class(::ScalableBaseProcessor) {
    static jclassname = "ScalableProcessor";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "ScalableProcessor"];

    function initFields_ScalableProcessor() {
    }

    function jinit_ScalableProcessor_0() {
        if (::ScalableProcessor.jclinitstate[0] != 3) ::jclinit(::ScalableProcessor);
        ::ScalableBaseProcessor.jinit_ScalableBaseProcessor_0.call(this);
        this.initFields_ScalableProcessor();
        return this;
    }
    function staticGet_instance() {
        if (::ScalableProcessor.jclinitstate[0] != 3) {
            ::jclinit(::ScalableProcessor);
            if (!("ScalableProcessor.instance" in ::jstatic)) {
                ::jstatic["ScalableProcessor.instance"] <- null;
                ::jstatic["ScalableProcessor.instance"] <- ::ScalableProcessor().jinit_ScalableProcessor_0();
            }
        }
        return ::jstatic["ScalableProcessor.instance"];
    }
    function staticSet_instance(value) {
        if (::ScalableProcessor.jclinitstate[0] != 3) ::jclinit(::ScalableProcessor);
        ::jstatic["ScalableProcessor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ScalableProcessor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ScalableProcessor.staticGet_instance();
    }
    

    function process_2(gameLayer, initIndexedAnimationInterface) {
        local gdObject = gameLayer.gdObject;
        initIndexedAnimationInterface.setScale_2(gdObject.scaleX, gdObject.scaleY);
    }
}


