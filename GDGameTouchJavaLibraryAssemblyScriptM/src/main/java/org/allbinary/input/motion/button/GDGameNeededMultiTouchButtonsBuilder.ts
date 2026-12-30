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

@global export class GDGameNeededMultiTouchButtonsBuilder extends BaseTouchInput {

    jclassName(): string {
        return "org.allbinary.input.motion.button.GDGameNeededMultiTouchButtonsBuilder";
    }
    logUtil: LogUtil | null = null;

    jfields_GDGameNeededMultiTouchButtonsBuilder(): void {
    this.logUtil = LogUtil.getInstance();
    }

    jinit_GDGameNeededMultiTouchButtonsBuilder_0(): GDGameNeededMultiTouchButtonsBuilder {
        super.jinit_BaseTouchInput_0();
        this.jfields_GDGameNeededMultiTouchButtonsBuilder();
        return this;
    }
    

    getList(): BasicArrayList | null {
        if (JThrowable.pending !== null) return null;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let list: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) break;
            let touchButtonLocationHelper: TouchButtonLocationHelper | null = new TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0(); if (JThrowable.pending !== null) break;
            let basicTouchButtonCellPositionFactory: BasicTouchButtonCellPositionFactory | null = new BasicTouchButtonCellPositionFactory().jinit_BasicTouchButtonCellPositionFactory_0(); if (JThrowable.pending !== null) break;
            let animationInterface: Animation | null = jnn(NullAnimationFactory.getFactoryInstance()).getInstance1(0); if (JThrowable.pending !== null) break;
            let hintAnimationInterface: Animation | null = animationInterface;
            let commonButtons: CommonButtons | null = CommonButtons.getInstance(); if (JThrowable.pending !== null) break;
            let basicTouchInputFactory: BasicTouchInputFactory | null = BasicTouchInputFactory.getInstance(); if (JThrowable.pending !== null) break;
            let UP: TouchButton | null = new TouchButton().jinit_TouchButton_7(jnn(basicTouchInputFactory).UP, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).SECOND_FROM_BOTTOM_LEFT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let DOWN: TouchButton | null = new TouchButton().jinit_TouchButton_7(jnn(basicTouchInputFactory).DOWN, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).BOTTOM_LEFT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let LEFT: TouchButton | null = new TouchButton().jinit_TouchButton_7(jnn(basicTouchInputFactory).LEFT, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).BOTTOM_SECOND_FROM_RIGHT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let RIGHT: TouchButton | null = new TouchButton().jinit_TouchButton_7(jnn(basicTouchInputFactory).RIGHT, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).BOTTOM_RIGHT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let LEFT_STRAFE: TouchButton | null = new TouchButton().jinit_TouchButton_7(jnn(basicTouchInputFactory).SPECIAL_BUTTON_FOUR, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let RIGHT_STRAFE: TouchButton | null = new TouchButton().jinit_TouchButton_7(jnn(basicTouchInputFactory).SPECIAL_BUTTON_THREE, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).SECOND_FROM_BOTTOM_RIGHT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            jnn(list).add(UP); if (JThrowable.pending !== null) break;
            jnn(list).add(DOWN); if (JThrowable.pending !== null) break;
            jnn(list).add(LEFT); if (JThrowable.pending !== null) break;
            jnn(list).add(RIGHT); if (JThrowable.pending !== null) break;
            jnn(list).add(LEFT_STRAFE); if (JThrowable.pending !== null) break;
            jnn(list).add(RIGHT_STRAFE); if (JThrowable.pending !== null) break;
            if (jnn(basicTouchButtonCellPositionFactory).THIRD_FROM_BOTTOM_RIGHT != jnn(CellPositionFactory.getInstance()).NONE) { if (JThrowable.pending !== null) break;
                let WEAPON: TouchButton | null = TouchButton.createButton(jnn(basicTouchInputFactory).SPECIAL_BUTTON_TWO, TouchButtonGenericActionResource.getInstance(), jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).THIRD_FROM_BOTTOM_RIGHT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
                jnn(list).add(WEAPON); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            let ZOOM_IN: TouchButton | null = new TouchButton().jinit_TouchButton_7(jnn(basicTouchInputFactory).SPECIAL_BUTTON_ONE, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).TOP_RIGHT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let ZOOM_OUT: TouchButton | null = new TouchButton().jinit_TouchButton_7(jnn(basicTouchInputFactory).SPECIAL_BUTTON_FIVE, animationInterface, hintAnimationInterface, jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).TOP_LEFT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let SPECIAL3: TouchButton | null = TouchButton.createButton(jnn(basicTouchInputFactory).SPECIAL_BUTTON_SIX, TouchButtonGenericActionResource.getInstance(), jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).TOP_LEFT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            let SPECIAL4: TouchButton | null = TouchButton.createButton(jnn(basicTouchInputFactory).SPECIAL_BUTTON_SEVEN_TESTING_ONLY, TouchButtonGenericActionResource.getInstance(), jnn(commonButtons).NORMAL_BUTTON, jnn(basicTouchButtonCellPositionFactory).TOP_SECOND_FROM_LEFT, jnn(touchButtonLocationHelper).getColumnsRemainderHalf(), jnn(touchButtonLocationHelper).getRowsRemainderHalf()); if (JThrowable.pending !== null) break;
            jnn(list).add(ZOOM_IN); if (JThrowable.pending !== null) break;
            jnn(list).add(ZOOM_OUT); if (JThrowable.pending !== null) break;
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

