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

::GDIndividualAnimationBehavior <- class(::GDAnimationBehaviorBase) {
    static jclassname = "GDIndividualAnimationBehavior";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDIndividualAnimationBehavior"];

    function initFields_GDIndividualAnimationBehavior() {
    }

    function jinit_GDIndividualAnimationBehavior_0() {
        if (::GDIndividualAnimationBehavior.jclinitstate[0] != 3) ::jclinit(::GDIndividualAnimationBehavior);
        ::GDAnimationBehaviorBase.jinit_GDAnimationBehaviorBase_0.call(this);
        this.initFields_GDIndividualAnimationBehavior();
        return this;
    }
    function staticGet_instance() {
        if (::GDIndividualAnimationBehavior.jclinitstate[0] != 3) {
            ::jclinit(::GDIndividualAnimationBehavior);
            if (!("GDIndividualAnimationBehavior.instance" in ::jstatic)) {
                ::jstatic["GDIndividualAnimationBehavior.instance"] <- null;
                ::jstatic["GDIndividualAnimationBehavior.instance"] <- ::GDIndividualAnimationBehavior().jinit_GDIndividualAnimationBehavior_0();
            }
        }
        return ::jstatic["GDIndividualAnimationBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::GDIndividualAnimationBehavior.jclinitstate[0] != 3) ::jclinit(::GDIndividualAnimationBehavior);
        ::jstatic["GDIndividualAnimationBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDIndividualAnimationBehavior, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDIndividualAnimationBehavior.staticGet_instance();
    }
    

    function hasAnimationEnded_1(current) {
        if (::GDIndividualAnimationBehavior.jclinitstate[0] != 3) ::jclinit(::GDIndividualAnimationBehavior);
        if ((!current.isLastFrame_0() || !(::jinstanceof(current.getAnimationBehavior_0(), "IndexedAnimationBehavior")))) {
            return false;
        }
        local behavior = current.getAnimationBehavior_0();
        return ((behavior.loopTotal >= 0) && (behavior.elapsedTime >= behavior.frameDelayTime));
    }
    

    function animate_3(gdObject, initIndexedAnimationInterfaceArray, timeDelta) {
        try {
            if (((timeDelta <= 0) || (gdObject.timeScale == 0.0))) {
                return;
            }
            local indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation];
            local expected = gdObject.animationFrameCount_0();
            if (((expected > 0) && (expected != indexedAnimation.getSize_0()))) {
                return;
            }
            local timing = indexedAnimation.getAnimationBehavior_0();
            local forward = (gdObject.timeScale > 0.0);
            local looping = (timing.loopTotal < 0);
            local delay = timing.frameDelayTime;
            local scaledDelta = ::Math.round_1((timeDelta * ::Math.abs_1(gdObject.timeScale)));
            local elapsed = (::Math.min_2(timing.elapsedTime, (::Long.staticGet_MAX_VALUE() - scaledDelta)) + scaledDelta);
            local steps = ((delay > 0) ? ::jldiv(elapsed, delay) : 1);
            timing.elapsedTime = ((delay > 0) ? (elapsed % delay) : 0);
            local size = indexedAnimation.getSize_0();
            if ((looping && (size > 0))) {
                steps = (steps % size);
            } else {
                steps = ::Math.min_2(steps, ::Math.max_2(1, size));
            }
            while ((steps > 0)) {
                if (((!looping && forward) && indexedAnimation.isLastFrame_0())) {
                    timing.elapsedTime = delay;
                    break;
                }
                if (forward) {
                    indexedAnimation.nextFrame_0();
                } else {
                    indexedAnimation.previousFrame_0();
                }
                steps--;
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


