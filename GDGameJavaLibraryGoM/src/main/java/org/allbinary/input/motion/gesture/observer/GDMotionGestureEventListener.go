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
javaDesktopSelf any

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

var GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER IGDMotionGestureEventListener 

func (this *GDMotionGestureEventListener) initFields() {
    this.Initialized = false
}

func NewGDMotionGestureEventListener() *GDMotionGestureEventListener {
javaObject := new(GDMotionGestureEventListener)
 return JavaInit_NewGDMotionGestureEventListener(javaObject, javaObject) }
func JavaInit_NewGDMotionGestureEventListener(this *GDMotionGestureEventListener, javaSelf any) *GDMotionGestureEventListener {
this.javaDesktopSelf = javaSelf

GDMotionGestureEventListener_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GDMotionGestureEventListener) OnEvent(eventObject IAllBinaryEventObject) {
eventObject = JavaDesktopDynamic(eventObject)

}


func (this *GDMotionGestureEventListener) OnMotionGestureEvent(motionGestureEvent *MotionGestureEvent) {
}


func (this *GDMotionGestureEventListener) OnScrolledMotionGestureEvent(motionGestureEvent *MotionGestureEvent) {
}


var GDMotionGestureEventListener_classInit JavaClassInit
func GDMotionGestureEventListener_EnsureInitialized() {
GDMotionGestureEventListener_classInit.Ensure(func() {
GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER = NewGDMotionGestureEventListener()
})
}
func GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER_Access() *IGDMotionGestureEventListener { GDMotionGestureEventListener_EnsureInitialized(); return &GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER }

func (this *GDMotionGestureEventListener) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDMotionGestureEventListener) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
