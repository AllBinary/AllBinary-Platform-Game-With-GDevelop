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

type GDAudioResource struct {
    GDResource
    PreloadAsSound bool
    PreloadAsMusic bool
}


func (this *GDAudioResource) initFields() {
    
    
}


func NewGDAudioResource(kind string, jsonObject *JSONObject) *GDAudioResource {
    this := &GDAudioResource{}
        this.GDResource = *NewGDResource(kind, jsonObject)
        this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        this.PreloadAsSound = jsonObject.Has(gdProjectStrings.PRELOAD_AS_SOUND) && jsonObject.GetBoolean(gdProjectStrings.PRELOAD_AS_SOUND)
        this.PreloadAsMusic = jsonObject.Has(gdProjectStrings.PRELOAD_AS_MUSIC) && jsonObject.GetBoolean(gdProjectStrings.PRELOAD_AS_MUSIC)
    return this
}

