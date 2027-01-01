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
    if jexc_pending[0] and JThrowable.pending != null: return
    var versionJSONObject = gameAsConfiguration.getJSONObject_1(gdProjectStrings.GD_VERSION)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN85925 = versionJSONObject.getInt_1(gdProjectStrings.MAJOR)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.major = jcN85925
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN85980 = versionJSONObject.getInt_1(gdProjectStrings.MINOR)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.minor = jcN85980
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86035 = versionJSONObject.getInt_1(gdProjectStrings.BUILD)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.build = jcN86035
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86090 = versionJSONObject.getInt_1(gdProjectStrings.REVISION)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.revision = jcN86090
    if jexc_pending[0] and JThrowable.pending != null: return
    var propertiesJSONObject = gameAsConfiguration.getJSONObject_1(gdProjectStrings.PROPERTIES)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86214 = propertiesJSONObject.getString_1(gdProjectStrings.AUTHOR)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.author = jcN86214
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86269 = propertiesJSONObject.getString_1(gdProjectStrings.PACKAGE_NAME)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.packageName = jcN86269
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86324 = propertiesJSONObject.getString_1(gdProjectStrings.ORIENTATION)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.orientation = jcN86324
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86379 = propertiesJSONObject.getBoolean_1(gdProjectStrings.FOLDER_PROJECT)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.folderProject = jcN86379
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86434 = propertiesJSONObject.getString_1(gdProjectStrings.LATEST_COMPILATION_DIRECTORY)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.latestCompilationDirectory = jcN86434
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86489 = propertiesJSONObject.getJSONObject_1(gdProjectStrings.PLATFORM_SPECIFIC_ASSETS)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.platformSpecificAssets = jcN86489
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86544 = propertiesJSONObject.getJSONObject_1(gdProjectStrings.LOADING_SCREEN)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.loadingScreen = jcN86544
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86602 = propertiesJSONObject.has_1(gdProjectStrings.EXTENSION_PROPERTIES)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.extensionProperties = (propertiesJSONObject.getJSONArray_1(gdProjectStrings.EXTENSION_PROPERTIES) if jcN86602 else JSONArray.jget_NULL_JSONARRAY())
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86713 = propertiesJSONObject.getString_1(gdProjectStrings.CURRENT_PLATFORM)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.currentPlatformName = jcN86713
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86772 = propertiesJSONObject.getJSONArray_1(gdProjectStrings.PLATFORMS)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.platforms = jcN86772
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86827 = gameAsConfiguration.getJSONArray_1(gdProjectStrings.OBJECT_GROUPS)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.objectsGroups = jcN86827
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86882 = gameAsConfiguration.getJSONArray_1(gdProjectStrings.EXTERNAL_EVENTS)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.externalEvents = jcN86882
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN86937 = gameAsConfiguration.getJSONArray_1(gdProjectStrings.EVENTS_FUNCTIONS_EXTENSIONS)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.eventsFunctionsExtensions = jcN86937
    if jexc_pending[0] and JThrowable.pending != null: return

