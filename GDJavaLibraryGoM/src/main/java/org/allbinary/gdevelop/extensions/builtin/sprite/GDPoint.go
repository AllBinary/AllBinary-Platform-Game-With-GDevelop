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

type GDPoint struct {
    LogUtil *LogUtil
    Name string
    Automatic bool
    X int
    Y int
}


func (this *GDPoint) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    
    
    
    
}


func NewGDPoint(jsonObject *JSONObject) *GDPoint {
    this := &GDPoint{}
    this.initFields()
        var projectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = projectStrings
        this.Name = jsonObject.GetString(projectStrings.NAME)
        var automatic bool = false; _ = automatic
        if jsonObject.Has(projectStrings.AUTOMATIC) {
            automatic = jsonObject.GetBoolean(projectStrings.AUTOMATIC)
        }
        this.Automatic = automatic
        this.X = jsonObject.GetInt(projectStrings.X)
        this.Y = jsonObject.GetInt(projectStrings.Y)
    return this
}

