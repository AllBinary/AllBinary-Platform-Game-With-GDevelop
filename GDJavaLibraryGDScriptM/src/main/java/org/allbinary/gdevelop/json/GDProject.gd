# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDProject
extends JObject

const jinterfaces_GDProject = " "
const jclassname_GDProject = "org.allbinary.gdevelop.json.GDProject"
var logUtil = null
var LOAD_pGDProject = "load"
var OBJECTS_pGDProject = "GDObjects: "
var VARIABLES_pGDProject = "GDVariables: "
var LAYOUTS_pGDProject = "GDLayouts: "
var EXTERNAL_LAYOUT_pGDProject = "GDExternalLayouts: "
var gdIde = null
var packageName = null
var name = null
var version = null
var gameResolutionSize = null
var maxFPS = 0
var minFPS = 0
var verticalSyncActivatedByDefault = false
var scaleMode = null
var adaptGameResolutionAtRuntime = false
var sizeOnStartupMode = null
var projectUuid = null
var resourcesManager = null
var objectList = null
var variableList = null
var layoutList = null
var externalLayoutList = null

func jfields_GDProject():
    self.logUtil = LogUtil.getInstance_0()
    self.gdIde = GDIde.new().jinit_GDIde_0()
    self.packageName = StringUtil.getInstance_0().EMPTY_STRING
    self.name = StringUtil.getInstance_0().EMPTY_STRING
    self.version = StringUtil.getInstance_0().EMPTY_STRING
    self.gameResolutionSize = RectangleFactory.jget_SINGLETON()
    self.scaleMode = StringUtil.getInstance_0().EMPTY_STRING
    self.sizeOnStartupMode = StringUtil.getInstance_0().EMPTY_STRING
    self.projectUuid = StringUtil.getInstance_0().EMPTY_STRING
    self.resourcesManager = GDResourcesManager.jget_NULL_GDRESOURCEMANAGER()
    self.objectList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.variableList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.layoutList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.externalLayoutList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDProject_0():
    super.jinit_JObject_0()
    self.jfields_GDProject()
    return self

func load_1(gameAsConfiguration):
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gdIde.load_1(gameAsConfiguration)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var properties = gameAsConfiguration.getJSONObject_1(gdProjectStrings.PROPERTIES)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.packageName = properties.getString_1(gdProjectStrings.PACKAGE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.name = properties.getString_1(gdProjectStrings.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.version = properties.getString_1(gdProjectStrings.VERSION)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var width = properties.getInt_1(gdProjectStrings.WINDOW_WIDTH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var height = properties.getInt_1(gdProjectStrings.WINDOW_HEIGHT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameResolutionSize = Rectangle.new().jinit_Rectangle_3(PointFactory.getInstance_0().ZERO_ZERO, width, height)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxFPS = properties.getInt_1(gdProjectStrings.MAX_FPS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minFPS = properties.getInt_1(gdProjectStrings.MIN_FPS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.verticalSyncActivatedByDefault = properties.getBoolean_1(gdProjectStrings.VERTICAL_SYNC)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.scaleMode = properties.getString_1(gdProjectStrings.SCALE_MODE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.adaptGameResolutionAtRuntime = properties.getBoolean_1(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.sizeOnStartupMode = properties.getString_1(gdProjectStrings.SIZE_ON_STARTUP_MODE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.projectUuid = properties.getString_1(gdProjectStrings.PROJECT_UUID)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var resourceJSONObject = gameAsConfiguration.getJSONObject_1(gdProjectStrings.RESOURCES)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.resourcesManager = GDResourcesManager.new().jinit_GDResourcesManager_1(resourceJSONObject)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var objectFactory = GDObjectFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var objectJSONArray = gameAsConfiguration.getJSONArray_1(gdProjectStrings.OBJECTS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = objectJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var objectJSONObject = null
    if true:
        var index = 0
        while (index < size):
            objectJSONObject = objectJSONArray.getJSONObject_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.objectList.add_1(objectFactory.create_1(objectJSONObject))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs(self.OBJECTS_pGDProject) + J.jstr(self.objectList.size_0())), self, self.LOAD_pGDProject)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var variableJSONArray = gameAsConfiguration.getJSONArray_1(gdProjectStrings.VARIABLES)
    if JThrowable.any_pending and JThrowable.pending != null: return
    size = variableJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            self.variableList.add_1(GDVariable.new().jinit_GDVariable_1(variableJSONArray.getJSONObject_1(index)))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs(self.VARIABLES_pGDProject) + J.jstr(self.variableList.size_0())), self, self.LOAD_pGDProject)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layoutsJSONArray = gameAsConfiguration.getJSONArray_1(gdProjectStrings.LAYOUTS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    size = layoutsJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            objectJSONObject = layoutsJSONArray.getJSONObject_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.layoutList.add_1(GDLayout.new().jinit_GDLayout_1(objectJSONObject))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs(self.LAYOUTS_pGDProject) + J.jstr(self.layoutList.size_0())), self, self.LOAD_pGDProject)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var externalLayoutsJSONArray = gameAsConfiguration.getJSONArray_1(gdProjectStrings.EXTERNAL_LAYOUTS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    size = externalLayoutsJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            objectJSONObject = externalLayoutsJSONArray.getJSONObject_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.externalLayoutList.add_1(GDExternalLayout.new().jinit_GDExternalLayout_1(objectJSONObject))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs(self.EXTERNAL_LAYOUT_pGDProject) + J.jstr(self.externalLayoutList.size_0())), self, self.LOAD_pGDProject)
    if JThrowable.any_pending and JThrowable.pending != null: return

