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
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.layer.SWTUtil
// import org.allbinary.graphics.opengles.OpenGLFeatureFactory

@global export class GDConfig extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.GDConfig";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDConfig.jclinitDone) return;
        const jsaved = JThrowable.take(); GDConfig.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDConfig.jclinitDone = true;
        GDConfig.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDConfig | null = null;
    static get instance(): GDConfig | null {
        GDConfig.jclinit();
        return GDConfig.jv_instance;
    }
    static set instance(value: GDConfig | null) {
        GDConfig.jclinit();
        GDConfig.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDConfig.jv_instance = new GDConfig().jinit_GDConfig_0();
    }
    fingerControls: bool = false;
    exactText: bool = false;

    jfields_GDConfig(): void {
    this.fingerControls = false;
    this.exactText = false;
    }

    jinit_GDConfig_0(): GDConfig {
        super.jinit_JObject_0();
        this.jfields_GDConfig();
        return this;
    }
    

    static getInstance(): GDConfig | null {
        return GDConfig.instance;
    }
    

    getScale(): f32 {
        if (JThrowable.pending !== null) return 0.0;
        if (AndroidUtil.isAndroid()) { if (JThrowable.pending !== null) return 0.0;
            return (<f32>0.75);
        } else { if (JThrowable.pending !== null) return 0.0;
            return (<f32>1.0);
        } if (JThrowable.pending !== null) return 0.0;
        return 0.0;
    }
    

    getScale2(): f32 {
        if (JThrowable.pending !== null) return 0.0;
        if (AndroidUtil.isAndroid()) { if (JThrowable.pending !== null) return 0.0;
            return (<f32>0.75);
        } else { if (JThrowable.pending !== null) return 0.0;
            return (<f32>2.0);
        } if (JThrowable.pending !== null) return 0.0;
        return 0.0;
    }
    

    getInverseScale(): f32 {
        if (JThrowable.pending !== null) return 0.0;
        if (AndroidUtil.isAndroid()) { if (JThrowable.pending !== null) return 0.0;
            return (<f32>1.0);
        } else { if (JThrowable.pending !== null) return 0.0;
            return (<f32>0.75);
        } if (JThrowable.pending !== null) return 0.0;
        return 0.0;
    }
    

    getScaleHack(): i32 {
        if (JThrowable.pending !== null) return 0;
        if (SWTUtil.isSWT || AndroidUtil.isAndroid()) { if (JThrowable.pending !== null) return 0;
            return 2;
        } else { if (JThrowable.pending !== null) return 0;
            return 3;
        } if (JThrowable.pending !== null) return 0;
        return 0;
    }
    

    getFontScale(fontSize: f32): f32 {
        if (JThrowable.pending !== null) return 0.0;
        if (AndroidUtil.isAndroid()) { if (JThrowable.pending !== null) return 0.0;
            return fontSize;
        } else { if (JThrowable.pending !== null) return 0.0;
            return fontSize / (<f32>2.0);
        } if (JThrowable.pending !== null) return 0.0;
        return 0.0;
    }
    

    getGameScale(androidScale: f32, htmlScale: f32, j2seScale: f32): f32 {
        if (JThrowable.pending !== null) return 0.0;
        if (AndroidUtil.isAndroid()) { if (JThrowable.pending !== null) return 0.0;
            return androidScale;
        } else { if (JThrowable.pending !== null) return 0.0;
            if (J2MEUtil.isHTML()) { if (JThrowable.pending !== null) return 0.0;
                return htmlScale;
            } else { if (JThrowable.pending !== null) return 0.0;
                return j2seScale;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return 0.0;
    }
    

    setFingerControls(fingerControls: bool): void {
        if (JThrowable.pending !== null) return;
        this.fingerControls = fingerControls;
    }
    

    isFingerControls(): bool {
        return this.fingerControls;
    }
    

    setExactText(exactText: bool): void {
        if (JThrowable.pending !== null) return;
        this.exactText = exactText;
    }
    

    getTextScale(layoutScale: f32): f32 {
        if (JThrowable.pending !== null) return 0.0;
        return (this.exactText ? (<f32>1.0) : this.getScaleThreed(layoutScale));
    }
    

    getScaleThreed(layoutScale: f32): f32 {
        if (JThrowable.pending !== null) return 0.0;
        let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) return 0.0;
        let openGLFeatureFactory: OpenGLFeatureFactory | null = OpenGLFeatureFactory.getInstance(); if (JThrowable.pending !== null) return 0.0;
        let isThreed: bool = false;
        if (features!.isFeature(openGLFeatureFactory!.OPENGL_2D_AND_3D) || features!.isFeature(openGLFeatureFactory!.OPENGL_3D)) { if (JThrowable.pending !== null) return 0.0;
            isThreed = true;
        } if (JThrowable.pending !== null) return 0.0;
        if (AndroidUtil.isAndroid() && isThreed) { if (JThrowable.pending !== null) return 0.0;
            return layoutScale;
        } else { if (JThrowable.pending !== null) return 0.0;
            return (<f32>1.0);
        } if (JThrowable.pending !== null) return 0.0;
        return 0.0;
    }
}

