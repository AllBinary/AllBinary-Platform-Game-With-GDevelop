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

type GDInitialInstance struct {
    NumberPropertiesMap *ABHashMap[string, float64]
    StringPropertiesMap *ABHashMap[string, string]
    Name string
    X float64
    Y float64
    Angle float64
    ZOrder int
    Layer string
    PersonalizedSize bool
    Width float64
    Height float64
    InitialVariableList IBasicArrayList
    PersistentUuid string
}


func (this *GDInitialInstance) initFields() {
    this.NumberPropertiesMap = NewABHashMap[string, float64]()
    this.StringPropertiesMap = NewABHashMap[string, string]()
    
    
    
    
    
    
    
    
    
    this.InitialVariableList = NewBasicArrayListD()
    
}


func NewGDInitialInstance(jsonObject *JSONObject) *GDInitialInstance {
    this := &GDInitialInstance{}
    this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        this.Name = jsonObject.GetString(gdProjectStrings.NAME)
        this.X = jsonObject.GetDouble(gdProjectStrings.X)
        this.Y = jsonObject.GetDouble(gdProjectStrings.Y)
        this.Angle = jsonObject.GetDouble(gdProjectStrings.ANGLE)
        this.ZOrder = jsonObject.GetInt(gdProjectStrings.Z_ORDER)
        this.PersonalizedSize = jsonObject.GetBoolean(gdProjectStrings.CUSTOM_SIZE)
        this.Layer = jsonObject.GetString(gdProjectStrings.LAYER)
        this.Width = func() float64 { if this.PersonalizedSize || jsonObject.Has(gdProjectStrings.WIDTH) { return jsonObject.GetDouble(gdProjectStrings.WIDTH) }; return 0.0 }()
        this.Height = func() float64 { if this.PersonalizedSize || jsonObject.Has(gdProjectStrings.HEIGHT) { return jsonObject.GetDouble(gdProjectStrings.HEIGHT) }; return 0.0 }()
        this.PersistentUuid = func() string { if jsonObject.Has(gdProjectStrings.PERSISTED_UUID) { return jsonObject.GetString(gdProjectStrings.PERSISTED_UUID) }; return "" }()
        var numberPropertiesJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.NUMBER_PROPERTIES); _ = numberPropertiesJSONArray
        var size int = numberPropertiesJSONArray.Length(); _ = size
        var nextJSONObject *JSONObject; _ = nextJSONObject
        var name string; _ = name
        var valueAsDouble float64; _ = valueAsDouble
        for index := int(0); index < size; index++ {
            nextJSONObject = numberPropertiesJSONArray.GetJSONObject(index)
            name = nextJSONObject.GetString(gdProjectStrings.NAME)
            valueAsDouble = nextJSONObject.GetDouble(gdProjectStrings.VALUE)
            this.NumberPropertiesMap.Put(name, valueAsDouble)
        }
        var stringPropertiesJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.STRING_PROPERTIES); _ = stringPropertiesJSONArray
        size = stringPropertiesJSONArray.Length()
        var value string; _ = value
        for index := int(0); index < size; index++ {
            nextJSONObject = stringPropertiesJSONArray.GetJSONObject(index)
            name = nextJSONObject.GetString(gdProjectStrings.NAME)
            value = nextJSONObject.GetString(gdProjectStrings.VALUE)
            this.StringPropertiesMap.Put(name, value)
        }
        var variableJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.INITIAL_VARIABLE); _ = variableJSONArray
        size = variableJSONArray.Length()
        for index := int(0); index < size; index++ {
            this.InitialVariableList.Add(NewGDVariable(variableJSONArray.GetJSONObject(index)))
        }
    return this
}

