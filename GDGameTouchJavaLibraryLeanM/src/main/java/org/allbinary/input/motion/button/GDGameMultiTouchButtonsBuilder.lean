-- Generated Code Do Not Modify
-- package org.allbinary.input.motion.button
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameMultiTouchButtonsBuilder

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getList_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "GDGameMultiTouchButtonsBuilder" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "GDGameMultiTouchButtonsBuilder" "commonStrings") "CONSTRUCTOR")])
        let mut l_list : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_touchButtonLocationHelper : JV := (<- JR.new "TouchButtonLocationHelper" #[])
        let mut l_basicTouchButtonCellPositionFactory : JV := (<- JR.new "BasicTouchButtonCellPositionFactory" #[])
        let mut l_featuredAnimationInterfaceFactoryInterfaceFactory : JV := (<- JR.callStatic "FeaturedAnimationInterfaceFactoryInterfaceFactory" "getInstance_0" #[])
        let mut l_commonButtons : JV := (<- JR.callStatic "CommonButtons" "getInstance_0" #[])
        let mut l_basicTouchInputFactory : JV := (<- JR.callStatic "BasicTouchInputFactory" "getInstance_0" #[])
        let mut l_UP : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "UP"), (<- JR.callStatic "TouchButtonUpResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "SECOND_FROM_BOTTOM_LEFT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_DOWN : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "DOWN"), (<- JR.callStatic "TouchButtonDownResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "BOTTOM_LEFT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_LEFT : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "LEFT"), (<- JR.callStatic "TouchButtonTurnLeftResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "BOTTOM_SECOND_FROM_RIGHT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_RIGHT : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "RIGHT"), (<- JR.callStatic "TouchButtonTurnRightResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "BOTTOM_RIGHT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_LEFT_STRAFE : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "SPECIAL_BUTTON_FOUR"), (<- JR.callStatic "TouchButtonStrafeLeftResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_RIGHT_STRAFE : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "SPECIAL_BUTTON_THREE"), (<- JR.callStatic "TouchButtonStrafeRightResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "SECOND_FROM_BOTTOM_RIGHT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let _ := (<- JR.call l_list "add_1" #[l_UP])
        let _ := (<- JR.call l_list "add_1" #[l_DOWN])
        let _ := (<- JR.call l_list "add_1" #[l_LEFT])
        let _ := (<- JR.call l_list "add_1" #[l_RIGHT])
        let _ := (<- JR.call l_list "add_1" #[l_LEFT_STRAFE])
        let _ := (<- JR.call l_list "add_1" #[l_RIGHT_STRAFE])
        if JR.truth (<- JR.ne (<- JR.getField l_basicTouchButtonCellPositionFactory "THIRD_FROM_BOTTOM_RIGHT") (<- JR.getField (<- JR.callStatic "CellPositionFactory" "getInstance_0" #[]) "NONE")) then
            let mut l_WEAPON : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "SPECIAL_BUTTON_TWO"), (<- JR.callStatic "TouchButtonGenericActionResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "THIRD_FROM_BOTTOM_RIGHT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
            let _ := (<- JR.call l_list "add_1" #[l_WEAPON])
            pure ()
        let mut l_ZOOM_IN : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "SPECIAL_BUTTON_ONE"), (<- JR.callStatic "TouchButtonGenericActionResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "TOP_RIGHT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_ZOOM_OUT : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "SPECIAL_BUTTON_FIVE"), (<- JR.callStatic "TouchButtonGenericActionResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "TOP_LEFT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_SPECIAL3 : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "SPECIAL_BUTTON_SIX"), (<- JR.callStatic "TouchButtonGenericActionResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "TOP_LEFT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let mut l_SPECIAL4 : JV := (<- JR.callStatic "TouchButton" "createButton_6" #[(<- JR.getField l_basicTouchInputFactory "SPECIAL_BUTTON_SEVEN_TESTING_ONLY"), (<- JR.callStatic "TouchButtonGenericActionResource" "getInstance_0" #[]), (<- JR.getField l_commonButtons "NORMAL_BUTTON"), (<- JR.getField l_basicTouchButtonCellPositionFactory "TOP_SECOND_FROM_LEFT"), (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[]), (<- JR.call l_touchButtonLocationHelper "getRowsRemainderHalf_0" #[])])
        let _ := (<- JR.call l_list "add_1" #[l_ZOOM_IN])
        let _ := (<- JR.call l_list "add_1" #[l_ZOOM_OUT])
        let _ := (<- JR.call l_list "add_1" #[l_SPECIAL3])
        let _ := (<- JR.call l_list "add_1" #[l_SPECIAL4])
        return l_list
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "GDGameMultiTouchButtonsBuilder" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "GDGameMultiTouchButtonsBuilder" "commonStrings") "GET_LIST"), l_e])
            return (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[])
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BaseTouchInput" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameMultiTouchButtonsBuilder",
    javaName := "org.allbinary.input.motion.button.GDGameMultiTouchButtonsBuilder",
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

end jclass_GDGameMultiTouchButtonsBuilder


