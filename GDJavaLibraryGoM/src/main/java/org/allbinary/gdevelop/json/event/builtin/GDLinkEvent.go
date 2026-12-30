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

type GDLinkEvent struct {
    GDEvent
    LogUtil *LogUtil
    Target string
    IncludeConfig int
    EventsGroupName string
    IncludeStart int
    IncludeEnd int
    LinkWasInvalid bool
}


func (this *GDLinkEvent) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    
    
    
    
    
    
}


func NewGDLinkEvent(type_ string, jsonObject *JSONObject) *GDLinkEvent {
    this := &GDLinkEvent{}
        this.GDEvent = *NewGDEvent(type_, jsonObject)
        this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        var includeConfigFactory *GDIncludeConfigFactory = GDIncludeConfigFactory_GetInstance(); _ = includeConfigFactory
        var includeJSONObject *JSONObject = jsonObject.GetJSONObject(gdProjectStrings.INCLUDE); _ = includeJSONObject
        this.IncludeConfig = includeJSONObject.GetInt(gdProjectStrings.INCLUDE_CONFIG)
        this.Target = jsonObject.GetString(gdProjectStrings.TARGET)
        if this.IncludeConfig == includeConfigFactory.INCLUDE_ALL {
            this.EventsGroupName = StringUtil_GetInstance().NULL_STRING
        } else if this.IncludeConfig == includeConfigFactory.INCLUDE_EVENTS_GROUP {
            this.EventsGroupName = includeJSONObject.GetString(gdProjectStrings.EVENTS_GROUP)
        } else {
            this.EventsGroupName = StringUtil_GetInstance().NULL_STRING
            var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
            this.LogUtil.Put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, errors.New(fmt.Sprint()))
        }
        this.IncludeStart = 0
        this.IncludeEnd = 0
        this.LinkWasInvalid = false
    return this
}

