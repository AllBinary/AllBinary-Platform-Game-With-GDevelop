# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDResourcesManager
extends JObject

const jinterfaces_GDResourcesManager = " "
const jclassname_GDResourcesManager = "org.allbinary.gdevelop.json.GDResourcesManager"
var logUtil = null
var RESOURCES_pGDResourcesManager = "GDResources: "
var resourceList = null
static var NULL_GDRESOURCEMANAGER = null
static func jget_NULL_GDRESOURCEMANAGER():
    jclinit_GDResourcesManager()
    return NULL_GDRESOURCEMANAGER
static func jset_NULL_GDRESOURCEMANAGER(value):
    jclinit_GDResourcesManager()
    NULL_GDRESOURCEMANAGER = value
    return value

static var jclinitstate_GDResourcesManager = false
static func jclinit_GDResourcesManager():
    if jclinitstate_GDResourcesManager:
        return
    jclinitstate_GDResourcesManager = true
    NULL_GDRESOURCEMANAGER = GDResourcesManager.new().jinit_GDResourcesManager_1(JSONObject.jget_NULL_JSONOBJECT())

func jfields_GDResourcesManager():
    self.logUtil = LogUtil.getInstance_0()
    self.resourceList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDResourcesManager_1(jsonObject):
    jclinit_GDResourcesManager()
    super.jinit_JObject_0()
    self.jfields_GDResourcesManager()
    if J.jsame(jsonObject, JSONObject.jget_NULL_JSONOBJECT()):
        pass
    else:
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var gdProjectStrings = GDProjectStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var resourceFactory = GDResourceFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var conditionJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.RESOURCES)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var size = conditionJSONArray.length_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var nextJSONObject = null
        if true:
            var index = 0
            while (index < size):
                nextJSONObject = conditionJSONArray.getJSONObject_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                self.resourceList.add_1(resourceFactory.create_1(nextJSONObject))
                if JThrowable.any_pending and JThrowable.pending != null: return self
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3((J.jstrs(self.RESOURCES_pGDResourcesManager) + J.jstr(self.resourceList.size_0())), self, commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

