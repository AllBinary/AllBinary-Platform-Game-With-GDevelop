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

type GDInstruction struct {
    TypeValue string
    ParametersExpressionList IBasicArrayList
}


func (this *GDInstruction) initFields() {
    
    this.ParametersExpressionList = NewBasicArrayListD()
}


func NewGDInstruction(jsonObject *JSONObject) *GDInstruction {
    this := &GDInstruction{}
    this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        var typeJSONObject *JSONObject = jsonObject.GetJSONObject(gdProjectStrings.TYPE); _ = typeJSONObject
        this.TypeValue = typeJSONObject.GetString(gdProjectStrings.VALUE)
        var expressionJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.PARAMETERS); _ = expressionJSONArray
        var size int = expressionJSONArray.Length(); _ = size
        for index := int(0); index < size; index++ {
            this.ParametersExpressionList.Add(NewGDExpression(expressionJSONArray.GetString(index)))
        }
    return this
}

