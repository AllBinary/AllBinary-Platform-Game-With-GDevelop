-- Generated Code Do Not Modify
-- package org.allbinary.input.motion.button
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameWithSensorTouchButtonsBuilder

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getList_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "GDGameWithSensorTouchButtonsBuilder" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "GDGameWithSensorTouchButtonsBuilder" "commonStrings") "CONSTRUCTOR")])
        let mut l_list : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_touchButtonLocationHelper : JV := (<- JR.new "TouchButtonLocationHelper" #[])
        let mut l_basicTouchButtonCellPositionFactory : JV := (<- JR.new "BasicTouchButtonCellPositionFactory" #[])
        let mut l_commonButtons : JV := (<- JR.callStatic "CommonButtons" "getInstance_0" #[])
        let mut l_animationInterface : JV := (<- JR.call (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)])
        let mut l_hintAnimationInterface : JV := l_animationInterface
        let mut l_basicTouchInputFactory : JV := (<- JR.callStatic "BasicTouchInputFactory" "getInstance_0" #[])
        let mut l_LEFT : JV := (<- JR.callStatic "FullTouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "LEFT"), (<- JR.callStatic "TouchButtonTurnLeftResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "BOTTOM_LEFT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_LEFT2 : JV := (<- JR.new "FullTouchButton" #[(<- JR.getField l_basicTouchInputFactory "LEFT"), l_animationInterface, l_hintAnimationInterface, (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "BOTTOM_SECOND_FROM_LEFT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_LEFT3 : JV := (<- JR.new "FullTouchButton" #[(<- JR.getField l_basicTouchInputFactory "LEFT"), l_animationInterface, l_hintAnimationInterface, (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "SECOND_FROM_BOTTOM_LEFT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_LEFT4 : JV := (<- JR.new "FullTouchButton" #[(<- JR.getField l_basicTouchInputFactory "LEFT"), l_animationInterface, l_hintAnimationInterface, (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "SECOND_FROM_BOTTOM_SECOND_FROM_LEFT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_RIGHT : JV := (<- JR.callStatic "FullTouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "RIGHT"), (<- JR.callStatic "TouchButtonTurnRightResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "BOTTOM_RIGHT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_RIGHT2 : JV := (<- JR.new "FullTouchButton" #[(<- JR.getField l_basicTouchInputFactory "RIGHT"), l_animationInterface, l_hintAnimationInterface, (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "BOTTOM_SECOND_FROM_RIGHT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_RIGHT3 : JV := (<- JR.new "FullTouchButton" #[(<- JR.getField l_basicTouchInputFactory "RIGHT"), l_animationInterface, l_hintAnimationInterface, (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "SECOND_FROM_BOTTOM_RIGHT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_RIGHT4 : JV := (<- JR.new "FullTouchButton" #[(<- JR.getField l_basicTouchInputFactory "RIGHT"), l_animationInterface, l_hintAnimationInterface, (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let _ := (<- JR.call l_list "add_1" #[l_LEFT])
        let _ := (<- JR.call l_list "add_1" #[l_LEFT2])
        let _ := (<- JR.call l_list "add_1" #[l_LEFT3])
        let _ := (<- JR.call l_list "add_1" #[l_LEFT4])
        let _ := (<- JR.call l_list "add_1" #[l_RIGHT])
        let _ := (<- JR.call l_list "add_1" #[l_RIGHT2])
        let _ := (<- JR.call l_list "add_1" #[l_RIGHT3])
        let _ := (<- JR.call l_list "add_1" #[l_RIGHT4])
        if JR.truth (<- JR.ne (<- JR.getField l_basicTouchButtonCellPositionFactory "THIRD_FROM_BOTTOM_RIGHT") (<- JR.getField (<- JR.callStatic "CellPositionFactory" "getInstance_0" #[]) "NONE")) then
            let mut l_WEAPON : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "SPECIAL_BUTTON_FIVE"), (<- JR.callStatic "TouchButtonGenericActionResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "THIRD_FROM_BOTTOM_RIGHT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
            let _ := (<- JR.call l_list "add_1" #[l_WEAPON])
            pure ()
        let mut l_SPECIAL3 : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "SPECIAL_BUTTON_SIX"), (<- JR.callStatic "TouchButtonGenericActionResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "TOP_LEFT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_SPECIAL4 : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "SPECIAL_BUTTON_SEVEN_TESTING_ONLY"), (<- JR.callStatic "TouchButtonGenericActionResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "TOP_SECOND_FROM_LEFT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let _ := (<- JR.call l_list "add_1" #[l_SPECIAL3])
        let _ := (<- JR.call l_list "add_1" #[l_SPECIAL4])
        return l_list
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "GDGameWithSensorTouchButtonsBuilder" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "GDGameWithSensorTouchButtonsBuilder" "commonStrings") "GET_LIST"), l_e])
            return (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[])
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BaseTouchInput" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameWithSensorTouchButtonsBuilder",
    javaName := "org.allbinary.input.motion.button.GDGameWithSensorTouchButtonsBuilder",
    super := "BaseTouchInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("getList_0", #[], false, m_getList_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameWithSensorTouchButtonsBuilder


