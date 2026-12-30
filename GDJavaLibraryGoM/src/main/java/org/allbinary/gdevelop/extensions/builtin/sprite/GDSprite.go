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

type GDSprite struct {
    HasCustomCollisionMask bool
    ImageAsString string
    PointList IBasicArrayList
    OriginPoint *GDPoint
    CenterPoint *GDPoint
    Polygon2dList IBasicArrayList
}


func (this *GDSprite) initFields() {
    
    
    this.PointList = NewBasicArrayListD()
    
    
    this.Polygon2dList = NewBasicArrayListD()
}


func NewGDSprite(jsonObject *JSONObject) *GDSprite {
    this := &GDSprite{}
    this.initFields()
        var projectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = projectStrings
        this.HasCustomCollisionMask = jsonObject.GetBoolean(projectStrings.HAS_CUSTOM_COLLISION_MASK)
        this.ImageAsString = jsonObject.GetString(projectStrings.IMAGE)
        var jsonArray *JSONArray = jsonObject.GetJSONArray(projectStrings.POINTS); _ = jsonArray
        var size int = jsonArray.Length(); _ = size
        for index := int(0); index < size; index++ {
            this.PointList.Add(NewGDPoint(jsonArray.GetJSONObject(index)))
        }
        this.OriginPoint = NewGDPoint(jsonObject.GetJSONObject(projectStrings.ORIGIN_POINTS))
        this.CenterPoint = NewGDPoint(jsonObject.GetJSONObject(projectStrings.CENTER_POINTS))
        var polygon2dJSONArray *JSONArray = jsonObject.GetJSONArray(projectStrings.CUSTOM_COLLISION_MASK); _ = polygon2dJSONArray
        var size2 int = polygon2dJSONArray.Length(); _ = size2
        for index := int(0); index < size2; index++ {
            this.Polygon2dList.Add(NewGDPolygon2d(polygon2dJSONArray.GetJSONArray(index)))
        }
    return this
}

