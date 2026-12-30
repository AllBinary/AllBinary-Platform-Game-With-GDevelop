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

type GDResource struct {
    Kind string
    Name string
    Metadata string
    OriginName string
    OriginIdentifier string
    UserAdded bool
    FileAsString string
}


func (this *GDResource) initFields() {
    
    
    
    
    
    
    
}


func NewGDResource(kind string, jsonObject *JSONObject) *GDResource {
    this := &GDResource{}
    this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        this.Kind = kind
        this.Name = jsonObject.GetString(gdProjectStrings.NAME)
        this.Metadata = jsonObject.GetString(gdProjectStrings.METADATA)
        this.UserAdded = jsonObject.GetBoolean(gdProjectStrings.USER_ADDED)
        if jsonObject.Has(gdProjectStrings.ORIGIN) {
            var originJSONObject *JSONObject = jsonObject.GetJSONObject(gdProjectStrings.ORIGIN); _ = originJSONObject
            this.OriginName = originJSONObject.GetString(gdProjectStrings.NAME)
            this.OriginIdentifier = originJSONObject.GetString(gdProjectStrings.IDENTIFIER)
        } else {
            this.OriginName = StringUtil_GetInstance().NULL_STRING
            this.OriginIdentifier = StringUtil_GetInstance().NULL_STRING
        }
        this.FileAsString = jsonObject.GetString(gdProjectStrings.FILE)
    return this
}

