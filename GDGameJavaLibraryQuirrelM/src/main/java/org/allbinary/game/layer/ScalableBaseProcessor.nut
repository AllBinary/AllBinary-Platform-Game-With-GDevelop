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

::ScalableBaseProcessor <- class(::JObject) {
    static jclassname = "ScalableBaseProcessor";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "ScalableBaseProcessor"];

    function initFields_ScalableBaseProcessor() {
    }

    function jinit_ScalableBaseProcessor_0() {
        if (::ScalableBaseProcessor.jclinitstate[0] != 3) ::jclinit(::ScalableBaseProcessor);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ScalableBaseProcessor();
        return this;
    }
    function staticGet_instance() {
        if (::ScalableBaseProcessor.jclinitstate[0] != 3) {
            ::jclinit(::ScalableBaseProcessor);
            if (!("ScalableBaseProcessor.instance" in ::jstatic)) {
                ::jstatic["ScalableBaseProcessor.instance"] <- null;
                ::jstatic["ScalableBaseProcessor.instance"] <- ::ScalableBaseProcessor().jinit_ScalableBaseProcessor_0();
            }
        }
        return ::jstatic["ScalableBaseProcessor.instance"];
    }
    function staticSet_instance(value) {
        if (::ScalableBaseProcessor.jclinitstate[0] != 3) ::jclinit(::ScalableBaseProcessor);
        ::jstatic["ScalableBaseProcessor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ScalableBaseProcessor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ScalableBaseProcessor.staticGet_instance();
    }
    

    function process_2(gameLayer, initIndexedAnimationInterface) {
    }
}


