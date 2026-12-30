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

type GDGameMotionGestureListener struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    RectangleCollisionUtil *RectangleCollisionUtil
    GameLayerDraggedList IBasicArrayList
}

// Implements MotionGestureEventListener


func (this *GDGameMotionGestureListener) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.RectangleCollisionUtil = RectangleCollisionUtil_GetInstance()
    this.GameLayerDraggedList = NewBasicArrayListD()
}


func NewGDGameMotionGestureListener() *GDGameMotionGestureListener {
javaObject := new(GDGameMotionGestureListener)
 return JavaInit_NewGDGameMotionGestureListener(javaObject, javaObject) }
func JavaInit_NewGDGameMotionGestureListener(this *GDGameMotionGestureListener, javaSelf any) *GDGameMotionGestureListener {
    
    this.initFields()
        this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
    return this
}


func (this *GDGameMotionGestureListener) OnEvent(eventObject IAllBinaryEventObject) {
eventObject = JavaDesktopDynamic(eventObject)

        ForcedLogUtil_Log(this.CommonStrings.NOT_IMPLEMENTED, this)
}


func (this *GDGameMotionGestureListener) OnUpMotionGestureEvent(ev *MotionGestureEvent) {
        this.OnMotionGestureEvent(ev)
}


func (this *GDGameMotionGestureListener) OnDownMotionGestureEvent(ev *MotionGestureEvent) {
        this.OnMotionGestureEvent(ev)
}


func (this *GDGameMotionGestureListener) OnLeftMotionGestureEvent(ev *MotionGestureEvent) {
        this.OnMotionGestureEvent(ev)
}


func (this *GDGameMotionGestureListener) OnRightMotionGestureEvent(ev *MotionGestureEvent) {
        this.OnMotionGestureEvent(ev)
}


func (this *GDGameMotionGestureListener) OnDiagonalDownRightMotionGestureEvent(ev *MotionGestureEvent) {
        this.OnMotionGestureEvent(ev)
}


func (this *GDGameMotionGestureListener) OnDiagonalDownLeftMotionGestureEvent(ev *MotionGestureEvent) {
        this.OnMotionGestureEvent(ev)
}


func (this *GDGameMotionGestureListener) OnDiagonalUpRightMotionGestureEvent(ev *MotionGestureEvent) {
        this.OnMotionGestureEvent(ev)
}


func (this *GDGameMotionGestureListener) OnDiagonalUpLeftMotionGestureEvent(ev *MotionGestureEvent) {
        this.OnMotionGestureEvent(ev)
}


func (this *GDGameMotionGestureListener) OnScrolledMotionGestureEvent(motionGestureEvent *MotionGestureEvent) {
}


func (this *GDGameMotionGestureListener) OnPressedMotionGestureEvent(ev *MotionGestureEvent) {
        var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
        var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
        var point IGPoint = ev.GetCurrentPoint(); _ = point
        var size int = allBinaryGameLayerManager.GetSize(); _ = size
        var draggableGameLayer ICollidableDestroyableDamageableLayer; _ = draggableGameLayer
        for index := int(0); index < size; index++ {
            if !(func() bool { _, ok := any(allBinaryGameLayerManager.GetLayerAt(index)).(ICollidableDestroyableDamageableLayer); return ok }()) {
                continue
            }
            draggableGameLayer = func() ICollidableDestroyableDamageableLayer { value := any(allBinaryGameLayerManager.GetLayerAt(index)); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }()
            if this.GameLayerDraggedList.Size() == 0 {
                if draggableGameLayer.CollidableDestroyableDamageableLayer_().IsDraggable {
                    if this.RectangleCollisionUtil.IsInside(draggableGameLayer.GetXP(), draggableGameLayer.GetYP(), draggableGameLayer.GetX2(), draggableGameLayer.GetY2(), point.GetX(), point.GetY()) {
                        draggableGameLayer.CollidableDestroyableDamageableLayer_().IsDropped = false
                        draggableGameLayer.CollidableDestroyableDamageableLayer_().IsDragged = true
                        this.GameLayerDraggedList.Add(draggableGameLayer)
                    }
                }
            }
        }
}


func (this *GDGameMotionGestureListener) Released(ev *MotionGestureEvent) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            var stringBuffer *StringMaker = NewStringMaker(); _ = stringBuffer
            stringBuffer.Append(this.CommonStrings.EXCEPTION_LABEL)
            stringBuffer.Append(StringUtil_GetInstance().ToString(ev.GetMotionGesture()))
            this.LogUtil.Put(JavaDesktopString(stringBuffer), this, "release", e)
                }
            }()
            var size int = this.GameLayerDraggedList.Size(); _ = size
            var draggableGameLayer ICollidableDestroyableDamageableLayer; _ = draggableGameLayer
            for index := int(0); index < size; index++ {
                draggableGameLayer = func() ICollidableDestroyableDamageableLayer { value := any(this.GameLayerDraggedList.Get(index)); if value == nil { var zero ICollidableDestroyableDamageableLayer; return zero }; return value.(ICollidableDestroyableDamageableLayer) }()
                draggableGameLayer.CollidableDestroyableDamageableLayer_().IsDragged = false
                draggableGameLayer.CollidableDestroyableDamageableLayer_().IsDropped = true
            }
            this.GameLayerDraggedList.Clear()
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDGameMotionGestureListener) OnMotionGestureEvent(ev *MotionGestureEvent) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            var stringBuffer *StringMaker = NewStringMaker(); _ = stringBuffer
            stringBuffer.Append(this.CommonStrings.EXCEPTION_LABEL)
            stringBuffer.Append(StringUtil_GetInstance().ToString(ev.GetMotionGesture()))
            this.LogUtil.Put(JavaDesktopString(stringBuffer), this, "onMotionGestureEvent", e)
                }
            }()
            var motionGestureInput *MotionGestureInput = ev.GetMotionGesture(); _ = motionGestureInput
            if motionGestureInput == TouchMotionGestureFactory_GetInstance().PRESSED {
                this.OnPressedMotionGestureEvent(ev)
            } else if motionGestureInput == TouchMotionGestureFactory_GetInstance().RELEASED {
                this.Released(ev)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}

