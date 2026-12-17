# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDIdeLayout
extends JObject

const jinterfaces_GDIdeLayout = " "
const jclassname_GDIdeLayout = "org.allbinary.gdevelop.json.GDIdeLayout"
var editorSettings = null
var objectsGroups = null

func jfields_GDIdeLayout():
    return self

func jinit_GDIdeLayout_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDIdeLayout()
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.editorSettings = GDEditorSettings.new().jinit_GDEditorSettings_1(jsonObject.getJSONObject_1(gdProjectStrings.EDITOR_SETTINGS))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.objectsGroups = jsonObject.getJSONArray_1(gdProjectStrings.OBJECT_GROUPS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

