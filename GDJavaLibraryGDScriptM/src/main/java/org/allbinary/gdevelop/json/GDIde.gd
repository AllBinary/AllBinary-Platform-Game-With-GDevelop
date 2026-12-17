# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDIde
extends JObject

const jinterfaces_GDIde = " "
const jclassname_GDIde = "org.allbinary.gdevelop.json.GDIde"
var major = 0
var minor = 0
var build = 0
var revision = 0
var author = null
var packageName = null
var orientation = null
var folderProject = false
var latestCompilationDirectory = null
var platformSpecificAssets = null
var loadingScreen = null
var extensionProperties = null
var currentPlatformName = null
var platforms = null
var objectsGroups = null
var externalEvents = null
var eventsFunctionsExtensions = null

func jfields_GDIde():
    self.author = StringUtil.getInstance_0().EMPTY_STRING
    self.packageName = StringUtil.getInstance_0().EMPTY_STRING
    self.orientation = StringUtil.getInstance_0().EMPTY_STRING
    self.latestCompilationDirectory = StringUtil.getInstance_0().EMPTY_STRING
    self.platformSpecificAssets = JSONObject.jget_NULL_JSONOBJECT()
    self.loadingScreen = JSONObject.jget_NULL_JSONOBJECT()
    self.extensionProperties = JSONArray.jget_NULL_JSONARRAY()
    self.currentPlatformName = StringUtil.getInstance_0().EMPTY_STRING
    self.platforms = JSONArray.jget_NULL_JSONARRAY()
    self.objectsGroups = JSONArray.jget_NULL_JSONARRAY()
    self.externalEvents = JSONArray.jget_NULL_JSONARRAY()
    self.eventsFunctionsExtensions = JSONArray.jget_NULL_JSONARRAY()
    return self

func jinit_GDIde_0():
    super.jinit_JObject_0()
    self.jfields_GDIde()
    return self

func load_1(gameAsConfiguration):
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var versionJSONObject = gameAsConfiguration.getJSONObject_1(gdProjectStrings.GD_VERSION)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.major = versionJSONObject.getInt_1(gdProjectStrings.MAJOR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minor = versionJSONObject.getInt_1(gdProjectStrings.MINOR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.build = versionJSONObject.getInt_1(gdProjectStrings.BUILD)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.revision = versionJSONObject.getInt_1(gdProjectStrings.REVISION)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var propertiesJSONObject = gameAsConfiguration.getJSONObject_1(gdProjectStrings.PROPERTIES)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.author = propertiesJSONObject.getString_1(gdProjectStrings.AUTHOR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.packageName = propertiesJSONObject.getString_1(gdProjectStrings.PACKAGE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.orientation = propertiesJSONObject.getString_1(gdProjectStrings.ORIENTATION)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.folderProject = propertiesJSONObject.getBoolean_1(gdProjectStrings.FOLDER_PROJECT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.latestCompilationDirectory = propertiesJSONObject.getString_1(gdProjectStrings.LATEST_COMPILATION_DIRECTORY)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.platformSpecificAssets = propertiesJSONObject.getJSONObject_1(gdProjectStrings.PLATFORM_SPECIFIC_ASSETS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.loadingScreen = propertiesJSONObject.getJSONObject_1(gdProjectStrings.LOADING_SCREEN)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.extensionProperties = propertiesJSONObject.getJSONArray_1(gdProjectStrings.EXTENSION_PROPERTIES)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.currentPlatformName = propertiesJSONObject.getString_1(gdProjectStrings.CURRENT_PLATFORM)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.platforms = propertiesJSONObject.getJSONArray_1(gdProjectStrings.PLATFORMS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.objectsGroups = gameAsConfiguration.getJSONArray_1(gdProjectStrings.OBJECT_GROUPS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.externalEvents = gameAsConfiguration.getJSONArray_1(gdProjectStrings.EXTERNAL_EVENTS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.eventsFunctionsExtensions = gameAsConfiguration.getJSONArray_1(gdProjectStrings.EVENTS_FUNCTIONS_EXTENSIONS)
    if JThrowable.any_pending and JThrowable.pending != null: return

