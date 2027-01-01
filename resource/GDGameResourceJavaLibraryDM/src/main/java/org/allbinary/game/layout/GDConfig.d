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
module org_allbinary_game_layout_GDConfig;

import jall;
static import org_allbinary_AndroidUtil;
static import org_allbinary_J2MEUtil;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_layer_SWTUtil;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;

class GDConfig : JObjectBase
{
    alias AndroidUtil = org_allbinary_AndroidUtil.AndroidUtil;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias SWTUtil = org_allbinary_game_layer_SWTUtil.SWTUtil;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    private bool fingerControls; alias fingerControls_jfield = fingerControls;
    private bool exactText; alias exactText_jfield = exactText;
    private static __gshared GDConfig jcell_instance;
    private static ref GDConfig instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDConfig();
}
    

    static GDConfig getInstance()
    {
        return GDConfig.instance;
    }
    

    float getScale()
    {
        if (AndroidUtil.isAndroid()) {
            return 0.75f;
        } else {
            return 1.0f;
        }
        return 0.0f;
    }
    

    float getScale2()
    {
        if (AndroidUtil.isAndroid()) {
            return 0.75f;
        } else {
            return 2.0f;
        }
        return 0.0f;
    }
    

    float getInverseScale()
    {
        if (AndroidUtil.isAndroid()) {
            return 1.0f;
        } else {
            return 0.75f;
        }
        return 0.0f;
    }
    

    int getScaleHack()
    {
        if (SWTUtil.isSWT || AndroidUtil.isAndroid()) {
            return 2;
        } else {
            return 3;
        }
        return 0;
    }
    

    float getFontScale(float fontSize)
    {
        if (AndroidUtil.isAndroid()) {
            return fontSize;
        } else {
            return fontSize / 2.0f;
        }
        return 0.0f;
    }
    

    float getGameScale(float androidScale, float htmlScale, float j2seScale)
    {
        if (AndroidUtil.isAndroid()) {
            return androidScale;
        } else {
            if (J2MEUtil.isHTML()) {
                return htmlScale;
            } else {
                return j2seScale;
            }
        }
        return 0.0f;
    }
    

    void setFingerControls(bool fingerControls)
    {
        this.fingerControls = fingerControls;
    }
    

    bool isFingerControls()
    {
        return this.fingerControls;
    }
    

    void setExactText(bool exactText)
    {
        this.exactText = exactText;
    }
    

    float getTextScale(float layoutScale)
    {
        return (this.exactText ? 1.0f : this.getScaleThreed(layoutScale));
    }
    

    float getScaleThreed(float layoutScale)
    {
        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        bool isThreed = false;
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            isThreed = true;
        }
        if (AndroidUtil.isAndroid() && isThreed) {
            return layoutScale;
        } else {
            return 1.0f;
        }
        return 0.0f;
    }
}

