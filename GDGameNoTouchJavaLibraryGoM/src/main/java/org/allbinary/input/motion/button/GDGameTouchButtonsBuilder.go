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

type GDGameTouchButtonsBuilder struct {
    BaseTouchInput
    LogUtil *LogUtil
}

var GDGameTouchButtonsBuilder_Instance *GDGameTouchButtonsBuilder = NewGDGameTouchButtonsBuilder()

func (this *GDGameTouchButtonsBuilder) initFields() {
    this.LogUtil = LogUtil_GetInstance()
}

func NewGDGameTouchButtonsBuilder() *GDGameTouchButtonsBuilder {
    this := &GDGameTouchButtonsBuilder{}
    this.BaseTouchInput = *NewBaseTouchInput()
    this.initFields()
    return this
}


func GDGameTouchButtonsBuilder_GetInstance(sensorGameUpdateProcessor ISensorGameUpdateProcessor) IBaseTouchInput {
        return GDGameTouchButtonsBuilder_Instance
}


func (this *GDGameTouchButtonsBuilder) Build() {
        this.LogUtil.PutF(this.CommonStrings.START, this, "build")
}

