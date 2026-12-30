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

type GDMotionGestureEventListener struct {
    Initialized bool
}

// Implements BaseMotionGestureEventListener

// The Java class GDMotionGestureEventListener has subclasses so its variables are this interface
type IGDMotionGestureEventListener interface {
    GDMotionGestureEventListener_() *GDMotionGestureEventListener
    OnEvent(eventObject IAllBinaryEventObject)
    OnMotionGestureEvent(motionGestureEvent *MotionGestureEvent)
    OnScrolledMotionGestureEvent(motionGestureEvent *MotionGestureEvent)
}

func (this *GDMotionGestureEventListener) GDMotionGestureEventListener_() *GDMotionGestureEventListener {
    return this
}

var GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER IGDMotionGestureEventListener = NewGDMotionGestureEventListener()

func (this *GDMotionGestureEventListener) initFields() {
    this.Initialized = false
}

func NewGDMotionGestureEventListener() *GDMotionGestureEventListener {
    this := &GDMotionGestureEventListener{}
    this.initFields()
    return this
}


func (this *GDMotionGestureEventListener) OnEvent(eventObject IAllBinaryEventObject) {
}


func (this *GDMotionGestureEventListener) OnMotionGestureEvent(motionGestureEvent *MotionGestureEvent) {
}


func (this *GDMotionGestureEventListener) OnScrolledMotionGestureEvent(motionGestureEvent *MotionGestureEvent) {
}

