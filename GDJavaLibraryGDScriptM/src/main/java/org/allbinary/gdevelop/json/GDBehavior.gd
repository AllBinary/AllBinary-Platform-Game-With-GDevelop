# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDBehavior
extends JObject

const jinterfaces_GDBehavior = " "
const jclassname_GDBehavior = "org.allbinary.gdevelop.json.GDBehavior"
var name = null
var type = null
var jsonObject = null

func jfields_GDBehavior():
    return self

func jinit_GDBehavior_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDBehavior()
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.type = jsonObject.getString_1(gdProjectStrings.TYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = jsonObject.getString_1(gdProjectStrings.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.jsonObject = jsonObject
    return self

