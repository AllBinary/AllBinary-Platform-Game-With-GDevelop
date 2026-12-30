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

type GDProject struct {
    LogUtil *LogUtil
    LOAD string
    OBJECTS string
    VARIABLES string
    LAYOUTS string
    EXTERNAL_LAYOUT string
    GdIde *GDIde
    PackageName string
    Name string
    Version string
    GameResolutionSize *Rectangle
    MaxFPS int
    MinFPS int
    VerticalSyncActivatedByDefault bool
    ScaleMode string
    AdaptGameResolutionAtRuntime bool
    SizeOnStartupMode string
    ProjectUuid string
    ResourcesManager *GDResourcesManager
    ObjectList IBasicArrayList
    VariableList IBasicArrayList
    LayoutList IBasicArrayList
    ExternalLayoutList IBasicArrayList
}


func (this *GDProject) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.LOAD = "load"
    this.OBJECTS = "GDObjects: "
    this.VARIABLES = "GDVariables: "
    this.LAYOUTS = "GDLayouts: "
    this.EXTERNAL_LAYOUT = "GDExternalLayouts: "
    this.GdIde = NewGDIde()
    this.PackageName = StringUtil_GetInstance().EMPTY_STRING
    this.Name = StringUtil_GetInstance().EMPTY_STRING
    this.Version = StringUtil_GetInstance().EMPTY_STRING
    this.GameResolutionSize = RectangleFactory_SINGLETON
    
    
    
    this.ScaleMode = StringUtil_GetInstance().EMPTY_STRING
    
    this.SizeOnStartupMode = StringUtil_GetInstance().EMPTY_STRING
    this.ProjectUuid = StringUtil_GetInstance().EMPTY_STRING
    this.ResourcesManager = GDResourcesManager_NULL_GDRESOURCEMANAGER
    this.ObjectList = NewBasicArrayListD()
    this.VariableList = NewBasicArrayListD()
    this.LayoutList = NewBasicArrayListD()
    this.ExternalLayoutList = NewBasicArrayListD()
}

func NewGDProject() *GDProject {
    this := &GDProject{}
    this.initFields()
    return this
}


// throws JSONException
func (this *GDProject) Load(gameAsConfiguration *JSONObject) {
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        this.GdIde.Load(gameAsConfiguration)
        var properties *JSONObject = gameAsConfiguration.GetJSONObject(gdProjectStrings.PROPERTIES); _ = properties
        this.PackageName = properties.GetString(gdProjectStrings.PACKAGE_NAME)
        this.Name = properties.GetString(gdProjectStrings.NAME)
        this.Version = properties.GetString(gdProjectStrings.VERSION)
        var width int = properties.GetInt(gdProjectStrings.WINDOW_WIDTH); _ = width
        var height int = properties.GetInt(gdProjectStrings.WINDOW_HEIGHT); _ = height
        this.GameResolutionSize = NewRectangle(PointFactory_GetInstance().ZERO_ZERO, width, height)
        this.MaxFPS = properties.GetInt(gdProjectStrings.MAX_FPS)
        this.MinFPS = properties.GetInt(gdProjectStrings.MIN_FPS)
        this.VerticalSyncActivatedByDefault = properties.GetBoolean(gdProjectStrings.VERTICAL_SYNC)
        this.ScaleMode = properties.GetString(gdProjectStrings.SCALE_MODE)
        this.AdaptGameResolutionAtRuntime = properties.Has(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME) && properties.GetBoolean(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME)
        this.SizeOnStartupMode = properties.GetString(gdProjectStrings.SIZE_ON_STARTUP_MODE)
        this.ProjectUuid = func() string { if properties.Has(gdProjectStrings.PROJECT_UUID) { return properties.GetString(gdProjectStrings.PROJECT_UUID) }; return StringUtil_GetInstance().EMPTY_STRING }()
        var resourceJSONObject *JSONObject = gameAsConfiguration.GetJSONObject(gdProjectStrings.RESOURCES); _ = resourceJSONObject
        this.ResourcesManager = NewGDResourcesManager(resourceJSONObject)
        var objectFactory *GDObjectFactory = GDObjectFactory_GetInstance(); _ = objectFactory
        var objectJSONArray *JSONArray = gameAsConfiguration.GetJSONArray(gdProjectStrings.OBJECTS); _ = objectJSONArray
        var size int = objectJSONArray.Length(); _ = size
        var objectJSONObject *JSONObject; _ = objectJSONObject
        for index := int(0); index < size; index++ {
            objectJSONObject = objectJSONArray.GetJSONObject(index)
            this.ObjectList.Add(objectFactory.Create(objectJSONObject))
        }
        this.LogUtil.PutF(this.OBJECTS + fmt.Sprint(this.ObjectList.Size()), this, this.LOAD)
        var variableJSONArray *JSONArray = gameAsConfiguration.GetJSONArray(gdProjectStrings.VARIABLES); _ = variableJSONArray
        size = variableJSONArray.Length()
        for index := int(0); index < size; index++ {
            this.VariableList.Add(NewGDVariable(variableJSONArray.GetJSONObject(index)))
        }
        this.LogUtil.PutF(this.VARIABLES + fmt.Sprint(this.VariableList.Size()), this, this.LOAD)
        var layoutsJSONArray *JSONArray = gameAsConfiguration.GetJSONArray(gdProjectStrings.LAYOUTS); _ = layoutsJSONArray
        size = layoutsJSONArray.Length()
        for index := int(0); index < size; index++ {
            objectJSONObject = layoutsJSONArray.GetJSONObject(index)
            this.LayoutList.Add(NewGDLayout(objectJSONObject))
        }
        this.LogUtil.PutF(this.LAYOUTS + fmt.Sprint(this.LayoutList.Size()), this, this.LOAD)
        var externalLayoutsJSONArray *JSONArray = gameAsConfiguration.GetJSONArray(gdProjectStrings.EXTERNAL_LAYOUTS); _ = externalLayoutsJSONArray
        size = externalLayoutsJSONArray.Length()
        for index := int(0); index < size; index++ {
            objectJSONObject = externalLayoutsJSONArray.GetJSONObject(index)
            this.ExternalLayoutList.Add(NewGDExternalLayout(objectJSONObject))
        }
        this.LogUtil.PutF(this.EXTERNAL_LAYOUT + fmt.Sprint(this.ExternalLayoutList.Size()), this, this.LOAD)
}

