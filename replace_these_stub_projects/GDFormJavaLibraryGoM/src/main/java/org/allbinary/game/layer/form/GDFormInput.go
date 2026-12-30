/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

type GDFormInput struct {
}

// Implements KeyInterface, DownGameKeyEventListenerInterface, BaseMotionGestureEventListener, RawKeyEventListener, DownKeyEventListenerInterface

// The Java class GDFormInput has subclasses so its variables are this interface
type IGDFormInput interface {
    GDFormInput_() *GDFormInput
    OnEventRaw(keyCode int, deviceId int, repeated bool)
    OnEvent(eventObject IAllBinaryEventObject)
    OnPressGameKeyEvent(gameKeyEvent *GameKeyEvent)
    OnDownGameKeyEvent(gameKeyEvent *GameKeyEvent)
    OnDownKeyEvent(keyInteger *GameKeyEvent)
    OnDownKey(keyInteger int)
    OnUpGameKeyEvent(gameKeyEvent *GameKeyEvent)
    OnMotionGestureEvent(motionGestureEvent *MotionGestureEvent)
    OnScrolledMotionGestureEvent(motionGestureEvent *MotionGestureEvent)
    KeyPressed(keyCode int)
    KeyReleased(keyCode int)
    KeyPressedByDevice(keyCode int, deviceId int)
    KeyReleasedByDevice(keyCode int, deviceId int)
    Reset()
}

func (this *GDFormInput) GDFormInput_() *GDFormInput {
    return this
}


func NewGDFormInput() *GDFormInput {
javaObject := new(GDFormInput)
 return JavaInit_NewGDFormInput(javaObject, javaObject) }
func JavaInit_NewGDFormInput(this *GDFormInput, javaSelf any) *GDFormInput {
    
    return this
}


func (this *GDFormInput) OnEventRaw(keyCode int, deviceId int, repeated bool) {
}


func (this *GDFormInput) OnEvent(eventObject IAllBinaryEventObject) {
eventObject = JavaDesktopDynamic(eventObject)

}


func (this *GDFormInput) OnPressGameKeyEvent(gameKeyEvent *GameKeyEvent) {
}


func (this *GDFormInput) OnDownGameKeyEvent(gameKeyEvent *GameKeyEvent) {
}


// throws Exception
func (this *GDFormInput) OnDownKeyEvent(keyInteger *GameKeyEvent) {
}


// throws Exception
func (this *GDFormInput) OnDownKey(keyInteger int) {
}


func (this *GDFormInput) OnUpGameKeyEvent(gameKeyEvent *GameKeyEvent) {
}


func (this *GDFormInput) OnMotionGestureEvent(motionGestureEvent *MotionGestureEvent) {
}


func (this *GDFormInput) OnScrolledMotionGestureEvent(motionGestureEvent *MotionGestureEvent) {
}


func (this *GDFormInput) KeyPressed(keyCode int) {
}


func (this *GDFormInput) KeyReleased(keyCode int) {
}


func (this *GDFormInput) KeyPressedByDevice(keyCode int, deviceId int) {
}


func (this *GDFormInput) KeyReleasedByDevice(keyCode int, deviceId int) {
}


func (this *GDFormInput) Reset() {
}

