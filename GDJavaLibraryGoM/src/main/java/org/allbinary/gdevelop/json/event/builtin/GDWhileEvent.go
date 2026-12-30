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

type GDWhileEvent struct {
    GDStandardEvent
    WhileConditionInstructionList IBasicArrayList
    InfiniteLoopWarning bool
    JustCreatedByTheUser bool
}


func (this *GDWhileEvent) initFields() {
    this.WhileConditionInstructionList = NewBasicArrayListD()
    
    
}


func NewGDWhileEvent(type_ string, jsonObject *JSONObject) *GDWhileEvent {
    this := &GDWhileEvent{}
        this.GDStandardEvent = *NewGDStandardEvent(type_, jsonObject)
        this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        this.JustCreatedByTheUser = false
        this.InfiniteLoopWarning = jsonObject.GetBoolean(gdProjectStrings.INFINITE_LOOP_WARNING)
        var whileConditionJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.WHILE_CONDITIONS); _ = whileConditionJSONArray
        var size int = whileConditionJSONArray.Length(); _ = size
        var nextJSONObject *JSONObject; _ = nextJSONObject
        for index := int(0); index < size; index++ {
            nextJSONObject = whileConditionJSONArray.GetJSONObject(index)
            this.WhileConditionInstructionList.Add(NewGDInstruction(nextJSONObject))
        }
    return this
}

