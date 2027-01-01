# Generated Code Do Not Modify
# package org.allbinary.game.layer.form
class_name GDFormInputProcessor
extends JObject

const jinterfaces_GDFormInputProcessor = " "
const jclassname_GDFormInputProcessor = "org.allbinary.game.layer.form.GDFormInputProcessor"
static var instance = null
static func jget_instance():
    jclinit_GDFormInputProcessor()
    return instance
static func jset_instance(value):
    jclinit_GDFormInputProcessor()
    instance = value
    return value
static var gdForm = null
static func jget_gdForm():
    jclinit_GDFormInputProcessor()
    return gdForm
static func jset_gdForm(value):
    jclinit_GDFormInputProcessor()
    gdForm = value
    return value

static var jclinitstate_GDFormInputProcessor = false
static func jclinit_GDFormInputProcessor():
    if jclinitstate_GDFormInputProcessor:
        return
    jclinitstate_GDFormInputProcessor = true
    instance = GDFormInputProcessor.new().jinit_GDFormInputProcessor_0()
    gdForm = GDForm.new().jinit_GDForm_0()

func jfields_GDFormInputProcessor():
    return self

func jinit_GDFormInputProcessor_0():
    jclinit_GDFormInputProcessor()
    super.jinit_JObject_0()
    self.jfields_GDFormInputProcessor()
    return self

static func getInstance_0():
    jclinit_GDFormInputProcessor()
    return GDFormInputProcessor.instance

func append_1(gdFormInput):
    pass

func open_0():
    pass

func close_0():
    pass

func reset_0():
    pass

