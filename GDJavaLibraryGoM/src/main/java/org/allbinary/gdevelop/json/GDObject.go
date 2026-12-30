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

type GDObject struct {
    JsonObject *JSONObject
    Type string
    Name string
    Tags string
    VariableList IBasicArrayList
    EffectsList IBasicArrayList
    BehaviorContentList IBasicArrayList
}


func (this *GDObject) initFields() {
    
    
    
    
    this.VariableList = NewBasicArrayListD()
    this.EffectsList = NewBasicArrayListD()
    this.BehaviorContentList = NewBasicArrayListD()
}


func NewGDObject(type_ string, jsonObject *JSONObject) *GDObject {
    this := &GDObject{}
    this.initFields()
        this.JsonObject = jsonObject
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        this.Type = type_
        this.Name = jsonObject.GetString(gdProjectStrings.NAME)
        if jsonObject.Has(gdProjectStrings.TAGS) {
            this.Tags = jsonObject.GetString(gdProjectStrings.TAGS)
        } else {
            this.Tags = StringUtil_GetInstance().EMPTY_STRING
        }
        var variableJSONArray *JSONArray = func() *JSONArray { if jsonObject.Has(gdProjectStrings.VARIABLES) { return jsonObject.GetJSONArray(gdProjectStrings.VARIABLES) }; return NewJSONArray() }(); _ = variableJSONArray
        var size int = variableJSONArray.Length(); _ = size
        for index := int(0); index < size; index++ {
            this.VariableList.Add(NewGDVariable(variableJSONArray.GetJSONObject(index)))
        }
        if jsonObject.Has(gdProjectStrings.EFFECTS) {
            var effectsJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.EFFECTS); _ = effectsJSONArray
            size = effectsJSONArray.Length()
            for index := int(0); index < size; index++ {
                this.EffectsList.Add(NewGDEffect(effectsJSONArray.GetJSONObject(index)))
            }
        }
        var behaviorsJSONArray *JSONArray = func() *JSONArray { if jsonObject.Has(gdProjectStrings.BEHAVIORS) { return jsonObject.GetJSONArray(gdProjectStrings.BEHAVIORS) }; return NewJSONArray() }(); _ = behaviorsJSONArray
        size = behaviorsJSONArray.Length()
        for index := int(0); index < size; index++ {
            this.BehaviorContentList.Add(NewGDBehavior(behaviorsJSONArray.GetJSONObject(index)))
        }
    return this
}

