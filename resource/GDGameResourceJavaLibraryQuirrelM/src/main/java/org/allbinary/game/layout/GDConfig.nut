/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.game.layout

::GDConfig <- class(::JObject) {
    static jclassname = "GDConfig";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDConfig"];
    fingerControls = false;
    exactText = false;

    function initFields_GDConfig() {
        ;
        ;
    }

    function jinit_GDConfig_0() {
        if (::GDConfig.jclinitstate[0] != 3) ::jclinit(::GDConfig);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDConfig();
        return this;
    }
    function staticGet_instance() {
        if (::GDConfig.jclinitstate[0] != 3) {
            ::jclinit(::GDConfig);
            if (!("GDConfig.instance" in ::jstatic)) {
                ::jstatic["GDConfig.instance"] <- null;
                ::jstatic["GDConfig.instance"] <- ::GDConfig().jinit_GDConfig_0();
            }
        }
        return ::jstatic["GDConfig.instance"];
    }
    function staticSet_instance(value) {
        if (::GDConfig.jclinitstate[0] != 3) ::jclinit(::GDConfig);
        ::jstatic["GDConfig.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDConfig, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDConfig.staticGet_instance();
    }
    

    function getScale_0() {
        if (::AndroidUtil.isAndroid_0()) {
            return ::jtofloat(0.75);
        } else {
            return ::jtofloat(1.0);
        }
    }
    

    function getScale2_0() {
        if (::AndroidUtil.isAndroid_0()) {
            return ::jtofloat(0.75);
        } else {
            return ::jtofloat(2.0);
        }
    }
    

    function getInverseScale_0() {
        if (::AndroidUtil.isAndroid_0()) {
            return ::jtofloat(1.0);
        } else {
            return ::jtofloat(0.75);
        }
    }
    

    function getScaleHack_0() {
        if ((::SWTUtil.staticGet_isSWT() || ::AndroidUtil.isAndroid_0())) {
            return 2;
        } else {
            return 3;
        }
    }
    

    function getFontScale_1(fontSize) {
        if (::AndroidUtil.isAndroid_0()) {
            return fontSize;
        } else {
            return ::jtofloat((fontSize / (2.0).tofloat()));
        }
    }
    

    function getGameScale_3(androidScale, htmlScale, j2seScale) {
        if (::AndroidUtil.isAndroid_0()) {
            return androidScale;
        } else {
            if (::J2MEUtil.isHTML_0()) {
                return htmlScale;
            } else {
                return j2seScale;
            }
        }
    }
    

    function setFingerControls_1(fingerControls) {
        this.fingerControls = fingerControls;
    }
    

    function isFingerControls_0() {
        return this.fingerControls;
    }
    

    function setExactText_1(exactText) {
        this.exactText = exactText;
    }
    

    function getTextScale_1(layoutScale) {
        return (this.exactText ? ::jtofloat(1.0) : this.getScaleThreed_1(layoutScale));
    }
    

    function getScaleThreed_1(layoutScale) {
        local features = ::Features.getInstance_0();
        local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        local isThreed = false;
        if ((features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature_1(openGLFeatureFactory.OPENGL_3D))) {
            isThreed = true;
        }
        if ((::AndroidUtil.isAndroid_0() && isThreed)) {
            return layoutScale;
        } else {
            return ::jtofloat(1.0);
        }
    }
}


