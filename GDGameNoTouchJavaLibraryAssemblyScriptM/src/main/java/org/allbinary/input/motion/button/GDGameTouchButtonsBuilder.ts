/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.input.motion.button
// import org.allbinary.input.motion.button.BaseTouchInput
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.communication.log.LogFactory
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.input.gyro.SensorGameUpdateProcessor

@global export class GDGameTouchButtonsBuilder extends BaseTouchInput {

    jclassName(): string {
        return "org.allbinary.input.motion.button.GDGameTouchButtonsBuilder";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGameTouchButtonsBuilder.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGameTouchButtonsBuilder.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGameTouchButtonsBuilder.jclinitDone = true;
        GDGameTouchButtonsBuilder.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDGameTouchButtonsBuilder | null = null;
    static get instance(): GDGameTouchButtonsBuilder | null {
        GDGameTouchButtonsBuilder.jclinit();
        return GDGameTouchButtonsBuilder.jv_instance;
    }
    static set instance(value: GDGameTouchButtonsBuilder | null) {
        GDGameTouchButtonsBuilder.jclinit();
        GDGameTouchButtonsBuilder.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDGameTouchButtonsBuilder.jv_instance = new GDGameTouchButtonsBuilder().jinit_GDGameTouchButtonsBuilder_0();
    }
    logUtil: LogUtil | null = null;

    jfields_GDGameTouchButtonsBuilder(): void {
    this.logUtil = LogUtil.getInstance();
    }

    jinit_GDGameTouchButtonsBuilder_0(): GDGameTouchButtonsBuilder {
        super.jinit_BaseTouchInput_0();
        this.jfields_GDGameTouchButtonsBuilder();
        return this;
    }
    

    static getInstance1(sensorGameUpdateProcessor: SensorGameUpdateProcessor | null): BaseTouchInput | null {
        return GDGameTouchButtonsBuilder.instance;
    }
    

    build(): void {
        if (JThrowable.pending !== null) return;
        this.logUtil!.putF(this.commonStrings!.START, this, "build"); if (JThrowable.pending !== null) return;
    }
}

