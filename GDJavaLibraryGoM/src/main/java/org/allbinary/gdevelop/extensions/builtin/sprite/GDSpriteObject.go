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

type GDSpriteObject struct {
    GDObject
    AnimationList IBasicArrayList
}


func (this *GDSpriteObject) initFields() {
    this.AnimationList = NewBasicArrayListD()
}


func NewGDSpriteObject(type_ string, jsonObject *JSONObject) *GDSpriteObject {
    this := &GDSpriteObject{}
        this.GDObject = *NewGDObject(type_, jsonObject)
        this.initFields()
        var projectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = projectStrings
        var jsonArray *JSONArray = jsonObject.GetJSONArray(projectStrings.ANIMATIONS); _ = jsonArray
        var size int = jsonArray.Length(); _ = size
        for index := int(0); index < size; index++ {
            this.AnimationList.Add(NewGDAnimation(jsonArray.GetJSONObject(index)))
        }
    return this
}

