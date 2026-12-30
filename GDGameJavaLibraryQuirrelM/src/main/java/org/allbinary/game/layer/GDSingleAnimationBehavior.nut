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

::GDSingleAnimationBehavior <- class(::GDAnimationBehaviorBase) {
    static jclassname = "GDSingleAnimationBehavior";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDSingleAnimationBehavior"];
    elapsedTime = 0;

    function initFields_GDSingleAnimationBehavior() {
        this.elapsedTime = 0;
    }

    function jinit_GDSingleAnimationBehavior_0() {
        if (::GDSingleAnimationBehavior.jclinitstate[0] != 3) ::jclinit(::GDSingleAnimationBehavior);
        ::GDAnimationBehaviorBase.jinit_GDAnimationBehaviorBase_0.call(this);
        this.initFields_GDSingleAnimationBehavior();
        return this;
    }
    function staticGet_instance() {
        if (::GDSingleAnimationBehavior.jclinitstate[0] != 3) {
            ::jclinit(::GDSingleAnimationBehavior);
            if (!("GDSingleAnimationBehavior.instance" in ::jstatic)) {
                ::jstatic["GDSingleAnimationBehavior.instance"] <- null;
                ::jstatic["GDSingleAnimationBehavior.instance"] <- ::GDSingleAnimationBehavior().jinit_GDSingleAnimationBehavior_0();
            }
        }
        return ::jstatic["GDSingleAnimationBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::GDSingleAnimationBehavior.jclinitstate[0] != 3) ::jclinit(::GDSingleAnimationBehavior);
        ::jstatic["GDSingleAnimationBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDSingleAnimationBehavior, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDSingleAnimationBehavior.staticGet_instance();
    }
    

    function animate_3(gdObject, initIndexedAnimationInterfaceArray, timeDelta) {
        try {
            this.elapsedTime = (this.elapsedTime + timeDelta);
            if ((this.elapsedTime > 200)) {
                this.elapsedTime = (this.elapsedTime - 200);
                initIndexedAnimationInterfaceArray[gdObject.animation].nextFrame_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "animate", e);
            } else {
                throw jcaught0;
            }
        }
    }
}


