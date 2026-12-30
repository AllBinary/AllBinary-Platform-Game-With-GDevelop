/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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

type GDStructure struct {
    Size int
}

var GDStructure_Instance *GDStructure = NewGDStructure()

func (this *GDStructure) initFields() {
    this.Size = -1
}

func NewGDStructure() *GDStructure {
    this := &GDStructure{}
    this.initFields()
    return this
}


func GDStructure_GetInstance() *GDStructure {
        return GDStructure_Instance
}


func (this *GDStructure) GetJSONType() int {
        panic(errors.New(fmt.Sprint()))
}


func (this *GDStructure) ToJSONAsString() string {
        panic(errors.New(fmt.Sprint()))
}

