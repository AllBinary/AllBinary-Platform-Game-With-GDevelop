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

type GDVariable struct {
    Type string
    String_ string
    Value float64
    BoolValue bool
    ChildVariableMap *ABHashMap[string, *GDVariable]
    ChildVariableList IBasicArrayList
}


func (this *GDVariable) initFields() {
    
    
    
    
    this.ChildVariableMap = NewABHashMap[string, *GDVariable]()
    this.ChildVariableList = NewBasicArrayListD()
}


func NewGDVariable(jsonObject *JSONObject) *GDVariable {
    this := &GDVariable{}
    this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        var typeFactory *GDTypeFactory = GDTypeFactory_GetInstance(); _ = typeFactory
        this.Type = typeFactory.Get(jsonObject.GetString(gdProjectStrings.TYPE))
        var string_ string; _ = string_
        var value float64; _ = value
        var boolValue bool; _ = boolValue
        if typeFactory.IsPrimitive(this.Type) {
            if this.Type == typeFactory.STRING {
                string_ = jsonObject.GetString(gdProjectStrings.VALUE)
                value = 0.0
                boolValue = false
            } else if this.Type == typeFactory.NUMBER {
                string_ = StringUtil_GetInstance().EMPTY_STRING
                value = jsonObject.GetDouble(gdProjectStrings.VALUE)
                boolValue = false
            } else if this.Type == typeFactory.BOOLEAN {
                string_ = StringUtil_GetInstance().EMPTY_STRING
                value = 0.0
                boolValue = jsonObject.GetBoolean(gdProjectStrings.VALUE)
            } else {
                string_ = StringUtil_GetInstance().EMPTY_STRING
                value = 0.0
                boolValue = false
            }
        } else {
            string_ = StringUtil_GetInstance().EMPTY_STRING
            value = 0.0
            boolValue = false
            if jsonObject.Has(gdProjectStrings.CHILDREN) {
                var variableJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.CHILDREN); _ = variableJSONArray
                var size int = variableJSONArray.Length(); _ = size
                var childJSONObject *JSONObject; _ = childJSONObject
                for index := int(0); index < size; index++ {
                    childJSONObject = variableJSONArray.GetJSONObject(index)
                    if this.Type == typeFactory.STRUCTURE {
                        this.ChildVariableMap.Put(childJSONObject.GetString(gdProjectStrings.NAME), NewGDVariable(childJSONObject))
                    } else if this.Type == typeFactory.ARRAY {
                        this.ChildVariableList.Add(NewGDVariable(childJSONObject))
                    }
                }
            }
        }
        this.String_ = string_
        this.Value = value
        this.BoolValue = boolValue
    return this
}

