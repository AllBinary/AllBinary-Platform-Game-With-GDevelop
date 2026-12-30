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

type GDExternalLayout struct {
    Name string
    InitialInstanceList IBasicArrayList
    AssociatedLayout string
}


func (this *GDExternalLayout) initFields() {
    
    this.InitialInstanceList = NewBasicArrayListD()
    
}


func NewGDExternalLayout(jsonObject *JSONObject) *GDExternalLayout {
    this := &GDExternalLayout{}
    this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        this.Name = jsonObject.GetString(gdProjectStrings.NAME)
        var initialInstancesJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.INSTANCES); _ = initialInstancesJSONArray
        var size int = initialInstancesJSONArray.Length(); _ = size
        var nextJSONObject *JSONObject; _ = nextJSONObject
        for index := int(0); index < size; index++ {
            nextJSONObject = initialInstancesJSONArray.GetJSONObject(index)
            this.InitialInstanceList.Add(NewGDInitialInstance(nextJSONObject))
        }
        this.AssociatedLayout = jsonObject.GetString(gdProjectStrings.ASSOCIATED_LAYOUT)
    return this
}

