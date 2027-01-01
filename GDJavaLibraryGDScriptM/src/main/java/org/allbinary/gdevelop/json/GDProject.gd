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
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gdIde.load_1(gameAsConfiguration)
    if jexc_pending[0] and JThrowable.pending != null: return
    var properties = gameAsConfiguration.getJSONObject_1(gdProjectStrings.PROPERTIES)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN89356 = properties.getString_1(gdProjectStrings.PACKAGE_NAME)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.packageName = jcN89356
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN89411 = properties.getString_1(gdProjectStrings.NAME)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.name = jcN89411
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN89466 = properties.getString_1(gdProjectStrings.VERSION)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.version = jcN89466
    if jexc_pending[0] and JThrowable.pending != null: return
    var width = properties.getInt_1(gdProjectStrings.WINDOW_WIDTH)
    if jexc_pending[0] and JThrowable.pending != null: return
    var height = properties.getInt_1(gdProjectStrings.WINDOW_HEIGHT)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN89671 = PointFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN89651 = Rectangle.new().jinit_Rectangle_3(jcN89671.ZERO_ZERO, width, height)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gameResolutionSize = jcN89651
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN89726 = properties.getInt_1(gdProjectStrings.MAX_FPS)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.maxFPS = jcN89726
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN89781 = properties.getInt_1(gdProjectStrings.MIN_FPS)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.minFPS = jcN89781
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN89836 = properties.getBoolean_1(gdProjectStrings.VERTICAL_SYNC)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.verticalSyncActivatedByDefault = jcN89836
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN89891 = properties.getString_1(gdProjectStrings.SCALE_MODE)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.scaleMode = jcN89891
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN89950 = properties.has_1(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.adaptGameResolutionAtRuntime = (jcN89950 and properties.getBoolean_1(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN90041 = properties.getString_1(gdProjectStrings.SIZE_ON_STARTUP_MODE)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.sizeOnStartupMode = jcN90041
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN90099 = properties.has_1(gdProjectStrings.PROJECT_UUID)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.projectUuid = (properties.getString_1(gdProjectStrings.PROJECT_UUID) if jcN90099 else StringUtil.getInstance_0().EMPTY_STRING)
    if jexc_pending[0] and JThrowable.pending != null: return
    var resourceJSONObject = gameAsConfiguration.getJSONObject_1(gdProjectStrings.RESOURCES)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN90283 = GDResourcesManager.new().jinit_GDResourcesManager_1(resourceJSONObject)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.resourcesManager = jcN90283
    if jexc_pending[0] and JThrowable.pending != null: return
    var objectFactory = GDObjectFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var objectJSONArray = gameAsConfiguration.getJSONArray_1(gdProjectStrings.OBJECTS)
    if jexc_pending[0] and JThrowable.pending != null: return
    var size = objectJSONArray.length_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var objectJSONObject = null
    if true:
        var index = 0
        while ((index < size)):
            objectJSONObject = objectJSONArray.getJSONObject_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN90568 = objectFactory.create_1(objectJSONObject)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.objectList.add_1(jcN90568)
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN90702 = self.objectList.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs(self.OBJECTS_pGDProject) + J.jstr(jcN90702)), self, self.LOAD_pGDProject)
    if jexc_pending[0] and JThrowable.pending != null: return
    var variableJSONArray = gameAsConfiguration.getJSONArray_1(gdProjectStrings.VARIABLES)
    if jexc_pending[0] and JThrowable.pending != null: return
    size = variableJSONArray.length_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        while ((index < size)):
            var jcN90885 = variableJSONArray.getJSONObject_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN90872 = GDVariable.new().jinit_GDVariable_1(jcN90885)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.variableList.add_1(jcN90872)
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN91021 = self.variableList.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs(self.VARIABLES_pGDProject) + J.jstr(jcN91021)), self, self.LOAD_pGDProject)
    if jexc_pending[0] and JThrowable.pending != null: return
    var layoutsJSONArray = gameAsConfiguration.getJSONArray_1(gdProjectStrings.LAYOUTS)
    if jexc_pending[0] and JThrowable.pending != null: return
    size = layoutsJSONArray.length_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        while ((index < size)):
            objectJSONObject = layoutsJSONArray.getJSONObject_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN91235 = GDLayout.new().jinit_GDLayout_1(objectJSONObject)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.layoutList.add_1(jcN91235)
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN91365 = self.layoutList.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs(self.LAYOUTS_pGDProject) + J.jstr(jcN91365)), self, self.LOAD_pGDProject)
    if jexc_pending[0] and JThrowable.pending != null: return
    var externalLayoutsJSONArray = gameAsConfiguration.getJSONArray_1(gdProjectStrings.EXTERNAL_LAYOUTS)
    if jexc_pending[0] and JThrowable.pending != null: return
    size = externalLayoutsJSONArray.length_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        while ((index < size)):
            objectJSONObject = externalLayoutsJSONArray.getJSONObject_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN91579 = GDExternalLayout.new().jinit_GDExternalLayout_1(objectJSONObject)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.externalLayoutList.add_1(jcN91579)
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN91709 = self.externalLayoutList.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs(self.EXTERNAL_LAYOUT_pGDProject) + J.jstr(jcN91709)), self, self.LOAD_pGDProject)
    if jexc_pending[0] and JThrowable.pending != null: return

