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

::GDAnimationBehaviorBase <- class(::JObject) {
    static jclassname = "GDAnimationBehaviorBase";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDAnimationBehaviorBase"];
    logUtil = null;

    function initFields_GDAnimationBehaviorBase() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_GDAnimationBehaviorBase_0() {
        if (::GDAnimationBehaviorBase.jclinitstate[0] != 3) ::jclinit(::GDAnimationBehaviorBase);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDAnimationBehaviorBase();
        return this;
    }
    function staticGet_instance() {
        if (::GDAnimationBehaviorBase.jclinitstate[0] != 3) {
            ::jclinit(::GDAnimationBehaviorBase);
            if (!("GDAnimationBehaviorBase.instance" in ::jstatic)) {
                ::jstatic["GDAnimationBehaviorBase.instance"] <- null;
                ::jstatic["GDAnimationBehaviorBase.instance"] <- ::GDAnimationBehaviorBase().jinit_GDAnimationBehaviorBase_0();
            }
        }
        return ::jstatic["GDAnimationBehaviorBase.instance"];
    }
    function staticSet_instance(value) {
        if (::GDAnimationBehaviorBase.jclinitstate[0] != 3) ::jclinit(::GDAnimationBehaviorBase);
        ::jstatic["GDAnimationBehaviorBase.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDAnimationBehaviorBase, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDAnimationBehaviorBase.staticGet_instance();
    }
    

    function init_2(gdObject, animationInterfaceFactoryInterfaceArray) {
        local size = animationInterfaceFactoryInterfaceArray.len();
        local initIndexedAnimationInterfaceArray = ::jnewarray(size, null);
        for (local index = 0; (index < size); index++) {
            try {
                initIndexedAnimationInterfaceArray[index] = animationInterfaceFactoryInterfaceArray[index].getInstance_1(::jcall(gdObject, "hashCode_0"));
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(animationInterfaceFactoryInterfaceArray[index], "toString_0")).append_1(" index: ").appendint_1(index), "toString_0"), this, commonStrings.CONSTRUCTOR, e);
                this.logUtil.put_4(::jcall(gdObject, "toString_0"), this, commonStrings.CONSTRUCTOR, e);
                } else {
                    throw jcaught0;
                }
            }
        }
        return initIndexedAnimationInterfaceArray;
    }
    

    function setAnimationArray_1(rotationAnimationInterfaceArray) {
    }
    

    function hasFocus_0() {
        return false;
    }
    

    function setFocus_1(focused) {
    }
    

    function add_1(gameLayer) {
    }
    

    function set_2(gameLayer, gdObject) {
    }
    

    function setRotation_2(gameLayer, angleAdjustment) {
    }
    

    function animate_3(gdObject, initIndexedAnimationInterfaceArray, timeDelta) {
    }
    

    function toString_2(gdObject, stringBuffer) {
    }
}


