/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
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

type GDStrings struct {
    CANVAS_NEW string
    SCENE_NEW string
    LONG_RUNNING_WHILE_LOOP string
}

var GDStrings_Instance *GDStrings = NewGDStrings()

func (this *GDStrings) initFields() {
    this.CANVAS_NEW = "Canvas is to new to process this action: "
    this.SCENE_NEW = "Scene is to new to process this action: "
    this.LONG_RUNNING_WHILE_LOOP = " Long Running While Loop: "
}

func NewGDStrings() *GDStrings {
    this := &GDStrings{}
    this.initFields()
    return this
}


func GDStrings_GetInstance() *GDStrings {
        return GDStrings_Instance
}

