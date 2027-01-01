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

using System;
using System.Linq;
using AndroidUtil = org.allbinary.AndroidUtil;
using J2MEUtil = org.allbinary.J2MEUtil;
using Features = org.allbinary.game.configuration.feature.Features;
using SWTUtil = org.allbinary.game.layer.SWTUtil;
using OpenGLFeatureFactory = org.allbinary.graphics.opengles.OpenGLFeatureFactory;

namespace org.allbinary.game.layout;

public class GDConfig
{
    private static readonly GDConfig instance = new GDConfig();
    public static GDConfig getInstance()
    {
        return GDConfig.instance;
    }

    public virtual float getScale()
    {
        if (AndroidUtil.isAndroid()) {
            return 0.75f;
        } else {
            return 1.0f;
        }
    }

    public virtual float getScale2()
    {
        if (AndroidUtil.isAndroid()) {
            return 0.75f;
        } else {
            return 2.0f;
        }
    }

    public virtual float getInverseScale()
    {
        if (AndroidUtil.isAndroid()) {
            return 1.0f;
        } else {
            return 0.75f;
        }
    }

    public virtual int getScaleHack()
    {
        if (SWTUtil.isSWT || AndroidUtil.isAndroid()) {
            return 2;
        } else {
            return 3;
        }
    }

    public virtual float getFontScale(float fontSize)
    {
        if (AndroidUtil.isAndroid()) {
            return fontSize;
        } else {
            return fontSize / 2f;
        }
    }

    public virtual float getGameScale(float androidScale, float htmlScale, float j2seScale)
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
    }

    private bool fingerControls = false;
    public virtual void setFingerControls(bool fingerControls)
    {
        this.fingerControls = fingerControls;
    }

    public virtual bool isFingerControls()
    {
        return this.fingerControls;
    }

    private bool exactText = false;
    public virtual void setExactText(bool exactText)
    {
        this.exactText = exactText;
    }

    public virtual float getTextScale(float layoutScale)
    {
        return (this.exactText ? 1.0f : this.getScaleThreed(layoutScale));
    }

    public virtual float getScaleThreed(float layoutScale)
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
    }

}

