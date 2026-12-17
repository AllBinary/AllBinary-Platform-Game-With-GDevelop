# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource
class_name GDResource
extends JObject

const jinterfaces_GDResource = " "
const jclassname_GDResource = "org.allbinary.gdevelop.json.resource.GDResource"
var kind = null
var name = null
var metadata = null
var originName = null
var originIdentifier = null
var userAdded = false
var fileAsString = null

func jfields_GDResource():
    return self

func jinit_GDResource_2(kind, jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDResource()
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.kind = kind
    self.name = jsonObject.getString_1(gdProjectStrings.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.metadata = jsonObject.getString_1(gdProjectStrings.METADATA)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.userAdded = jsonObject.getBoolean_1(gdProjectStrings.USER_ADDED)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if jsonObject.has_1(gdProjectStrings.ORIGIN):
        var originJSONObject = jsonObject.getJSONObject_1(gdProjectStrings.ORIGIN)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.originName = originJSONObject.getString_1(gdProjectStrings.NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.originIdentifier = originJSONObject.getString_1(gdProjectStrings.IDENTIFIER)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.originName = StringUtil.getInstance_0().NULL_STRING
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.originIdentifier = StringUtil.getInstance_0().NULL_STRING
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.fileAsString = jsonObject.getString_1(gdProjectStrings.FILE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

