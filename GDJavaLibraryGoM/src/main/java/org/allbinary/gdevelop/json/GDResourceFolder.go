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

type GDResourceFolder struct {
    LogUtil *LogUtil
    Name string
    ResourceList IBasicArrayList
}

var GDResourceFolder_RESOURCES string = "Resources: "

func (this *GDResourceFolder) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    
    this.ResourceList = NewBasicArrayListD()
}


func NewGDResourceFolder(jsonObject *JSONObject) *GDResourceFolder {
    this := &GDResourceFolder{}
    this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        this.Name = jsonObject.GetString(gdProjectStrings.NAME)
        var jsonArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.RESOURCES); _ = jsonArray
        var size int = jsonArray.Length(); _ = size
        var nextJSONObject *JSONObject; _ = nextJSONObject
        for index := int(0); index < size; index++ {
            nextJSONObject = jsonArray.GetJSONObject(index)
            this.ResourceList.Add(nextJSONObject.GetString(gdProjectStrings.NAME))
        }
        var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
        this.LogUtil.PutF(GDResourceFolder_RESOURCES + this.ResourceList.Size(), this, commonStrings.CONSTRUCTOR)
    return this
}

