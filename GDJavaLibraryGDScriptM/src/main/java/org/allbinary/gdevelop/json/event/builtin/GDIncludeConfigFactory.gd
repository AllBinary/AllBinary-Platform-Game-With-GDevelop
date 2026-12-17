# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
class_name GDIncludeConfigFactory
extends JObject

const jinterfaces_GDIncludeConfigFactory = " "
const jclassname_GDIncludeConfigFactory = "org.allbinary.gdevelop.json.event.builtin.GDIncludeConfigFactory"
var INCLUDE_ALL = 0
var INCLUDE_EVENTS_GROUP = 1
static var instance = null
static func jget_instance():
    jclinit_GDIncludeConfigFactory()
    return instance
static func jset_instance(value):
    jclinit_GDIncludeConfigFactory()
    instance = value
    return value

static var jclinitstate_GDIncludeConfigFactory = false
static func jclinit_GDIncludeConfigFactory():
    if jclinitstate_GDIncludeConfigFactory:
        return
    jclinitstate_GDIncludeConfigFactory = true
    instance = GDIncludeConfigFactory.new().jinit_GDIncludeConfigFactory_0()

func jfields_GDIncludeConfigFactory():
    return self

func jinit_GDIncludeConfigFactory_0():
    jclinit_GDIncludeConfigFactory()
    super.jinit_JObject_0()
    self.jfields_GDIncludeConfigFactory()
    return self

static func getInstance_0():
    jclinit_GDIncludeConfigFactory()
    return GDIncludeConfigFactory.instance

