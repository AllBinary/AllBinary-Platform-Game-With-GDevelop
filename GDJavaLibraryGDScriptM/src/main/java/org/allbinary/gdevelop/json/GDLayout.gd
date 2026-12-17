# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDLayout
extends JObject

const jinterfaces_GDLayout = " "
const jclassname_GDLayout = "org.allbinary.gdevelop.json.GDLayout"
var logUtil = null
var name = null
var basicColor = null
var title = null
var standardSortMethod = false
var stopSoundsOnStartup = false
var disableInputWhenNotFocused = false
var objectList = null
var initialInstanceList = null
var layerList = null
var variableList_pGDLayout = null
var behaviorContentList = null
var eventList = null

func jfields_GDLayout():
    self.logUtil = LogUtil.getInstance_0()
    self.objectList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.initialInstanceList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.layerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.variableList_pGDLayout = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.behaviorContentList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.eventList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDLayout_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDLayout()
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = jsonObject.getString_1(gdProjectStrings.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.basicColor = BasicColorFactory.getInstance_0().createInstanceARGB_5(BasicColorUtil.getInstance_0().ALPHA, jsonObject.getInt_1(gdProjectStrings.R), jsonObject.getInt_1(gdProjectStrings.G_V), jsonObject.getInt_1(gdProjectStrings.B), self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if jsonObject.has_1(gdProjectStrings.TITLE):
        self.title = jsonObject.getString_1(gdProjectStrings.TITLE)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.title = StringUtil.getInstance_0().EMPTY_STRING
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.standardSortMethod = jsonObject.getBoolean_1(gdProjectStrings.STANDARD_SORT_METHOD)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.stopSoundsOnStartup = jsonObject.getBoolean_1(gdProjectStrings.STOP_SOUNDS_ON_STARTUP)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.disableInputWhenNotFocused = jsonObject.getBoolean_1(gdProjectStrings.DISABLE_INPUT_WHEN_NOT_FOCUSED)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var objectFactory = GDObjectFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var objectJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.OBJECTS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = objectJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nextJSONObject = null
    if true:
        var index = 0
        while (index < size):
            nextJSONObject = objectJSONArray.getJSONObject_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.objectList.add_1(objectFactory.create_1(nextJSONObject))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var initialInstancesJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.INSTANCES)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    size = initialInstancesJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            nextJSONObject = initialInstancesJSONArray.getJSONObject_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.initialInstanceList.add_1(GDInitialInstance.new().jinit_GDInitialInstance_1(nextJSONObject))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var variableJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.VARIABLES)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    size = variableJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            self.variableList_pGDLayout.add_1(GDVariable.new().jinit_GDVariable_1(variableJSONArray.getJSONObject_1(index)))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var layersJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.LAYERS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    size = layersJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            nextJSONObject = layersJSONArray.getJSONObject_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.layerList.add_1(GDLayer.new().jinit_GDLayer_1(nextJSONObject))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var behaviorsJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.BEHAVIORS_SHARED_DATA)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    size = behaviorsJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            nextJSONObject = behaviorsJSONArray.getJSONObject_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.behaviorContentList.add_1(GDBehavior.new().jinit_GDBehavior_1(nextJSONObject))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var eventFactory = GDEventFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var eventJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.EVENTS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    size = eventJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var event = null
    if true:
        var index = 0
        while (index < size):
            event = eventFactory.create_1(eventJSONArray.getJSONObject_1(index))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            if not J.jsame(event, GDEvent.jget_NULL_GDEVENT()):
                self.eventList.add_1(event)
                if JThrowable.any_pending and JThrowable.pending != null: return self
            else:
                var commonStrings = CommonStrings.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: return self
                self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, Exception.new().jinit_Exception_0())
                if JThrowable.any_pending and JThrowable.pending != null: return self
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

