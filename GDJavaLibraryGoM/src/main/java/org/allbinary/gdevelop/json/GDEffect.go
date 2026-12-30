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

type GDEffect struct {
    Name string
    EffectType string
    DoubleParameterMap *ABHashMap[string, float64]
    StringParameterMap *ABHashMap[string, string]
    BooleanParameterMap *ABHashMap[string, bool]
}


func (this *GDEffect) initFields() {
    
    
    this.DoubleParameterMap = NewABHashMap[string, float64]()
    this.StringParameterMap = NewABHashMap[string, string]()
    this.BooleanParameterMap = NewABHashMap[string, bool]()
}


func NewGDEffect(jsonObject *JSONObject) *GDEffect {
    this := &GDEffect{}
    this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        this.Name = jsonObject.GetString(gdProjectStrings.NAME)
        this.EffectType = jsonObject.GetString(gdProjectStrings.EFFECT_TYPE)
    return this
}

