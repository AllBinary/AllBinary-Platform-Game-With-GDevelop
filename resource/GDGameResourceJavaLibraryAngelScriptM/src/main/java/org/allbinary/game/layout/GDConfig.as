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

class GDConfig : JObjectBase
{
    bool fingerControls_GDConfig;
    bool exactText_GDConfig;

    GDConfig@ jinit_GDConfig()
    {
        return this;
    }
    

    float getScale()
    {
        if (AndroidUtil::isAndroid()) {
            return 0.75f;
        } else {
            return 1.0f;
        }
        return 0.0f;
    }
    

    float getScale2()
    {
        if (AndroidUtil::isAndroid()) {
            return 0.75f;
        } else {
            return 2.0f;
        }
        return 0.0f;
    }
    

    float getInverseScale()
    {
        if (AndroidUtil::isAndroid()) {
            return 1.0f;
        } else {
            return 0.75f;
        }
        return 0.0f;
    }
    

    int getScaleHack()
    {
        if (SWTUtil::isSWT || AndroidUtil::isAndroid()) {
            return 2;
        } else {
            return 3;
        }
        return 0;
    }
    

    float getFontScale(float fontSize)
    {
        if (AndroidUtil::isAndroid()) {
            return fontSize;
        } else {
            return fontSize / 2.0f;
        }
        return 0.0f;
    }
    

    float getGameScale(float androidScale, float htmlScale, float j2seScale)
    {
        if (AndroidUtil::isAndroid()) {
            return androidScale;
        } else {
            if (J2MEUtil::isHTML()) {
                return htmlScale;
            } else {
                return j2seScale;
            }
        }
        return 0.0f;
    }
    

    void setFingerControls(bool fingerControls)
    {
        this.fingerControls_GDConfig = fingerControls;
    }
    

    bool isFingerControls()
    {
        return this.fingerControls_GDConfig;
    }
    

    void setExactText(bool exactText)
    {
        this.exactText_GDConfig = exactText;
    }
    

    float getTextScale(float layoutScale)
    {
        return (this.exactText_GDConfig ? 1.0f : this.getScaleThreed(layoutScale));
    }
    

    float getScaleThreed(float layoutScale)
    {
        Features@ features = Features::getInstance();
        OpenGLFeatureFactory@ openGLFeatureFactory = OpenGLFeatureFactory::getInstance();
        bool isThreed = false;
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            isThreed = true;
        }
        if (AndroidUtil::isAndroid() && isThreed) {
            return layoutScale;
        } else {
            return 1.0f;
        }
        return 0.0f;
    }
}

namespace GDConfig
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDConfig().jinit_GDConfig();
    }

    GDConfig@ jcell_instance;
    GDConfig@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDConfig@ value) property { jclinit(); @jcell_instance = value; }
    

    GDConfig@ getInstance()
    {
        return GDConfig::instance;
    }
}

