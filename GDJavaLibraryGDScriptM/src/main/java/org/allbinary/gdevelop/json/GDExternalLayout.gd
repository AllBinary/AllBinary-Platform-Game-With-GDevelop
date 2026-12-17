# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDExternalLayout
extends JObject

const jinterfaces_GDExternalLayout = " "
const jclassname_GDExternalLayout = "org.allbinary.gdevelop.json.GDExternalLayout"
var name = null
var initialInstanceList = null
var associatedLayout = null

func jfields_GDExternalLayout():
    self.initialInstanceList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDExternalLayout_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDExternalLayout()
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = jsonObject.getString_1(gdProjectStrings.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var initialInstancesJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.INSTANCES)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = initialInstancesJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nextJSONObject = null
    if true:
        var index = 0
        while (index < size):
            nextJSONObject = initialInstancesJSONArray.getJSONObject_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.initialInstanceList.add_1(GDInitialInstance.new().jinit_GDInitialInstance_1(nextJSONObject))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.associatedLayout = jsonObject.getString_1(gdProjectStrings.ASSOCIATED_LAYOUT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

