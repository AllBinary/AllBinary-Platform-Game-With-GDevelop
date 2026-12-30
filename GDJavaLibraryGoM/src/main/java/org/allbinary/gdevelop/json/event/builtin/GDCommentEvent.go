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

type GDCommentEvent struct {
    GDEvent
    R int
    G int
    B int
    TextR int
    TextG int
    TextB int
    Comment1 string
    Comment2 string
}


func (this *GDCommentEvent) initFields() {
    
    
    
    
    
    
    
    
}


func NewGDCommentEvent(type_ string, jsonObject *JSONObject) *GDCommentEvent {
    this := &GDCommentEvent{}
        this.GDEvent = *NewGDEvent(type_, jsonObject)
        this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        var colorJSONObject *JSONObject = jsonObject.GetJSONObject(gdProjectStrings.COLOR); _ = colorJSONObject
        this.R = colorJSONObject.GetInt(gdProjectStrings.R)
        this.G = colorJSONObject.GetInt(gdProjectStrings.G)
        this.B = colorJSONObject.GetInt(gdProjectStrings.B)
        this.TextR = colorJSONObject.GetInt(gdProjectStrings.TEXT_R)
        this.TextG = colorJSONObject.GetInt(gdProjectStrings.TEXT_G)
        this.TextB = colorJSONObject.GetInt(gdProjectStrings.TEXT_B)
        this.Comment1 = jsonObject.GetString(gdProjectStrings.COMMENT)
        if jsonObject.Has(gdProjectStrings.COMMENT2) {
            this.Comment2 = jsonObject.GetString(gdProjectStrings.COMMENT2)
        } else {
            this.Comment2 = StringUtil_GetInstance().NULL_STRING
        }
    return this
}

