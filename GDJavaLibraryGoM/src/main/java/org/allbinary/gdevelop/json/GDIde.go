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

type GDIde struct {
    Major int
    Minor int
    Build int
    Revision int
    Author string
    PackageName string
    Orientation string
    FolderProject bool
    LatestCompilationDirectory string
    PlatformSpecificAssets *JSONObject
    LoadingScreen *JSONObject
    ExtensionProperties *JSONArray
    CurrentPlatformName string
    Platforms *JSONArray
    ObjectsGroups *JSONArray
    ExternalEvents *JSONArray
    EventsFunctionsExtensions *JSONArray
}


func (this *GDIde) initFields() {
    
    
    
    
    this.Author = StringUtil_GetInstance().EMPTY_STRING
    this.PackageName = StringUtil_GetInstance().EMPTY_STRING
    this.Orientation = StringUtil_GetInstance().EMPTY_STRING
    
    this.LatestCompilationDirectory = StringUtil_GetInstance().EMPTY_STRING
    this.PlatformSpecificAssets = JSONObject_NULL_JSONOBJECT
    this.LoadingScreen = JSONObject_NULL_JSONOBJECT
    this.ExtensionProperties = JSONArray_NULL_JSONARRAY
    this.CurrentPlatformName = StringUtil_GetInstance().EMPTY_STRING
    this.Platforms = JSONArray_NULL_JSONARRAY
    this.ObjectsGroups = JSONArray_NULL_JSONARRAY
    this.ExternalEvents = JSONArray_NULL_JSONARRAY
    this.EventsFunctionsExtensions = JSONArray_NULL_JSONARRAY
}

func NewGDIde() *GDIde {
    this := &GDIde{}
    this.initFields()
    return this
}


// throws JSONException
func (this *GDIde) Load(gameAsConfiguration *JSONObject) {
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        var versionJSONObject *JSONObject = gameAsConfiguration.GetJSONObject(gdProjectStrings.GD_VERSION); _ = versionJSONObject
        this.Major = versionJSONObject.GetInt(gdProjectStrings.MAJOR)
        this.Minor = versionJSONObject.GetInt(gdProjectStrings.MINOR)
        this.Build = versionJSONObject.GetInt(gdProjectStrings.BUILD)
        this.Revision = versionJSONObject.GetInt(gdProjectStrings.REVISION)
        var propertiesJSONObject *JSONObject = gameAsConfiguration.GetJSONObject(gdProjectStrings.PROPERTIES); _ = propertiesJSONObject
        this.Author = propertiesJSONObject.GetString(gdProjectStrings.AUTHOR)
        this.PackageName = propertiesJSONObject.GetString(gdProjectStrings.PACKAGE_NAME)
        this.Orientation = propertiesJSONObject.GetString(gdProjectStrings.ORIENTATION)
        this.FolderProject = propertiesJSONObject.GetBoolean(gdProjectStrings.FOLDER_PROJECT)
        this.LatestCompilationDirectory = propertiesJSONObject.GetString(gdProjectStrings.LATEST_COMPILATION_DIRECTORY)
        this.PlatformSpecificAssets = propertiesJSONObject.GetJSONObject(gdProjectStrings.PLATFORM_SPECIFIC_ASSETS)
        this.LoadingScreen = propertiesJSONObject.GetJSONObject(gdProjectStrings.LOADING_SCREEN)
        this.ExtensionProperties = func() *JSONArray { if propertiesJSONObject.Has(gdProjectStrings.EXTENSION_PROPERTIES) { return propertiesJSONObject.GetJSONArray(gdProjectStrings.EXTENSION_PROPERTIES) }; return JSONArray_NULL_JSONARRAY }()
        this.CurrentPlatformName = propertiesJSONObject.GetString(gdProjectStrings.CURRENT_PLATFORM)
        this.Platforms = propertiesJSONObject.GetJSONArray(gdProjectStrings.PLATFORMS)
        this.ObjectsGroups = gameAsConfiguration.GetJSONArray(gdProjectStrings.OBJECT_GROUPS)
        this.ExternalEvents = gameAsConfiguration.GetJSONArray(gdProjectStrings.EXTERNAL_EVENTS)
        this.EventsFunctionsExtensions = gameAsConfiguration.GetJSONArray(gdProjectStrings.EVENTS_FUNCTIONS_EXTENSIONS)
}

