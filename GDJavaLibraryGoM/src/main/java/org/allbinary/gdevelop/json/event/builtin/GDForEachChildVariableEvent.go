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

type GDForEachChildVariableEvent struct {
    GDStandardEvent
    ValueIteratorVariableName string
    KeyIteratorVariableName string
    IterableVariableName string
}


func (this *GDForEachChildVariableEvent) initFields() {
    
    
    
}


func NewGDForEachChildVariableEvent(type_ string, jsonObject *JSONObject) *GDForEachChildVariableEvent {
    this := &GDForEachChildVariableEvent{}
        this.GDStandardEvent = *NewGDStandardEvent(type_, jsonObject)
        this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        this.ValueIteratorVariableName = jsonObject.GetString(gdProjectStrings.VALUE_ITERATOR_VARIABLE_NAME)
        this.KeyIteratorVariableName = jsonObject.GetString(gdProjectStrings.KEY_ITERATOR_VARIABLE_NAME)
        this.IterableVariableName = jsonObject.GetString(gdProjectStrings.ITERABLE_VARIABLE_NAME)
    return this
}

