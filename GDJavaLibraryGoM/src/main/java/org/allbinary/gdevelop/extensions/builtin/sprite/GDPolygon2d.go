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

type GDPolygon2d struct {
    PointList IBasicArrayList
}


func (this *GDPolygon2d) initFields() {
    this.PointList = NewBasicArrayListD()
}


func NewGDPolygon2d(jsonArray *JSONArray) *GDPolygon2d {
    this := &GDPolygon2d{}
    this.initFields()
        var pointFactory *PointFactory = PointFactory_GetInstance(); _ = pointFactory
        var projectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = projectStrings
        var size int = jsonArray.Length(); _ = size
        var jsonObject *JSONObject; _ = jsonObject
        for index := int(0); index < size; index++ {
            jsonObject = jsonArray.GetJSONObject(index)
            this.PointList.Add(pointFactory.CreateXY(jsonObject.GetInt(projectStrings.X), jsonObject.GetInt(projectStrings.Y)))
        }
    return this
}

