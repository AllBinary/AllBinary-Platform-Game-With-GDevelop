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

type GDResourcesManager struct {
    LogUtil *LogUtil
    RESOURCES string
    ResourceList IBasicArrayList
}

var GDResourcesManager_NULL_GDRESOURCEMANAGER *GDResourcesManager = NewGDResourcesManager(JSONObject_NULL_JSONOBJECT)

func (this *GDResourcesManager) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.RESOURCES = "GDResources: "
    this.ResourceList = NewBasicArrayListD()
}


func NewGDResourcesManager(jsonObject *JSONObject) *GDResourcesManager {
    this := &GDResourcesManager{}
    this.initFields()
        if jsonObject == JSONObject_NULL_JSONOBJECT {
        } else {
            var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
            var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
            var resourceFactory *GDResourceFactory = GDResourceFactory_GetInstance(); _ = resourceFactory
            var conditionJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.RESOURCES); _ = conditionJSONArray
            var size int = conditionJSONArray.Length(); _ = size
            var nextJSONObject *JSONObject; _ = nextJSONObject
            for index := int(0); index < size; index++ {
                nextJSONObject = conditionJSONArray.GetJSONObject(index)
                this.ResourceList.Add(resourceFactory.Create(nextJSONObject))
            }
            this.LogUtil.PutF(this.RESOURCES + fmt.Sprint(this.ResourceList.Size()), this, commonStrings.CONSTRUCTOR)
        }
    return this
}

