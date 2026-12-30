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
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.util.BasicArrayListUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.animation.Animation
// import org.allbinary.animation.NullAnimationFactory
// import org.allbinary.graphics.CellPositionFactory

@global export class GDGameNeededWithSensorTouchButtonsBuilder extends BaseTouchInput {

    jclassName(): string {
        return "org.allbinary.input.motion.button.GDGameNeededWithSensorTouchButtonsBuilder";
    }
    logUtil: LogUtil | null = null;

    jfields_GDGameNeededWithSensorTouchButtonsBuilder(): void {
    this.logUtil = LogUtil.getInstance();
    }

    jinit_GDGameNeededWithSensorTouchButtonsBuilder_0(): GDGameNeededWithSensorTouchButtonsBuilder {
        super.jinit_BaseTouchInput_0();
        this.jfields_GDGameNeededWithSensorTouchButtonsBuilder();
        return this;
    }
    

    getList(): BasicArrayList | null {
        if (JThrowable.pending !== null) return null;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let list: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) break;
            let touchButtonLocationHelper: TouchButtonLocationHelper | null = new TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0(); if (JThrowable.pending !== null) break;
            let basicTouchButtonCellPositionFactory: BasicTouchButtonCellPositionFactory | null = new BasicTouchButtonCellPositionFactory().jinit_BasicTouchButtonCellPositionFactory_0(); if (JThrowable.pending !== null) break;
            let commonButtons: CommonButtons | null = CommonButtons.getInstance(); if (JThrowable.pending !== null) break;
            let animationInterface: Animation | null = jnn(NullAnimationFactory.getFactoryInstance()).getInstance1(0); if (JThrowable.pending !== null) break;
            let hintAnimationInterface: Animation | null = animationInterface;
            let basicTouchInputFactory: BasicTouchInputFactory | null = BasicTouchInputFactory.getInstance(); if (JThrowable.pending !== null) break;
            let LEFT: TouchButton | null = new FullTouchButton().jinit_FullTouchButton_7(jnn(basicTouchInputFactory).LEFT, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).BOTTOM_LEFT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let LEFT2: TouchButton | null = new FullTouchButton().jinit_FullTouchButton_7(jnn(basicTouchInputFactory).LEFT, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).BOTTOM_SECOND_FROM_LEFT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let LEFT3: TouchButton | null = new FullTouchButton().jinit_FullTouchButton_7(jnn(basicTouchInputFactory).LEFT, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).SECOND_FROM_BOTTOM_LEFT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let LEFT4: TouchButton | null = new FullTouchButton().jinit_FullTouchButton_7(jnn(basicTouchInputFactory).LEFT, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).SECOND_FROM_BOTTOM_SECOND_FROM_LEFT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let RIGHT: TouchButton | null = new FullTouchButton().jinit_FullTouchButton_7(jnn(basicTouchInputFactory).RIGHT, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).BOTTOM_RIGHT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let RIGHT2: TouchButton | null = new FullTouchButton().jinit_FullTouchButton_7(jnn(basicTouchInputFactory).RIGHT, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).BOTTOM_SECOND_FROM_RIGHT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let RIGHT3: TouchButton | null = new FullTouchButton().jinit_FullTouchButton_7(jnn(basicTouchInputFactory).RIGHT, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).SECOND_FROM_BOTTOM_RIGHT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let RIGHT4: TouchButton | null = new FullTouchButton().jinit_FullTouchButton_7(jnn(basicTouchInputFactory).RIGHT, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            jnn(list).add(LEFT); if (JThrowable.pending !== null) break;
            jnn(list).add(LEFT2); if (JThrowable.pending !== null) break;
            jnn(list).add(LEFT3); if (JThrowable.pending !== null) break;
            jnn(list).add(LEFT4); if (JThrowable.pending !== null) break;
            jnn(list).add(RIGHT); if (JThrowable.pending !== null) break;
            jnn(list).add(RIGHT2); if (JThrowable.pending !== null) break;
            jnn(list).add(RIGHT3); if (JThrowable.pending !== null) break;
            jnn(list).add(RIGHT4); if (JThrowable.pending !== null) break;
            if (jnn(basicTouchButtonCellPositionFactory).THIRD_FROM_BOTTOM_RIGHT != jnn(CellPositionFactory.getInstance()).NONE) { if (JThrowable.pending !== null) break;
                let WEAPON: TouchButton | null = TouchButton.createButton(jnn(basicTouchInputFactory).SPECIAL_BUTTON_FIVE, TouchButtonGenericActionResource.getInstance(), jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).THIRD_FROM_BOTTOM_RIGHT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
                jnn(list).add(WEAPON); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            let SPECIAL3: TouchButton | null = TouchButton.createButton(jnn(basicTouchInputFactory).SPECIAL_BUTTON_SIX, TouchButtonGenericActionResource.getInstance(), jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).TOP_LEFT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let SPECIAL4: TouchButton | null = TouchButton.createButton(jnn(basicTouchInputFactory).SPECIAL_BUTTON_SEVEN_TESTING_ONLY, TouchButtonGenericActionResource.getInstance(), jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).TOP_SECOND_FROM_LEFT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            jnn(list).add(SPECIAL3); if (JThrowable.pending !== null) break;
            jnn(list).add(SPECIAL4); if (JThrowable.pending !== null) break;
            return list;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.GET_LIST, e); if (JThrowable.pending !== null) return null;
            return jnp(BasicArrayListUtil.getInstance()).getImmutableInstance();
        } if (JThrowable.pending !== null) return null;
        return null;
    }
}

