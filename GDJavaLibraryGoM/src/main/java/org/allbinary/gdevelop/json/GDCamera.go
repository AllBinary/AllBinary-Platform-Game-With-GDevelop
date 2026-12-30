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

type GDCamera struct {
    DefaultSize bool
    DefaultViewport bool
    X1 float64
    Y1 float64
    X2 float64
    Y2 float64
    Width float64
    Height float64
}


func (this *GDCamera) initFields() {
    
    
    
    
    
    
    
    
}


func NewGDCamera(jsonObject *JSONObject) *GDCamera {
    this := &GDCamera{}
    this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        this.DefaultSize = jsonObject.GetBoolean(gdProjectStrings.DEFAULT_SIZE)
        this.DefaultViewport = jsonObject.GetBoolean(gdProjectStrings.DEFAULT_VIEWPORT)
        this.Width = jsonObject.GetDouble(gdProjectStrings.WIDTH)
        this.Height = jsonObject.GetDouble(gdProjectStrings.HEIGHT)
        this.X1 = jsonObject.GetDouble(gdProjectStrings.VIEWPORT_LEFT)
        this.Y1 = jsonObject.GetDouble(gdProjectStrings.VIEWPORT_TOP)
        this.X2 = jsonObject.GetDouble(gdProjectStrings.VIEWPORT_RIGHT)
        this.Y2 = jsonObject.GetDouble(gdProjectStrings.VIEWPORT_BOTTOM)
    return this
}

