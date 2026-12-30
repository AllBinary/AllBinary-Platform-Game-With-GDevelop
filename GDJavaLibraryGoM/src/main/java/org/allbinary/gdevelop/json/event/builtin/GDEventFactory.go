/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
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

type GDEventFactory struct {
}

var GDEventFactory_Instance *GDEventFactory = NewGDEventFactory()

func NewGDEventFactory() *GDEventFactory {
    this := &GDEventFactory{}
    return this
}


func GDEventFactory_GetInstance() *GDEventFactory {
        return GDEventFactory_Instance
}


func (this *GDEventFactory) Create(jsonObject *JSONObject) *GDEvent {
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        var eventTypeFactory *GDEventTypeFactory = GDEventTypeFactory_GetInstance(); _ = eventTypeFactory
        var type_ string = jsonObject.GetString(gdProjectStrings.TYPE); _ = type_
        if ("BuiltinCommonInstructions::JsCode" == type_) {
            return NewGDEvent(type_, jsonObject)
        }
        type_ = eventTypeFactory.Get(type_)
        if type_ == eventTypeFactory.COMMENT {
            return NewGDCommentEvent(type_, jsonObject)
        } else if type_ == eventTypeFactory.FOR_EACH {
            return NewGDForEachEvent(type_, jsonObject)
        } else if type_ == eventTypeFactory.FOR_EACH_CHILD {
            return NewGDForEachChildVariableEvent(type_, jsonObject)
        } else if type_ == eventTypeFactory.GROUP {
            return NewGDGroupEvent(type_, jsonObject)
        } else if type_ == eventTypeFactory.LINK {
            return NewGDLinkEvent(type_, jsonObject)
        } else if type_ == eventTypeFactory.REPEAT {
            return NewGDRepeatEvent(type_, jsonObject)
        } else if type_ == eventTypeFactory.STANDARD {
            return NewGDStandardEvent(type_, jsonObject)
        } else if type_ == eventTypeFactory.WHILE {
            return NewGDWhileEvent(type_, jsonObject)
        }
        return GDEvent_NULL_GDEVENT
}

