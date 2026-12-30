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

type GDGroupEvent struct {
    GDEvent
    Name string
    Source string
    CreationTime int
    ColorR int
    ColorG int
    ColorB int
    ParametersExpressionList IBasicArrayList
    EventList IBasicArrayList
}


func (this *GDGroupEvent) initFields() {
    
    
    
    
    
    
    this.ParametersExpressionList = NewBasicArrayListD()
    this.EventList = NewBasicArrayListD()
}


func NewGDGroupEvent(type_ string, jsonObject *JSONObject) *GDGroupEvent {
    this := &GDGroupEvent{}
        this.GDEvent = *NewGDEvent(type_, jsonObject)
        this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        var eventFactory *GDEventFactory = GDEventFactory_GetInstance(); _ = eventFactory
        this.Name = jsonObject.GetString(gdProjectStrings.NAME)
        this.Source = jsonObject.GetString(gdProjectStrings.SOURCE)
        this.CreationTime = jsonObject.GetInt(gdProjectStrings.CREATION_TIME)
        this.ColorR = jsonObject.GetInt(gdProjectStrings.COLOR_R)
        this.ColorG = jsonObject.GetInt(gdProjectStrings.COLOR_G)
        this.ColorB = jsonObject.GetInt(gdProjectStrings.COLOR_B)
        var expressionJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.PARAMETERS); _ = expressionJSONArray
        var size int = expressionJSONArray.Length(); _ = size
        var nextJSONObject *JSONObject; _ = nextJSONObject
        for index := int(0); index < size; index++ {
            this.ParametersExpressionList.Add(NewGDExpression(expressionJSONArray.GetString(index)))
        }
        var eventJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.EVENTS); _ = eventJSONArray
        size = eventJSONArray.Length()
        for index := int(0); index < size; index++ {
            nextJSONObject = eventJSONArray.GetJSONObject(index)
            this.EventList.Add(eventFactory.Create(nextJSONObject))
        }
    return this
}

