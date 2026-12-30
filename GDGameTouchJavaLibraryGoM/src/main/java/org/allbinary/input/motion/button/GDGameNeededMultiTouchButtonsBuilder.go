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

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

type GDGameNeededMultiTouchButtonsBuilder struct {
    BaseTouchInput
    LogUtil *LogUtil
}


func (this *GDGameNeededMultiTouchButtonsBuilder) initFields() {
    this.LogUtil = LogUtil_GetInstance()
}

func NewGDGameNeededMultiTouchButtonsBuilder() *GDGameNeededMultiTouchButtonsBuilder {
javaObject := new(GDGameNeededMultiTouchButtonsBuilder)
 return JavaInit_NewGDGameNeededMultiTouchButtonsBuilder(javaObject, javaObject) }
func JavaInit_NewGDGameNeededMultiTouchButtonsBuilder(this *GDGameNeededMultiTouchButtonsBuilder, javaSelf any) *GDGameNeededMultiTouchButtonsBuilder {
    
    JavaInit_NewBaseTouchInput(&this.BaseTouchInput, javaSelf)
    this.initFields()
    return this
}


func (this *GDGameNeededMultiTouchButtonsBuilder) GetList() IBasicArrayList {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 IBasicArrayList) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.GET_LIST, e)
            tryControl1, tryResult1 = 1, BasicArrayListUtil_GetInstance().GetImmutableInstance(); return
                }
            }()
            this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
            var list IBasicArrayList = NewBasicArrayListD(); _ = list
            var touchButtonLocationHelper *TouchButtonLocationHelper = NewTouchButtonLocationHelper(); _ = touchButtonLocationHelper
            var basicTouchButtonCellPositionFactory *BasicTouchButtonCellPositionFactory = NewBasicTouchButtonCellPositionFactory(); _ = basicTouchButtonCellPositionFactory
            var animationInterface IAnimation = NullAnimationFactory_GetFactoryInstance().GetInstance(0); _ = animationInterface
            var hintAnimationInterface IAnimation = animationInterface; _ = hintAnimationInterface
            var commonButtons *CommonButtons = CommonButtons_GetInstance(); _ = commonButtons
            var basicTouchInputFactory *BasicTouchInputFactory = BasicTouchInputFactory_GetInstance(); _ = basicTouchInputFactory
            var UP ITouchButton = NewTouchButton(basicTouchInputFactory.UP, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, touchButtonLocationHelper.GetColumnsRemainderHalf(), touchButtonLocationHelper.GetRowsRemainderHalf()); _ = UP
            var DOWN ITouchButton = NewTouchButton(basicTouchInputFactory.DOWN, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_LEFT, touchButtonLocationHelper.GetColumnsRemainderHalf(), touchButtonLocationHelper.GetRowsRemainderHalf()); _ = DOWN
            var LEFT ITouchButton = NewTouchButton(basicTouchInputFactory.LEFT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.GetColumnsRemainderHalf(), touchButtonLocationHelper.GetRowsRemainderHalf()); _ = LEFT
            var RIGHT ITouchButton = NewTouchButton(basicTouchInputFactory.RIGHT, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.GetColumnsRemainderHalf(), touchButtonLocationHelper.GetRowsRemainderHalf()); _ = RIGHT
            var LEFT_STRAFE ITouchButton = NewTouchButton(basicTouchInputFactory.SPECIAL_BUTTON_FOUR, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT, touchButtonLocationHelper.GetColumnsRemainderHalf(), touchButtonLocationHelper.GetRowsRemainderHalf()); _ = LEFT_STRAFE
            var RIGHT_STRAFE ITouchButton = NewTouchButton(basicTouchInputFactory.SPECIAL_BUTTON_THREE, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.GetColumnsRemainderHalf(), touchButtonLocationHelper.GetRowsRemainderHalf()); _ = RIGHT_STRAFE
            list.Add(UP)
            list.Add(DOWN)
            list.Add(LEFT)
            list.Add(RIGHT)
            list.Add(LEFT_STRAFE)
            list.Add(RIGHT_STRAFE)
            if basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT != CellPositionFactory_GetInstance().NONE {
                var WEAPON ITouchButton = TouchButton_CreateButton(basicTouchInputFactory.SPECIAL_BUTTON_TWO, TouchButtonGenericActionResource_GetInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.THIRD_FROM_BOTTOM_RIGHT, touchButtonLocationHelper.GetColumnsRemainderHalf(), touchButtonLocationHelper.GetRowsRemainderHalf()); _ = WEAPON
                list.Add(WEAPON)
            }
            var ZOOM_IN ITouchButton = NewTouchButton(basicTouchInputFactory.SPECIAL_BUTTON_ONE, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_RIGHT, touchButtonLocationHelper.GetColumnsRemainderHalf(), touchButtonLocationHelper.GetRowsRemainderHalf()); _ = ZOOM_IN
            var ZOOM_OUT ITouchButton = NewTouchButton(basicTouchInputFactory.SPECIAL_BUTTON_FIVE, animationInterface, hintAnimationInterface, commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.GetColumnsRemainderHalf(), touchButtonLocationHelper.GetRowsRemainderHalf()); _ = ZOOM_OUT
            var SPECIAL3 ITouchButton = TouchButton_CreateButton(basicTouchInputFactory.SPECIAL_BUTTON_SIX, TouchButtonGenericActionResource_GetInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.GetColumnsRemainderHalf(), touchButtonLocationHelper.GetRowsRemainderHalf()); _ = SPECIAL3
            var SPECIAL4 ITouchButton = TouchButton_CreateButton(basicTouchInputFactory.SPECIAL_BUTTON_SEVEN_TESTING_ONLY, TouchButtonGenericActionResource_GetInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_SECOND_FROM_LEFT, touchButtonLocationHelper.GetColumnsRemainderHalf(), touchButtonLocationHelper.GetRowsRemainderHalf()); _ = SPECIAL4
            list.Add(ZOOM_IN)
            list.Add(ZOOM_OUT)
            list.Add(SPECIAL3)
            list.Add(SPECIAL4)
            tryControl1, tryResult1 = 1, list; return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        panic("unreachable")
    panic("unreachable")
}

