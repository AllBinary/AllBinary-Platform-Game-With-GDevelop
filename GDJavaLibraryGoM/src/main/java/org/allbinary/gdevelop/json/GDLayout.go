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

type GDLayout struct {
    LogUtil *LogUtil
    Name string
    BasicColor *BasicColor
    Title string
    StandardSortMethod bool
    StopSoundsOnStartup bool
    DisableInputWhenNotFocused bool
    ObjectList IBasicArrayList
    InitialInstanceList IBasicArrayList
    LayerList IBasicArrayList
    VariableList IBasicArrayList
    BehaviorContentList IBasicArrayList
    EventList IBasicArrayList
}


func (this *GDLayout) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    
    
    
    
    
    
    this.ObjectList = NewBasicArrayListD()
    this.InitialInstanceList = NewBasicArrayListD()
    this.LayerList = NewBasicArrayListD()
    this.VariableList = NewBasicArrayListD()
    this.BehaviorContentList = NewBasicArrayListD()
    this.EventList = NewBasicArrayListD()
}


func NewGDLayout(jsonObject *JSONObject) *GDLayout {
    this := &GDLayout{}
    this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        this.Name = jsonObject.GetString(gdProjectStrings.NAME)
        this.BasicColor = BasicColorFactory_GetInstance().CreateInstanceARGB(BasicColorUtil_GetInstance().ALPHA, jsonObject.GetInt(gdProjectStrings.R), jsonObject.GetInt(gdProjectStrings.G_V), jsonObject.GetInt(gdProjectStrings.B), this.Name)
        if jsonObject.Has(gdProjectStrings.TITLE) {
            this.Title = jsonObject.GetString(gdProjectStrings.TITLE)
        } else {
            this.Title = StringUtil_GetInstance().EMPTY_STRING
        }
        this.StandardSortMethod = jsonObject.GetBoolean(gdProjectStrings.STANDARD_SORT_METHOD)
        this.StopSoundsOnStartup = jsonObject.GetBoolean(gdProjectStrings.STOP_SOUNDS_ON_STARTUP)
        this.DisableInputWhenNotFocused = jsonObject.GetBoolean(gdProjectStrings.DISABLE_INPUT_WHEN_NOT_FOCUSED)
        var objectFactory *GDObjectFactory = GDObjectFactory_GetInstance(); _ = objectFactory
        var objectJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.OBJECTS); _ = objectJSONArray
        var size int = objectJSONArray.Length(); _ = size
        var nextJSONObject *JSONObject; _ = nextJSONObject
        for index := int(0); index < size; index++ {
            nextJSONObject = objectJSONArray.GetJSONObject(index)
            this.ObjectList.Add(objectFactory.Create(nextJSONObject))
        }
        var initialInstancesJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.INSTANCES); _ = initialInstancesJSONArray
        size = initialInstancesJSONArray.Length()
        for index := int(0); index < size; index++ {
            nextJSONObject = initialInstancesJSONArray.GetJSONObject(index)
            this.InitialInstanceList.Add(NewGDInitialInstance(nextJSONObject))
        }
        var variableJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.VARIABLES); _ = variableJSONArray
        size = variableJSONArray.Length()
        for index := int(0); index < size; index++ {
            this.VariableList.Add(NewGDVariable(variableJSONArray.GetJSONObject(index)))
        }
        var layersJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.LAYERS); _ = layersJSONArray
        size = layersJSONArray.Length()
        for index := int(0); index < size; index++ {
            nextJSONObject = layersJSONArray.GetJSONObject(index)
            this.LayerList.Add(NewGDLayer(nextJSONObject))
        }
        var behaviorsJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.BEHAVIORS_SHARED_DATA); _ = behaviorsJSONArray
        size = behaviorsJSONArray.Length()
        for index := int(0); index < size; index++ {
            nextJSONObject = behaviorsJSONArray.GetJSONObject(index)
            this.BehaviorContentList.Add(NewGDBehavior(nextJSONObject))
        }
        var eventFactory *GDEventFactory = GDEventFactory_GetInstance(); _ = eventFactory
        var eventJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.EVENTS); _ = eventJSONArray
        size = eventJSONArray.Length()
        var event *GDEvent; _ = event
        for index := int(0); index < size; index++ {
            event = eventFactory.Create(eventJSONArray.GetJSONObject(index))
            if event != GDEvent_NULL_GDEVENT {
                this.EventList.Add(event)
            } else {
                var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
                this.LogUtil.Put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, errors.New(fmt.Sprint()))
            }
        }
    return this
}

