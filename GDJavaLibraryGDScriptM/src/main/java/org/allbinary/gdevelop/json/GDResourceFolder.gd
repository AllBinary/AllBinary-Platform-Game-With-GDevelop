# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDResourceFolder
extends JObject

const jinterfaces_GDResourceFolder = " "
const jclassname_GDResourceFolder = "org.allbinary.gdevelop.json.GDResourceFolder"
var logUtil = null
var name = null
var resourceList = null
static var RESOURCES = "Resources: "
static func jget_RESOURCES():
    return RESOURCES
static func jset_RESOURCES(value):
    RESOURCES = value
    return value

func jfields_GDResourceFolder():
    self.logUtil = LogUtil.getInstance_0()
    self.resourceList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDResourceFolder_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDResourceFolder()
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = jsonObject.getString_1(gdProjectStrings.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var jsonArray = jsonObject.getJSONArray_1(gdProjectStrings.RESOURCES)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = jsonArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nextJSONObject = null
    if true:
        var index = 0
        while (index < size):
            nextJSONObject = jsonArray.getJSONObject_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.resourceList.add_1(nextJSONObject.getString_1(gdProjectStrings.NAME))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3((J.jstrs(GDResourceFolder.RESOURCES) + J.jstr(self.resourceList.size_0())), self, commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

