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

type GDStandardEvent struct {
    GDEvent
    ConditionList IBasicArrayList
    ActionList IBasicArrayList
    EventList IBasicArrayList
}


func (this *GDStandardEvent) initFields() {
    this.ConditionList = NewBasicArrayListD()
    this.ActionList = NewBasicArrayListD()
    this.EventList = NewBasicArrayListD()
}


func NewGDStandardEvent(type_ string, jsonObject *JSONObject) *GDStandardEvent {
    this := &GDStandardEvent{}
        this.GDEvent = *NewGDEvent(type_, jsonObject)
        this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        var eventFactory *GDEventFactory = GDEventFactory_GetInstance(); _ = eventFactory
        var conditionJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.CONDITIIONS); _ = conditionJSONArray
        var size int = conditionJSONArray.Length(); _ = size
        var nextJSONObject *JSONObject; _ = nextJSONObject
        for index := int(0); index < size; index++ {
            nextJSONObject = conditionJSONArray.GetJSONObject(index)
            this.ConditionList.Add(NewGDInstruction(nextJSONObject))
        }
        var actionJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.ACTIONS); _ = actionJSONArray
        size = actionJSONArray.Length()
        for index := int(0); index < size; index++ {
            nextJSONObject = actionJSONArray.GetJSONObject(index)
            this.ActionList.Add(NewGDInstruction(nextJSONObject))
        }
        if jsonObject.Has(gdProjectStrings.EVENTS) {
            var eventJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.EVENTS); _ = eventJSONArray
            size = eventJSONArray.Length()
            for index := int(0); index < size; index++ {
                nextJSONObject = eventJSONArray.GetJSONObject(index)
                this.EventList.Add(eventFactory.Create(nextJSONObject))
            }
        }
    return this
}

