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
package org.allbinary.game.layout;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDConfig {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDConfig();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDConfig;
    private static function get_instance() : GDConfig { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDConfig
    #else
    private static final instance : GDConfig = new GDConfig()
    #end
    ;
    public static function getInstance() : GDConfig {
        return GDConfig.instance;
    }

    public function getScale() : Float {
        if (AndroidUtil.isAndroid()) {
            return 0.75;
        } else {
            return 1.0;
        }
    }

    public function getScale2() : Float {
        if (AndroidUtil.isAndroid()) {
            return 0.75;
        } else {
            return 2.0;
        }
    }

    public function getInverseScale() : Float {
        if (AndroidUtil.isAndroid()) {
            return 1.0;
        } else {
            return 0.75;
        }
    }

    public function getScaleHack() : Int {
        if (SWTUtil.isSWT || AndroidUtil.isAndroid()) {
            return 2;
        } else {
            return 3;
        }
    }

    public function getFontScale(fontSize : Float) : Float {
        if (AndroidUtil.isAndroid()) {
            return fontSize;
        } else {
            return fontSize / 2.0;
        }
    }

    public function getGameScale(androidScale : Float, htmlScale : Float, j2seScale : Float) : Float {
        if (AndroidUtil.isAndroid()) {
            return androidScale;
        } else {
            if (J2MEUtil.isHTML()) {
                return htmlScale;
            } else {
                return j2seScale;
            }
        }
    }

    private var fingerControls : Bool = false;
    public function setFingerControls(fingerControls : Bool) : Void {
        this.fingerControls = fingerControls;
    }

    public function isFingerControls() : Bool {
        return this.fingerControls;
    }

    private var exactText : Bool = false;
    public function setExactText(exactText : Bool) : Void {
        this.exactText = exactText;
    }

    public function getTextScale(layoutScale : Float) : Float {
        return (this.exactText ? 1.0 : this.getScaleThreed(layoutScale));
    }

    public function getScaleThreed(layoutScale : Float) : Float {
        final features : Features = Features.getInstance();
        final openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        var isThreed : Bool = false;
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            isThreed = true;
        }
        if (AndroidUtil.isAndroid() && isThreed) {
            return layoutScale;
        } else {
            return 1.0;
        }
    }

    public function new() {
    }
}

