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

@global export class GDGameNeededTouchButtonsBuilder extends BaseTouchInput {

    jclassName(): string {
        return "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGameNeededTouchButtonsBuilder.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGameNeededTouchButtonsBuilder.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGameNeededTouchButtonsBuilder.jclinitDone = true;
        GDGameNeededTouchButtonsBuilder.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDGameNeededTouchButtonsBuilder | null = null;
    static get instance(): GDGameNeededTouchButtonsBuilder | null {
        GDGameNeededTouchButtonsBuilder.jclinit();
        return GDGameNeededTouchButtonsBuilder.jv_instance;
    }
    static set instance(value: GDGameNeededTouchButtonsBuilder | null) {
        GDGameNeededTouchButtonsBuilder.jclinit();
        GDGameNeededTouchButtonsBuilder.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDGameNeededTouchButtonsBuilder.jv_instance = new GDGameNeededTouchButtonsBuilder().jinit_GDGameNeededTouchButtonsBuilder_0();
    }
    logUtil: LogUtil | null = null;

    jfields_GDGameNeededTouchButtonsBuilder(): void {
    this.logUtil = LogUtil.getInstance();
    }

    jinit_GDGameNeededTouchButtonsBuilder_0(): GDGameNeededTouchButtonsBuilder {
        super.jinit_BaseTouchInput_0();
        this.jfields_GDGameNeededTouchButtonsBuilder();
        return this;
    }
    

    static getInstance1(sensorGameUpdateProcessor: SensorGameUpdateProcessor | null): BaseTouchInput | null {
        return GDGameNeededTouchButtonsBuilder.instance;
    }
    

    build(): void {
        if (JThrowable.pending !== null) return;
        this.logUtil!.putF(this.commonStrings!.START, this, "build"); if (JThrowable.pending !== null) return;
    }
}

